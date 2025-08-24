//
//  ClearAllButton.swift
//  im so done
//
//  Created by Rb de Guzman on 8/23/25.
//

import SwiftUI

struct ClearAllButton: View {
    @State private var isPresentingClearAllAlert: Bool = false
    var onClearAll: () -> Void
    
    var body: some View {
        Button(Strings.clearAll) {
            isPresentingClearAllAlert.toggle()
        }
        .textCase(nil)
        .padding([.vertical], 4)
        .padding([.horizontal], 12)
        .background(.red)
        .foregroundStyle(.white)
        .cornerRadius(12).clipped()
        .alert(Strings.clearAllConfirmation, isPresented: $isPresentingClearAllAlert) {
            Button(Strings.cancel, role: .cancel) {}
            Button(Strings.confirm, role: .destructive) {
                onClearAll()
            }
        }
    }
}
