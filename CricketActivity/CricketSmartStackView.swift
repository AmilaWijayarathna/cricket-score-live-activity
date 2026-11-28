//
//  CricketSmartStackView.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI
import WidgetKit

struct CricketSmartStackView: View {
    @Environment(\.isLuminanceReduced) private var isLuminanceReduced

    let context: ActivityViewContext<MatchAttributes>

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack(spacing: 6) {
                if !isLuminanceReduced {
                    CricketTeamLogo(assetName: context.attributes.battingLogo, size: 20)
                }
                Text(context.attributes.battingTeam)
                    .font(.caption.weight(.semibold))
                    .lineLimit(1)
                Spacer(minLength: 4)
                CricketScoreText(state: context.state)
                    .font(.headline)
                    .fixedSize()
            }

            Text("\(context.state.overs) overs · Target \(context.attributes.target)")
                .font(.caption2.monospacedDigit())
                .foregroundStyle(.secondary)
                .lineLimit(1)

            Text(status)
                .font(.caption2.weight(.semibold))
                .lineLimit(2)
        }
        .foregroundStyle(.primary)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
    }

    private var status: String {
        if context.isStale { return "Waiting for the next score" }
        return context.state.result ?? context.state.lastBall
    }
}
