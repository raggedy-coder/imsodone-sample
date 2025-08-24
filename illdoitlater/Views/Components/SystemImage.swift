//
//  SystemImage.swift
//  im so done
//
//  Created by RB de Guzman on 6/5/25.
//

import SwiftUI

enum SystemIcon: String {
    case checkmark = "circle"
    case checkmarkFilled = "checkmark.circle.fill"
    case chevronDown = "chevron.down"
    case chevronRight = "chevron.right"
    case filter = "line.3.horizontal.decrease"
    case new = "plus.circle"
    
    var id: String { return rawValue }
}

struct SystemImage: View {
    var icon: SystemIcon
    
    var body: some View {
        Image(systemName: icon.rawValue)
    }
}
