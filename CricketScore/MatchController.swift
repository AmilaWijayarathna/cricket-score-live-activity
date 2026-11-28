//
//  MatchController.swift
//  CricketScore
//
//  Created by Amila on 2026-11-19.
//

import ActivityKit
import Foundation
import Observation
import UIKit

@MainActor
@Observable
final class MatchController {
    private(set) var match = MatchAttributes.demo
    private(set) var score = MatchAttributes.ContentState()
    private(set) var activity: Activity<MatchAttributes>?
    private(set) var isEnding = false
    private(set) var errorMessage: String?
    private var backgroundTask: UIBackgroundTaskIdentifier = .invalid

    var canRunInBackground: Bool { backgroundTask != .invalid }

    init() {
        guard let existing = Activity<MatchAttributes>.activities.first(where: {
            $0.activityState == .active || $0.activityState == .stale
        }) else { return }

        activity = existing
        match = existing.attributes
        score = existing.content.state
    }

    func start() {
        guard activity == nil, !isEnding else { return }
        errorMessage = nil

        guard ActivityAuthorizationInfo().areActivitiesEnabled else {
            errorMessage = "Live Activities are disabled. Enable them in Settings and try again."
            return
        }

        let initial = MatchAttributes.ContentState()
        do {
            activity = try Activity.request(
                attributes: match,
                content: liveContent(initial),
                pushType: nil
            )
            score = initial
        } catch {
            errorMessage = "Couldn't start the Live Activity. \(error.localizedDescription)"
        }
    }

    func runClock(for activityID: String) async {
        guard activity?.id == activityID, !Task.isCancelled else { return }
        prepareBackgroundUpdates()

        while !Task.isCancelled {
            do {
                try await Task.sleep(for: .seconds(5))
            } catch {
                return
            }

            guard !Task.isCancelled,
                  !isEnding,
                  UIApplication.shared.applicationState != .background || canRunInBackground,
                  let activity,
                  activity.id == activityID,
                  let next = MatchSimulation.next(after: score, match: match)
            else { return }

            score = next
            if next.result != nil {
                await finish(activity, with: .after(.now.addingTimeInterval(300)))
                return
            }

            await activity.update(liveContent(next))
        }
    }

    func observeState(of activity: Activity<MatchAttributes>) async {
        handleState(activity.activityState, for: activity.id)
        for await state in activity.activityStateUpdates {
            handleState(state, for: activity.id)
        }
    }

    func stop() async {
        guard let activity, !isEnding else { return }
        score.result = "Simulation stopped"
        await finish(activity, with: .immediate)
    }

    func prepareBackgroundUpdates() {
        guard activity != nil, !isEnding, !canRunInBackground,
              UIApplication.shared.applicationState != .background else { return }

        backgroundTask = UIApplication.shared.beginBackgroundTask(withName: "Finish cricket simulation") {
            self.endBackgroundUpdates()
        }
    }

    private func endBackgroundUpdates() {
        guard canRunInBackground else { return }
        let task = backgroundTask
        backgroundTask = .invalid
        UIApplication.shared.endBackgroundTask(task)
    }

    private func liveContent(
        _ score: MatchAttributes.ContentState
    ) -> ActivityContent<MatchAttributes.ContentState> {
        ActivityContent(state: score, staleDate: .now.addingTimeInterval(15))
    }

    private func finish(
        _ activity: Activity<MatchAttributes>,
        with policy: ActivityUIDismissalPolicy
    ) async {
        isEnding = true
        await activity.end(ActivityContent(state: score, staleDate: nil), dismissalPolicy: policy)
        self.activity = nil
        isEnding = false
        endBackgroundUpdates()
    }

    private func handleState(_ state: ActivityState, for activityID: String) {
        guard activity?.id == activityID, !isEnding else { return }
        if state == .dismissed || state == .ended {
            activity = nil
            score.result = "Live Activity ended"
            endBackgroundUpdates()
        }
    }
}
