//
//  TodaySectionData.swift
//  im so done
//
//  Created by Rb de Guzman on 8/22/25.
//

import SwiftUI

struct TodaySectionData: Identifiable {
    var color: Color
    var id: Int
    var items: [Todo]
    var showItemCount: Bool
    var text: String {
        return baseText + (!items.isEmpty && showItemCount ? " (\(items.count))" : "")
    }
    
    private var baseText: String
    
    static func evaluate(from todos:[Todo]) -> [TodaySectionData] {
        var sections = [TodaySectionData]()
        
        Deadline.allCases.forEach { deadline in
            sections.append(TodaySectionData(deadline: deadline, items: []))
        }
        
        todos.forEach { todo in
            var index = Deadline.eventually.id
            if todo.isCompleted {
                index = Deadline.completed.id
            } else if let dueDate = todo.dueDate {
                if dueDate.isInToday {
                    index = Deadline.today.id
                } else if dueDate.isInTomorrow {
                    index = Deadline.tomorrow.id
                } else if dueDate.isInUpcoming {
                    index = Deadline.upcoming.id
                } else {
                    index = Deadline.pastDue.id
                }
            }

            sections[index].items.append(todo)
        }
        
        return sections.filter { !$0.items.isEmpty }
    }
    
    init(deadline: Deadline, items: [Todo]) {
        self.color = deadline.color
        self.id = deadline.id
        self.items = items
        self.baseText = deadline.text
        self.showItemCount = deadline != .completed
    }
}
