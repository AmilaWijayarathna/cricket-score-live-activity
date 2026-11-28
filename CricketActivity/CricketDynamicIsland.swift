//
//  CricketDynamicIsland.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI
import WidgetKit

enum CricketDynamicIsland {
    static func configuration(for context: ActivityViewContext<MatchAttributes>) -> DynamicIsland {
        DynamicIsland {
            DynamicIslandExpandedRegion(.leading) {
                CricketScoreText(state: context.state)
                    .font(.headline)
                    .foregroundStyle(Color.cricketAccent)
            }
            DynamicIslandExpandedRegion(.trailing) {
                Text("Target \(context.attributes.target)")
                    .font(.caption.monospacedDigit())
                    .padding(.trailing, 12)
            }
            DynamicIslandExpandedRegion(.bottom) {
                CricketExpandedDetailsView(context: context)
            }
        } compactLeading: {
            CricketIslandTeamView(attributes: context.attributes)
        } compactTrailing: {
            CricketCompactTrailingView(state: context.state)
        } minimal: {
            CricketActivityMinimalView(attributes: context.attributes)
        }
    }
}
