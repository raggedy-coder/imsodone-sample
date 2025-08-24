//
//  Todo.swift
//  illdoitlater
//
//  Created by RB de Guzman on 12/27/24.
//

import Foundation
import SwiftData

@Model
class Todo {
    @Attribute(.unique) var uid: String
    var text: String
    var dueDate: Date?
    var isCompleted: Bool
    
    init(uid: String? = nil, text: String, dueDate: Date? = nil, isCompleted: Bool = false) {
        self.uid = uid ?? UUID().uuidString
        self.text = text
        self.dueDate = dueDate
        self.isCompleted = isCompleted
    }    
}
