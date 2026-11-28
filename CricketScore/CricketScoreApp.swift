//
//  CricketScoreApp.swift
//  CricketScore
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI

@main
struct CricketScoreApp: App {
    var body: some Scene {
        WindowGroup {
            ScoreboardView()
        }
    }
}

struct ScoreboardView: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var controller = MatchController()

    private let accent = Color(red: 0.72, green: 0.98, blue: 0.41)

    var body: some View {
        let activity = controller.activity
        let clockID = scenePhase != .background || controller.canRunInBackground ? activity?.id : nil

        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Cricket Score")
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)

                scorecard

                VStack(alignment: .leading, spacing: 12) {
                    if activity == nil {
                        Button(controller.score.result == nil ? "Start Live Activity" : "Start another match") {
                            controller.start()
                        }
                        .buttonStyle(.borderedProminent)
                    } else {
                        Button("Stop simulation", role: .destructive) {
                            Task { await controller.stop() }
                        }
                        .buttonStyle(.bordered)
                        .disabled(controller.isEnding)
                    }

                    if let error = controller.errorMessage {
                        Text(error)
                            .foregroundStyle(.red)
                    }

                    Text("One simulated ball every five seconds. Updates can continue briefly on the Lock Screen or Dynamic Island. Reopen the app if the score stops changing.")
                        .foregroundStyle(.secondary)
                }
                .font(.subheadline)
            }
            .frame(maxWidth: 480)
            .padding(24)
            .frame(maxWidth: .infinity)
        }
        .background(Color(red: 0.05, green: 0.08, blue: 0.11).ignoresSafeArea())
        .preferredColorScheme(.dark)
        .tint(accent)
        .onChange(of: scenePhase) { _, phase in
            if phase == .active {
                controller.prepareBackgroundUpdates()
            }
        }
        .task(id: clockID) {
            if let clockID {
                await controller.runClock(for: clockID)
            }
        }
        .task(id: activity?.id) {
            if let activity {
                await controller.observeState(of: activity)
            }
        }
    }

    private var scorecard: some View {
        let match = controller.match
        let score = controller.score

        return VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 8) {
                CricketTeamLogo(assetName: match.battingLogo)
                Text(match.battingTeam)
                    .font(.title2.bold())
            }
            HStack(spacing: 8) {
                Text("vs")
                CricketTeamLogo(assetName: match.bowlingLogo)
                Text(match.bowlingTeam)
            }
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Text(score.score)
                .font(.system(size: 56, weight: .bold, design: .monospaced))
                .monospacedDigit()
                .foregroundStyle(accent)
                .accessibilityLabel("\(score.runs) runs for \(score.wickets) wickets")
                .contentTransition(.numericText())

            ViewThatFits(in: .horizontal) {
                HStack(spacing: 16) {
                    Text("\(score.overs) overs")
                    Text("Target \(match.target)")
                }
                VStack(alignment: .leading, spacing: 4) {
                    Text("\(score.overs) overs")
                    Text("Target \(match.target)")
                }
            }
            .font(.subheadline.monospacedDigit())

            Divider()
            Text(score.result ?? score.lastBall)
                .font(.body.weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(24)
        .background(
            Color(red: 0.10, green: 0.16, blue: 0.21),
            in: RoundedRectangle(cornerRadius: 20)
        )
    }
}
