//
//  TodayFooterToolbar.swift
//  im so done
//
//  Created by Rb de Guzman on 8/23/25.
//

import SwiftUI

struct TodayFooterToolbar: ToolbarContent {
    @State private var isPresentingNewTodoView: Bool = false
    var onShowAll: () -> Void
    var onCollapseAll: () -> Void
    
    var body: some ToolbarContent {
        ToolbarItem(placement: .bottomBar) {
            Button {
                isPresentingNewTodoView.toggle()
            } label: {
                HStack {
                    SystemImage(icon: .new)
                    Text(Strings.newTodo)
                }
            }.sheet(isPresented: $isPresentingNewTodoView) {
                NewTodoView()
            }
        }
        ToolbarItem(placement: .bottomBar) {
            Menu {
                Section(Strings.show) {
                    Button(Strings.showAll) { onShowAll() }
                    Button(Strings.collapseAll) { onCollapseAll() }
                }
            } label: {
                SystemImage(icon: .filter)
            }.menuOrder(.fixed)
        }
    }
}
