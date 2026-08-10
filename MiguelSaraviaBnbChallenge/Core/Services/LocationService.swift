//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import CoreLocation
import Foundation

enum LocationAuthorizationStatus: Equatable {
    case notDetermined
    case denied
    case restricted
    case authorized

    var isAuthorized: Bool { self == .authorized }
    var isBlocked: Bool { self == .denied || self == .restricted }
}

@MainActor
protocol LocationServiceProtocol: AnyObject {
    var currentStatus: LocationAuthorizationStatus { get }
    func requestAuthorization() async -> LocationAuthorizationStatus
}

/// Concrete CoreLocation-backed implementation.
@MainActor
final class LocationService: NSObject, LocationServiceProtocol {
    private let manager: CLLocationManager
    private var pendingContinuation: CheckedContinuation<LocationAuthorizationStatus, Never>?

    init(manager: CLLocationManager = CLLocationManager()) {
        self.manager = manager
        super.init()
        self.manager.delegate = self
    }

    var currentStatus: LocationAuthorizationStatus {
        Self.map(manager.authorizationStatus)
    }

    func requestAuthorization() async -> LocationAuthorizationStatus {
        // Defensive: iOS silently ignores the request (no dialog, no delegate callback)
        // if `NSLocationWhenInUseUsageDescription` is missing from Info.plist.
        // Without this early return, the continuation would hang forever.
        guard Bundle.main.object(forInfoDictionaryKey: "NSLocationWhenInUseUsageDescription") != nil else {
            print("⚠️ [LocationService] Falta 'Privacy -.")
            return .denied
        }

        if manager.authorizationStatus != .notDetermined {
            return currentStatus
        }

        return await withCheckedContinuation { continuation in
            self.pendingContinuation = continuation
            manager.requestWhenInUseAuthorization()

            // Safety net: if the delegate never fires (edge case), don't hang forever.
            Task { @MainActor [weak self] in
                try? await Task.sleep(for: .seconds(10))
                guard let self, let pending = self.pendingContinuation else { return }
                self.pendingContinuation = nil
                pending.resume(returning: self.currentStatus)
            }
        }
    }

    private static func map(_ status: CLAuthorizationStatus) -> LocationAuthorizationStatus {
        switch status {
        case .notDetermined: return .notDetermined
        case .denied: return .denied
        case .restricted: return .restricted
        case .authorizedAlways, .authorizedWhenInUse: return .authorized
        @unknown default: return .denied
        }
    }
}

extension LocationService: CLLocationManagerDelegate {
    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        Task { @MainActor in
            guard let continuation = self.pendingContinuation else { return }
            self.pendingContinuation = nil
            continuation.resume(returning: self.currentStatus)
        }
    }
}

// MARK: - Preview / Test helper

@MainActor
final class MockLocationService: LocationServiceProtocol {
    var currentStatus: LocationAuthorizationStatus
    var nextResponse: LocationAuthorizationStatus

    init(status: LocationAuthorizationStatus = .notDetermined,
         nextResponse: LocationAuthorizationStatus = .authorized) {
        self.currentStatus = status
        self.nextResponse = nextResponse
    }

    func requestAuthorization() async -> LocationAuthorizationStatus {
        currentStatus = nextResponse
        return nextResponse
    }
}
