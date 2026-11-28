//
//  CricketActivityContentViews.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI
import WidgetKit

struct CricketScoreText: View {
    let state: MatchAttributes.ContentState

    var body: some View {
        Text(state.score)
            .monospacedDigit()
            .contentTransition(.numericText())
            .accessibilityLabel("\(state.runs) runs for \(state.wickets) wickets")
    }
}

struct CricketMatchDetailsText: View {
    let context: ActivityViewContext<MatchAttributes>

    var body: some View {
        Text("\(context.state.overs) overs · Target \(context.attributes.target)")
            .font(.subheadline.monospacedDigit())
    }
}

struct CricketMatchStatusText: View {
    let context: ActivityViewContext<MatchAttributes>

    var body: some View {
        Text(context.isStale ? "Waiting for the next score" : context.state.result ?? context.state.lastBall)
            .foregroundStyle(Color.cricketAccent)
    }
}

extension Color {
    static let cricketAccent = Color(red: 0.72, green: 0.98, blue: 0.41)
}
