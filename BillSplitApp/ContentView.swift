//
//  ContentView.swift
//  BillSplitApp
//
//  Created by Claude Code
//

import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {
            DashboardView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Dashboard")
                }
                .tag(0)

            PeopleView()
                .tabItem {
                    Image(systemName: "person.2.fill")
                    Text("People")
                }
                .tag(1)

            GroupsView()
                .tabItem {
                    Image(systemName: "person.3.fill")
                    Text("Groups")
                }
                .tag(2)

            SubscriptionsView()
                .tabItem {
                    Image(systemName: "calendar")
                    Text("Subscriptions")
                }
                .tag(3)
        }
        .accentColor(.appOrange)
    }
}

#Preview {
    ContentView()
}
