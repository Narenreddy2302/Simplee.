//
//  Subscription.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import Foundation
import SwiftUI

struct Subscription: Identifiable, Hashable {
    let id: UUID
    var name: String
    var iconName: String
    var iconColor: Color
    var paidBy: String
    var monthlyAmount: Double
    var yourShare: Double // Positive = you receive, Negative = you owe

    init(id: UUID = UUID(), name: String, iconName: String, iconColor: Color, paidBy: String, monthlyAmount: Double, yourShare: Double) {
        self.id = id
        self.name = name
        self.iconName = iconName
        self.iconColor = iconColor
        self.paidBy = paidBy
        self.monthlyAmount = monthlyAmount
        self.yourShare = yourShare
    }

    var paidByText: String {
        return "Paid by \(paidBy) • $\(String(format: "%.2f", monthlyAmount))/mo"
    }
}
