//
//  SampleData.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import Foundation
import SwiftUI

class SampleData {
    static let shared = SampleData()

    // Sample people
    let people: [Person] = [
        Person(
            name: "Alex Johnson",
            initial: "A",
            avatarColor: .blue,
            balance: 15.00,
            lastActivity: "2 hours ago",
            transactions: [
                Transaction(
                    title: "Dinner at Luigi's",
                    date: Calendar.current.date(byAdding: .day, value: 0, to: Date())!,
                    amount: -12.50,
                    paidBy: "Alex",
                    comments: [
                        Comment(
                            author: "Alex",
                            authorInitial: "A",
                            text: "Can you send me the money by Friday?",
                            date: Calendar.current.date(byAdding: .day, value: -2, to: Date())!
                        )
                    ],
                    description: "You owe $12.50 to Alex"
                ),
                Transaction(
                    title: "Concert Tickets",
                    date: Calendar.current.date(byAdding: .day, value: -5, to: Date())!,
                    amount: 27.50,
                    paidBy: "You",
                    description: "Alex owes you $27.50"
                )
            ]
        ),
        Person(
            name: "Sherell Williams",
            initial: "S",
            avatarColor: .purple,
            balance: -32.50,
            lastActivity: "1 day ago"
        ),
        Person(
            name: "William Chen",
            initial: "W",
            avatarColor: .green,
            balance: 8.00,
            lastActivity: "3 days ago"
        ),
        Person(
            name: "Emely Rodriguez",
            initial: "E",
            avatarColor: .pink,
            balance: -12.75,
            lastActivity: "1 week ago"
        )
    ]

    // Sample groups
    let groups: [Group] = [
        Group(
            name: "Weekend Trip",
            iconName: "person.2.fill",
            avatarColor: .indigo,
            memberCount: 4,
            balance: -45.20,
            transactions: [
                Transaction(
                    title: "Hotel Booking",
                    date: Calendar.current.date(byAdding: .day, value: -6, to: Date())!,
                    amount: -120.75,
                    paidBy: "Alex",
                    comments: [
                        Comment(
                            author: "Alex",
                            authorInitial: "A",
                            text: "I've booked the hotel for 2 nights. Here's the confirmation.",
                            date: Calendar.current.date(byAdding: .day, value: -7, to: Date())!
                        )
                    ],
                    description: "Paid by Alex • Split equally"
                ),
                Transaction(
                    title: "Gas for the trip",
                    date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!,
                    amount: 35.50,
                    paidBy: "You",
                    description: "Paid by you • Split equally"
                )
            ]
        ),
        Group(
            name: "Foodies Club",
            iconName: "fork.knife",
            avatarColor: .teal,
            memberCount: 5,
            balance: 12.75
        )
    ]

    // Sample activities
    let activities: [Activity] = [
        Activity(
            title: "Dinner at Luigi's",
            date: Date(),
            amount: -12.50,
            type: .expense(iconName: "fork.knife", color: .red)
        ),
        Activity(
            title: "Reimbursement",
            date: Calendar.current.date(byAdding: .day, value: -1, to: Date())!,
            amount: 25.00,
            type: .reimbursement
        ),
        Activity(
            title: "Movie Tickets",
            date: Calendar.current.date(byAdding: .day, value: -3, to: Date())!,
            amount: -8.75,
            type: .expense(iconName: "film.fill", color: .blue)
        )
    ]

    // Sample subscriptions
    let subscriptions: [Subscription] = [
        Subscription(
            name: "Netflix",
            iconName: "play.rectangle.fill",
            iconColor: .red,
            paidBy: "you",
            monthlyAmount: 15.99,
            yourShare: 11.99
        ),
        Subscription(
            name: "Spotify",
            iconName: "music.note",
            iconColor: .blue,
            paidBy: "William",
            monthlyAmount: 9.99,
            yourShare: -3.33
        )
    ]
}
