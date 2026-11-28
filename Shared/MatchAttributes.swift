//
//  MatchAttributes.swift
//  CricketScore
//
//  Created by Amila on 2026-11-19.
//

import ActivityKit

struct MatchAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var runs = 0
        var wickets = 0
        var balls = 0
        var lastBall = "First ball coming up"
        var result: String?

        var score: String { "\(runs)/\(wickets)" }
        var overs: String { "\(balls / 6).\(balls % 6)" }
    }

    let battingTeam: String
    let bowlingTeam: String
    let target: Int
    var battingLogo: String?
    var bowlingLogo: String?
}
