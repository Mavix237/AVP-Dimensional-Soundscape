//
//  ContentView.swift
//

import SwiftUI

struct ContentView: View {
    @Environment(AppModel.self) private var appModel
    @Environment(\.openImmersiveSpace) private var openImmersiveSpace
    @Environment(\.dismissImmersiveSpace) private var dismissImmersiveSpace

    var body: some View {
        VStack(spacing: 16) {
            Text("Dimensional Soundscape")
                .font(.title2)
                .fontWeight(.bold)

            Text("All four instruments in one mixed-reality space.\nUse the floating panel inside to toggle each instrument.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Divider().padding(.vertical, 4)

            Button {
                Task { @MainActor in await toggleSpace() }
            } label: {
                Label(
                    appModel.immersiveSpaceState == .open ? "Exit Experience" : "Enter Experience",
                    systemImage: appModel.immersiveSpaceState == .open ? "xmark.circle.fill" : "play.circle.fill"
                )
                .font(.headline)
                .padding(.horizontal, 24)
                .padding(.vertical, 14)
                .frame(maxWidth: .infinity)
                .background(appModel.immersiveSpaceState == .open ? Color.red.opacity(0.15) : Color.accentColor)
                .foregroundStyle(appModel.immersiveSpaceState == .open ? .red : .white)
                .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)
            .disabled(appModel.immersiveSpaceState == .inTransition)
        }
        .padding(24)
        .frame(width: 360)
    }

    private func toggleSpace() async {
        switch appModel.immersiveSpaceState {
        case .open:
            appModel.immersiveSpaceState = .inTransition
            await dismissImmersiveSpace()
        case .closed:
            appModel.immersiveSpaceState = .inTransition
            switch await openImmersiveSpace(id: appModel.masterSpaceID) {
            case .opened:
                break
            case .userCancelled, .error:
                fallthrough
            @unknown default:
                appModel.immersiveSpaceState = .closed
            }
        case .inTransition:
            break
        }
    }
}

#Preview(windowStyle: .automatic) {
    ContentView()
        .environment(AppModel())
}
