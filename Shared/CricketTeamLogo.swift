//
//  CricketTeamLogo.swift
//  CricketScore
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI

struct CricketTeamLogo: View {
    let assetName: String?
    var size: CGFloat = 32

    var body: some View {
        if let assetName {
            Image(assetName)
                .resizable()
                .scaledToFit()
                .frame(width: size, height: size)
                .clipShape(Circle())
                .accessibilityHidden(true)
        }
    }
}
