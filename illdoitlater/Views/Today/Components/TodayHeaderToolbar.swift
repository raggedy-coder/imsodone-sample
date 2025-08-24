//
//  TodayHeaderToolbar.swift
//  im so done
//
//  Created by Rb de Guzman on 8/24/25.
//

import SwiftUI

struct TodayHeaderToolbar: ToolbarContent {
    var body: some ToolbarContent {
        ToolbarItem(placement: .principal) {
            HStack {
                Text(Strings.currentWeekday()).font(.title2).bold()
                Text(Strings.currentMonthAndDay()).font(.title2)
            }
        }
    }
}
