//
//  CricketActivityWidget.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import ActivityKit
import SwiftUI
import WidgetKit

@main
private enum CricketActivityExtension {
    @MainActor
    static func main() {
        if #available(iOS 18.0, *) {
            CricketActivityWidget.main()
        } else {
            CricketLegacyActivityWidget.main()
        }
    }
}

@available(iOS 18.0, *)
struct CricketActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: MatchAttributes.self) { context in
            CricketActivityFamilyView(context: context)
        } dynamicIsland: { context in
            CricketDynamicIsland.configuration(for: context)
        }
        .supplementalActivityFamilies([.small])
    }
}

private struct CricketLegacyActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: MatchAttributes.self) { context in
            CricketLockScreenView(context: context)
        } dynamicIsland: { context in
            CricketDynamicIsland.configuration(for: context)
        }
    }
}

@available(iOS 18.0, *)
private struct CricketActivityFamilyView: View {
    @Environment(\.activityFamily) private var activityFamily

    let context: ActivityViewContext<MatchAttributes>

    var body: some View {
        if activityFamily == .small {
            CricketSmartStackView(context: context)
        } else {
            CricketLockScreenView(context: context)
        }
    }
}
