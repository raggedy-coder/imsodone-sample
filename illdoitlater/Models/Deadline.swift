//
//  Deadline.swift
//  im so done
//
//  Created by Rb de Guzman on 8/22/25.
//

import SwiftUI

enum Deadline: Int, CaseIterable, Identifiable {
    case pastDue, today, tomorrow, upcoming, eventually, completed
    var id: Int { rawValue }
    
    var text: String {
        switch self {
        case .pastDue: return Strings.pastDue
        case .today: return Strings.today
        case .tomorrow: return Strings.tomorrow
        case .upcoming: return Strings.upcoming
        case .eventually: return Strings.eventually
        case .completed: return Strings.completed
        }
    }
    
    var color: Color {
        switch self {
        case .pastDue: return .red
        case .today: return .blue
        case .tomorrow: return .orange
        case .upcoming: return .green
        case .eventually: return .yellow
        case .completed: return .gray
        }
    }
}
