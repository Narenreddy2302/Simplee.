//
//  GroupRowView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct GroupRowView: View {
    let group: Group

    var body: some View {
        HStack(spacing: 12) {
            IconAvatarView(iconName: group.iconName, color: group.avatarColor, size: 48)

            VStack(alignment: .leading, spacing: 2) {
                Text(group.name)
                    .font(.system(size: 16, weight: .medium))
                Text(group.balanceText)
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            Text(group.balance < 0 ? "-$\(String(format: "%.2f", abs(group.balance)))" : "+$\(String(format: "%.2f", group.balance))")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(group.balance < 0 ? .red : .green)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    VStack {
        GroupRowView(group: Group(
            name: "Weekend Trip",
            iconName: "person.2.fill",
            avatarColor: .indigo,
            memberCount: 4,
            balance: -45.20
        ))
        GroupRowView(group: Group(
            name: "Foodies Club",
            iconName: "fork.knife",
            avatarColor: .teal,
            memberCount: 5,
            balance: 12.75
        ))
    }
    .padding()
}
