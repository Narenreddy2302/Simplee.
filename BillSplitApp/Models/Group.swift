//
//  Group.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import Foundation
import SwiftUI

struct Group: Identifiable, Hashable {
    let id: UUID
    var name: String
    var iconName: String
    var avatarColor: Color
    var memberCount: Int
    var balance: Double // Positive = group owes you, Negative = you owe group
    var transactions: [Transaction]

    init(id: UUID = UUID(), name: String, iconName: String, avatarColor: Color, memberCount: Int, balance: Double, transactions: [Transaction] = []) {
        self.id = id
        self.name = name
        self.iconName = iconName
        self.avatarColor = avatarColor
        self.memberCount = memberCount
        self.balance = balance
        self.transactions = transactions
    }

    var balanceText: String {
        if balance > 0 {
            return "You are owed $\(String(format: "%.2f", balance))"
        } else if balance < 0 {
            return "You owe $\(String(format: "%.2f", abs(balance)))"
        } else {
            return "Settled up"
        }
    }
}
