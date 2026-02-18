//
//  MainTabView.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//


import SwiftUI

struct MainTabView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
            
            ActivityHistoryView()
                .tabItem {
                    Label("Activity", systemImage: "list.bullet")
                }
            
            RecordView()
                .tabItem {
                    Label("Record", systemImage: "record.circle")
                }
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
        }
        .accentColor(.ghostMint)
    }
}
