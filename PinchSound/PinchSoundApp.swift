//
//  PinchSoundApp.swift
//

import SwiftUI

@main
struct PinchSoundApp: App {
    @State private var appModel = AppModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(appModel)
        }

        // Single master space — all four instruments together in MR passthrough
        ImmersiveSpace(id: appModel.masterSpaceID) {
            MasterImmersiveView()
                .environment(appModel)
                .onAppear  { appModel.immersiveSpaceState = .open }
                .onDisappear { appModel.immersiveSpaceState = .closed }
        }
        .immersionStyle(selection: .constant(.mixed), in: .mixed)
    }
}
