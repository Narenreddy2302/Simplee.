//
//  AvatarView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct AvatarView: View {
    let initial: String
    let color: Color
    let size: CGFloat

    var body: some View {
        Circle()
            .fill(color)
            .frame(width: size, height: size)
            .overlay(
                Text(initial)
                    .font(.system(size: size * 0.4, weight: .medium))
                    .foregroundColor(.white)
            )
    }
}

struct IconAvatarView: View {
    let iconName: String
    let color: Color
    let size: CGFloat

    var body: some View {
        Circle()
            .fill(color)
            .frame(width: size, height: size)
            .overlay(
                Image(systemName: iconName)
                    .font(.system(size: size * 0.4))
                    .foregroundColor(.white)
            )
    }
}

#Preview {
    VStack(spacing: 20) {
        AvatarView(initial: "A", color: .blue, size: 56)
        IconAvatarView(iconName: "person.2.fill", color: .purple, size: 56)
    }
    .padding()
}
