//
//  PatsAppApp.swift
//  PatsApp
//
//  Created by students on 28/01/26.
//

import SwiftUI
import SwiftData

@main
struct PatsAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: Pet.self)
        }
    }
}
