//
//  TagView.swift
//  FeelBetter
//
//  Created by Air on 13.02.25.
//

import SwiftUI

struct TagView: View {
    
    let title: String
    let color: Color
    var body: some View {
        HStack {
            Spacer()
            Text(title)
            Spacer()
            Rectangle()
                .fill(color)
                .frame(width: 130, height: 45)
                .cornerRadius(12)
        }
    }
}
