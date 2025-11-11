//
//  DashboardView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct DashboardView: View {
    @State private var showMenu = false
    @State private var showSearch = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 0) {
                    // Balance Section
                    VStack(spacing: 4) {
                        Text("$1,243.00")
                            .font(.system(size: 34, weight: .bold))
                        Text("Available Balance")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)
                    .background(Color.white)

                    Divider()

                    // Info Box
                    HStack(spacing: 0) {
                        VStack(spacing: 4) {
                            Text("Total Bill")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                            Text("$32.00")
                                .font(.system(size: 18, weight: .bold))
                        }
                        .frame(maxWidth: .infinity)

                        VStack(spacing: 4) {
                            Text("Split To")
                                .font(.system(size: 14))
                                .foregroundColor(.gray)
                            Text("4")
                                .font(.system(size: 18, weight: .bold))
                        }
                        .frame(maxWidth: .infinity)
                    }
                    .padding(.vertical, 16)
                    .background(Color.neonGreenBackground)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 16)

                    // Friends Share Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Friends Share")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                // New profile button
                                VStack(spacing: 4) {
                                    Circle()
                                        .fill(Color.gray.opacity(0.2))
                                        .frame(width: 56, height: 56)
                                        .overlay(
                                            Image(systemName: "plus")
                                                .foregroundColor(.gray)
                                        )
                                    Text("New")
                                        .font(.system(size: 12))
                                }

                                // Friends
                                ForEach(SampleData.shared.people.prefix(4)) { person in
                                    VStack(spacing: 4) {
                                        AvatarView(initial: person.initial, color: person.avatarColor, size: 56)
                                        Text(person.name.components(separatedBy: " ").first ?? "")
                                            .font(.system(size: 12))
                                            .lineLimit(1)
                                    }
                                }
                            }
                            .padding(.horizontal, 16)
                        }
                    }
                    .padding(.vertical, 8)

                    // Recent Activity Section
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Recent Activity")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.primary)
                            .padding(.horizontal, 16)

                        VStack(spacing: 12) {
                            ForEach(SampleData.shared.activities) { activity in
                                ActivityCardView(activity: activity)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                    .padding(.top, 16)
                    .padding(.bottom, 20)
                }
            }
            .background(Color(UIColor.systemBackground))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: {
                        showMenu = true
                    }) {
                        Image(systemName: "line.3.horizontal")
                            .foregroundColor(.primary)
                    }
                }

                ToolbarItem(placement: .principal) {
                    Text("Dashboard")
                        .font(.system(size: 18, weight: .semibold))
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showSearch = true
                    }) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.primary)
                    }
                }
            }
        }
    }
}

#Preview {
    DashboardView()
}
