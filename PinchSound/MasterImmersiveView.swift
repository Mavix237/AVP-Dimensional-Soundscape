//
//  MasterImmersiveView.swift
//
//  Hosts all four instrument experiences in one mixed-reality ImmersiveSpace.
//  A head-anchored floating panel lets the user toggle each instrument on/off.
//

import SwiftUI
import RealityKit

// MARK: - Master container

struct MasterImmersiveView: View {
    @Environment(AppModel.self) private var appModel

    var body: some View {
        ZStack {
            // Four instruments — each manages its own entities and gesture handler.
            ImmersiveView()
            RingImmersiveView()
            InstrumentImmersiveView()
            AmbientImmersiveView()

            // Head-anchored toggle panel floating in front of the player.
            FloatingTogglePanelView()
        }
    }
}

// MARK: - Floating toggle panel (head-anchored RealityKit attachment)

private struct FloatingTogglePanelView: View {
    @Environment(AppModel.self) private var appModel

    var body: some View {
        RealityView { content, attachments in
            let headAnchor = AnchorEntity(.head)
            if let panel = attachments.entity(for: "togglePanel") {
                // Slightly below eye-level, ~55 cm in front
                panel.position = SIMD3(0, -0.14, -0.55)
                headAnchor.addChild(panel)
            }
            content.add(headAnchor)
        } attachments: {
            Attachment(id: "togglePanel") {
                InstrumentTogglePanel()
                    .environment(appModel)
            }
        }
    }
}

// MARK: - Toggle panel UI

private struct InstrumentTogglePanel: View {
    @Environment(AppModel.self) private var appModel

    var body: some View {
        @Bindable var model = appModel
        HStack(spacing: 2) {
            InstrumentToggleButton(
                label: "Mbira",
                icon: "waveform.and.mic",
                isOn: $model.showMbira
            )
            InstrumentToggleButton(
                label: "Glockenspiel",
                icon: "circle.grid.3x3.fill",
                isOn: $model.showRing
            )
            InstrumentToggleButton(
                label: "Gu-Zheng",
                icon: "slider.vertical.3",
                isOn: $model.showGuzheng
            )
            InstrumentToggleButton(
                label: "Ambient",
                icon: "waveform.path.ecg",
                isOn: $model.showAmbient
            )
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .glassBackgroundEffect()
    }
}

private struct InstrumentToggleButton: View {
    let label: String
    let icon: String
    @Binding var isOn: Bool

    var body: some View {
        Button { isOn.toggle() } label: {
            VStack(spacing: 5) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(isOn ? Color.accentColor : Color.secondary)
                Text(label)
                    .font(.caption2)
                    .fontWeight(.medium)
                    .foregroundStyle(isOn ? Color.primary : Color.secondary)
                Circle()
                    .fill(isOn ? Color.accentColor : Color.secondary.opacity(0.35))
                    .frame(width: 5, height: 5)
            }
            .frame(width: 76, height: 60)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(isOn ? Color.accentColor.opacity(0.14) : Color.clear)
            )
        }
        .buttonStyle(.plain)
        .animation(.easeInOut(duration: 0.18), value: isOn)
    }
}
