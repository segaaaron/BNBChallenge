//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//
import Foundation
import Observation

enum AppRoute: Hashable {
    case locationPrompt
    case authentication
}

@Observable
@MainActor
final class AppCoordinator {
    var path: [AppRoute] = []
    private(set) var registrationData: UserRegistrationData?

    let locationService: LocationServiceProtocol

    init(locationService: LocationServiceProtocol? = nil) {
        self.locationService = locationService ?? LocationService()
    }

    func handleDataEntryCompleted(_ data: UserRegistrationData) {
        registrationData = data
        if locationService.currentStatus.isAuthorized {
            path.append(.authentication)
        } else {
            path.append(.locationPrompt)
        }
    }

    func handleLocationAuthorized() {
        if path.last == .locationPrompt {
            path.removeLast()
        }
        path.append(.authentication)
    }

    func popBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func popToRoot() {
        path.removeAll()
    }
}
