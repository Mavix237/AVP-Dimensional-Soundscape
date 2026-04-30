//
//  AppModel.swift
//  PinchSound
//

import SwiftUI

@MainActor
@Observable
class AppModel {
    let masterSpaceID = "MasterSpace"

    enum ImmersiveSpaceState {
        case closed
        case inTransition
        case open
    }
    var immersiveSpaceState = ImmersiveSpaceState.closed

    // Per-instrument visibility toggles
    var showMbira:   Bool = true
    var showRing:    Bool = true
    var showGuzheng: Bool = true
    var showAmbient: Bool = true
}
