//
//  DueDateOption.swift
//  im so done
//
//  Created by RB de Guzman on 6/1/25.
//

import Foundation

enum DueDateOption: String, CaseIterable, Identifiable {
    case none, today, tomorrow, nextWeek, pickDate
    var id: Self { self }
    
    var text: String {
        switch self {
        case .none: return Strings.none
        case .today: return Strings.today
        case .tomorrow: return Strings.tomorrow
        case .nextWeek : return Strings.nextWeek
        case .pickDate: return Strings.pickDate
        }
    }
    
    var correspondingDate: Date? {
        switch self {
        case .none: return nil
        case .today: return Date.today
        case .tomorrow: return Date.tomorrow
        case .nextWeek: return Date.nextWeek
        case .pickDate: return nil
        }
    }
    
    static func from(_ todo: Todo) -> DueDateOption {
        guard let dueDate = todo.dueDate else { return .none }
        if dueDate.isInUpcoming { return .pickDate }
        if dueDate.isInNextWeek { return .nextWeek }
        if dueDate.isInTomorrow { return .tomorrow }
        if dueDate.isInToday { return .today }
        return .pickDate
    }
}
