//
//  PersonRowView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct PersonRowView: View {
    let person: Person

    var body: some View {
        HStack(spacing: 12) {
            AvatarView(initial: person.initial, color: person.avatarColor, size: 48)

            VStack(alignment: .leading, spacing: 2) {
                Text(person.name)
                    .font(.system(size: 16, weight: .medium))
                Text("Last activity: \(person.lastActivity)")
                    .font(.system(size: 12))
                    .foregroundColor(.gray)
            }

            Spacer()

            Text(person.balance < 0 ? "-$\(String(format: "%.2f", abs(person.balance)))" : "$\(String(format: "%.2f", person.balance))")
                .font(.system(size: 16, weight: .medium))
                .foregroundColor(person.balance < 0 ? .red : .green)
        }
        .padding(.vertical, 8)
    }
}

#Preview {
    VStack {
        PersonRowView(person: Person(
            name: "Alex Johnson",
            initial: "A",
            avatarColor: .blue,
            balance: 15.00,
            lastActivity: "2 hours ago"
        ))
        PersonRowView(person: Person(
            name: "Sherell Williams",
            initial: "S",
            avatarColor: .purple,
            balance: -32.50,
            lastActivity: "1 day ago"
        ))
    }
    .padding()
}
