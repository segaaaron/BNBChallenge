//
//  App.swift
//  MiguelSaraviaBnbChallenge
//
//  Created by Miguel Angel Saravia Belmonte on 8/10/26.
//

import Foundation
import Observation
import UIKit

@Observable
@MainActor
final class LocationPromptViewModel {
    private let locationService: LocationServiceProtocol

    private(set) var status: LocationAuthorizationStatus
    private(set) var isRequesting = false

    init(locationService: LocationServiceProtocol) {
        self.locationService = locationService
        self.status = locationService.currentStatus
    }

    var isAuthorized: Bool { status.isAuthorized }
    var isBlocked: Bool { status.isBlocked }

    func refreshStatus() {
        status = locationService.currentStatus
    }

    var title: String {
        if isBlocked { return "Ubicación bloqueada" }
        return "Activa tu ubicación"
    }

    var subtitle: String? {
        if isBlocked {
            return "Ve a Ajustes para habilitar el permiso de ubicación y continuar."
        }
        return "Debemos verificar tu ubicación antes de continuar con el servicio."
    }

    var primaryActionTitle: String {
        isBlocked ? "Abrir Ajustes" : "Continuar"
    }

    @discardableResult
    func requestPermission() async -> Bool {
        isRequesting = true
        defer { isRequesting = false }
        status = await locationService.requestAuthorization()
        return status.isAuthorized
    }

    func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else { return }
        UIApplication.shared.open(url)
    }
}
