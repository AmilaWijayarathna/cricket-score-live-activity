# Cricket Score Live Activity

An iOS 17+ sample that uses ActivityKit, WidgetKit, and SwiftUI to display a simulated two-over cricket chase between Galle Gladiators and Jaffna Kings on the Lock Screen, Dynamic Island, and a paired Apple Watch.

## Run the demo

1. Open `CricketScore.xcodeproj` in Xcode and select the **CricketScore** scheme.
2. Run on an iPhone simulator with Dynamic Island support, such as iPhone 17 Pro. To run on an iPhone, select a signing team for both targets and give them unique, matching bundle ID prefixes.
3. Tap **Start Live Activity**. Keep the app open for at least five seconds to see the first ball. The score advances once every five seconds while the app is running.
4. Go to Home to see the compact Dynamic Island and press and hold it for the expanded view. Lock the phone to see the latest published score. On first launch, iOS may show an **Allow** prompt on the Lock Screen.
5. Return to the app to resume the chase. The final score is **19/1 after 2.0 overs**. The completed activity can remain on the Lock Screen for up to five minutes. **Stop simulation** requests immediate dismissal.

The app requests a short background execution window so the local simulation can keep publishing after you go Home or lock the phone. iOS controls how long it can run. If that time expires before the match ends, the simulation pauses and resumes when you reopen the app. After the last live snapshot's 15-second freshness window, the Lock Screen and expanded Dynamic Island can show **Waiting for the next score** while retaining the score. All match data is generated on the device.

## Try it on Apple Watch

Pair Apple Watch with the iPhone using watchOS 11 or later and iOS 18 or later. Start a match in Cricket Score on the iPhone, then open the Smart Stack by turning the Digital Crown upward or swiping up from the watch face. The existing iOS widget extension supplies the watch layout, and the system synchronizes the score to the watch.

## Source and article

- [MatchAttributes.swift](Shared/MatchAttributes.swift) defines the score snapshot shared by both targets.
- [MatchSimulation.swift](CricketScore/MatchSimulation.swift) plays a deterministic sequence of deliveries.
- [MatchController.swift](CricketScore/MatchController.swift) requests, updates, restores, and ends the activity.
- [CricketActivityWidget.swift](CricketActivity/CricketActivityWidget.swift) registers the activity configuration.
- [CricketLockScreenView.swift](CricketActivity/CricketLockScreenView.swift) renders the Lock Screen scoreboard.
- [CricketSmartStackView.swift](CricketActivity/CricketSmartStackView.swift) renders the small activity layout used by the Apple Watch Smart Stack.
- [CricketDynamicIsland.swift](CricketActivity/CricketDynamicIsland.swift) connects the [expanded details](CricketActivity/CricketExpandedDetailsView.swift), [compact views](CricketActivity/CricketCompactViews.swift), and [minimal view](CricketActivity/CricketActivityMinimalView.swift) to their Dynamic Island regions.
- [CricketActivityContentViews.swift](CricketActivity/CricketActivityContentViews.swift) contains the shared score, match details, and status text.
