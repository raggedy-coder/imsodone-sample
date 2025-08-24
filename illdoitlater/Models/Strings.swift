//
//  Strings.swift
//  im so done
//
//  Created by RB de Guzman on 5/13/25.
//

import Foundation

enum Strings {
    static let cancel = "Cancel"
    static let clearAll = "Clear all"
    static let clearAllConfirmation = "Delete all past due todos?"
    static let collapseAll = "Collapse all"
    static let completed = "Completed"
    static let confirm = "Confirm"
    static func currentWeekday() -> String { return Date().formatted(Date.FormatStyle().weekday(.wide)) }
    static func currentMonthAndDay() -> String { return Date().formatted(Date.FormatStyle().month(.wide).day()) }
    static let delete = "Delete"
    static let dueDate = "Due Date"
    static let eventually = "Eventually"
    static let exit = "Exit"
    static let exitWithoutSaving = "Exit without saving?"
    static let newTodo = "New Todo"
    static let newTodoPlaceholder = "What do you need to do?"
    static let nextWeek = "Next Week"
    static let none = "None"
    static let pastDue = "Past Due"
    static let pickDate = "Pick Date"
    static let sections = "Sections"
    static let show = "Show"
    static let showAll = "Show all"
    static let today = "Today"
    static func todayNavigationTitle() -> String {
        return currentWeekday() + "\n" + currentMonthAndDay()
    }
    static let tomorrow = "Tomorrow"
    static let upcoming = "Upcoming"
}
