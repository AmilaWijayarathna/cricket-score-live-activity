//
//  CricketLockScreenView.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI
import WidgetKit

struct CricketLockScreenView: View {
    let context: ActivityViewContext<MatchAttributes>

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                CricketTeamLogo(assetName: context.attributes.battingLogo)
                Text(context.attributes.battingTeam)
                    .font(.headline)
                Spacer(minLength: 10)
                CricketScoreText(state: context.state)
                    .font(.title2.bold())
            }
            HStack {
                Text("vs")
                CricketTeamLogo(assetName: context.attributes.bowlingLogo)
                Text(context.attributes.bowlingTeam)
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            CricketMatchDetailsText(context: context)
            CricketMatchStatusText(context: context)
                .font(.caption.weight(.semibold))
        }
        .padding(16)
        .foregroundStyle(.white)
        .activityBackgroundTint(Color(red: 0.10, green: 0.16, blue: 0.21))
        .activitySystemActionForegroundColor(.white)
    }
}
