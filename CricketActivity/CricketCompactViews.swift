//
//  CricketCompactViews.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI

struct CricketIslandTeamView: View {
    let attributes: MatchAttributes
    var size: CGFloat = 20

    var body: some View {
        Group {
            if let logo = attributes.battingLogo {
                CricketTeamLogo(assetName: logo, size: size)
            } else {
                Image(systemName: "sportscourt")
                    .foregroundStyle(Color.cricketAccent)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(attributes.battingTeam)
    }
}

struct CricketCompactTrailingView: View {
    let state: MatchAttributes.ContentState

    var body: some View {
        CricketScoreText(state: state)
            .font(.caption.bold())
    }
}

