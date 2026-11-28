//
//  CricketExpandedDetailsView.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI
import WidgetKit

struct CricketExpandedDetailsView: View {
    let context: ActivityViewContext<MatchAttributes>

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(spacing: 6) {
                CricketTeamLogo(assetName: context.attributes.battingLogo)
                Text(context.attributes.battingTeam)
                Text("vs")
                    .foregroundStyle(.secondary)
                CricketTeamLogo(assetName: context.attributes.bowlingLogo)
                Text(context.attributes.bowlingTeam)
            }
            .font(.caption.weight(.semibold))

            Text("\(context.state.overs) overs")
                .font(.subheadline.monospacedDigit())
            CricketMatchStatusText(context: context)
                .font(.caption)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 8)
        .padding(.bottom, 8)
    }
}
