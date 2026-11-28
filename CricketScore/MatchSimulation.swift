//
//  MatchSimulation.swift
//  CricketScore
//
//  Created by Amila on 2026-11-19.
//

extension MatchAttributes {
    static let demo = Self(
        battingTeam: "Galle Gladiators",
        bowlingTeam: "Jaffna Kings",
        target: 19,
        battingLogo: "GalleGladiators",
        bowlingLogo: "JaffnaKings"
    )
}

enum MatchSimulation {
    enum Delivery {
        case runs(Int)
        case wicket
    }

    static let deliveries: [Delivery] = [
        .runs(1), .runs(0), .runs(4), .wicket, .runs(2), .runs(1),
        .runs(0), .runs(1), .runs(4), .runs(0), .runs(2), .runs(4)
    ]

    static func next(
        after current: MatchAttributes.ContentState,
        match: MatchAttributes
    ) -> MatchAttributes.ContentState? {
        guard current.result == nil, deliveries.indices.contains(current.balls) else {
            return nil
        }

        var next = current
        switch deliveries[current.balls] {
        case .runs(let runs):
            next.runs += runs
            next.lastBall = switch runs {
            case 0: "Dot ball"
            case 1: "1 run"
            case 4: "Four!"
            default: "\(runs) runs"
            }
        case .wicket:
            next.wickets += 1
            next.lastBall = "Wicket!"
        }
        next.balls += 1

        if next.runs >= match.target {
            next.result = "\(match.battingTeam) win by \(10 - next.wickets) wickets"
        } else if next.balls == deliveries.count {
            let margin = match.target - 1 - next.runs
            next.result = if margin == 0 {
                "Match tied"
            } else {
                "\(match.bowlingTeam) win by \(margin) \(margin == 1 ? "run" : "runs")"
            }
        }
        return next
    }
}
