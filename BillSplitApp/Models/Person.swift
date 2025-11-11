//
//  Person.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import Foundation
import SwiftUI

struct Person: Identifiable, Hashable {
    let id: UUID
    var name: String
    var initial: String
    var avatarColor: Color
    var balance: Double // Positive = they owe you, Negative = you owe them
    var lastActivity: String
    var transactions: [Transaction]

    init(id: UUID = UUID(), name: String, initial: String, avatarColor: Color, balance: Double, lastActivity: String, transactions: [Transaction] = []) {
        self.id = id
        self.name = name
        self.initial = initial
        self.avatarColor = avatarColor
        self.balance = balance
        self.lastActivity = lastActivity
        self.transactions = transactions
    }

    var balanceText: String {
        if balance > 0 {
            return "$\(String(format: "%.2f", balance)) owed to you"
        } else if balance < 0 {
            return "You owe $\(String(format: "%.2f", abs(balance)))"
        } else {
            return "Settled up"
        }
    }
}
