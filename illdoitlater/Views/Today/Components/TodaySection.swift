//
//  TodaySection.swift
//  im so done
//
//  Created by Rb de Guzman on 8/22/25.
//

import SwiftUI

struct TodaySection: View {
    let data: TodaySectionData
    @Environment(\.modelContext) private var context
    @Binding var isExpanded: Bool
    
    private func delete(_ indexes: IndexSet) {
        indexes.forEach { index in context.delete(data.items[index]) }
        if context.hasChanges {
            try? context.save()
        }
    }
    
    var body: some View {
        Section(isExpanded: $isExpanded) {
            ForEach(data.items) { todo in
                NavigationLink(value: todo) {
                    TodoRow(todo)
                }
            }.onDelete { indexes in
                delete(indexes)
            }
        } header: {
            HStack(alignment: .center) {
                Button {
                    isExpanded.toggle()
                } label: {
                    HStack(alignment: .center) {
                        SystemImage(icon: isExpanded ? .chevronDown : .chevronRight)
                        Text(data.text).font(.headline)
                        Spacer()
                    }
                }
                .font(.caption)
                .foregroundStyle(data.color)
                .textCase(nil)
                if data.id == Deadline.pastDue.id && !data.items.isEmpty {
                    Spacer()
                    ClearAllButton {
                        delete(IndexSet(data.items.indices))
                    }
                }
            }
        }.listRowSeparator(.hidden)
    }
}
