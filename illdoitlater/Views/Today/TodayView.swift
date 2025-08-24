//
//  TodayView.swift
//  im so done
//
//  Created by RB de Guzman on 6/4/25.
//

import SwiftUI
import SwiftData

struct TodayView: View {
    @Query(sort: \Todo.dueDate) private var todos: [Todo]
    @State var expandedSections: Set<Int> = Set([Deadline.today.id, Deadline.tomorrow.id, Deadline.upcoming.id, Deadline.eventually.id])
    
    private func bindingExpandedSection(id: Int) -> Binding<Bool> {
        Binding<Bool> { expandedSections.contains(id) }
        set: { newValue in
            if newValue {
                expandedSections.insert(id)
            } else {
                expandedSections.remove(id)
            }
        }
    }
    
    private func collapseAll() {
        expandedSections = []
    }
    
    private func showAll() {
        expandedSections = Set(Deadline.allCases.map { $0.id })
    }
    
    var body: some View {
        let collection = TodaySectionData.evaluate(from: todos)
        
        NavigationStack {
            VStack(alignment: .center) {
                List { //Body
                    ForEach(collection) { sectionData in
                        TodaySection(data: sectionData, isExpanded: bindingExpandedSection(id: sectionData.id))
                    }
                }
                .listStyle(.grouped)
                .scrollContentBackground(.hidden)
            }
            .toolbar { //Header
                TodayHeaderToolbar()
                TodayFooterToolbar(onShowAll: showAll, onCollapseAll: collapseAll)
            }.navigationDestination(for: Todo.self) { todo in
                EditTodoView(todo)
            }
        }
    }
}

#Preview {
    TodayView()
}
