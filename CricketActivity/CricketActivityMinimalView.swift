//
//  CricketActivityMinimalView.swift
//  CricketActivity
//
//  Created by Amila on 2026-11-19.
//

import SwiftUI

struct CricketActivityMinimalView: View {
    let attributes: MatchAttributes

    var body: some View {
        CricketIslandTeamView(attributes: attributes, size: 18)
    }
}
