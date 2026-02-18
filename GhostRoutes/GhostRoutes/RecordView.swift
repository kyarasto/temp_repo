//
//  RecordView.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//

import SwiftUI

struct RecordView: View {
    private let activities: [(String, String)] = [
        ("Walk", "figure.walk"),
        ("Run", "figure.run"),
        ("Bike", "bicycle"),
        ("Hike", "figure.hiking"),
        ("Other", "sparkles")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {

                    ForEach(activities, id: \.0) { item in
                        ModernActivityButton(title: item.0, icon: item.1) {
                            print("Start \(item.0)")
                        }
                    }

                    GhostCard {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "lock.shield")
                                .foregroundStyle(Color.ghostLightBlue)
                                .font(.title3)
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Current Privacy Settings")
                                    .font(.headline)
                                    .foregroundStyle(Color.ghostText)
                                Text("Your recorded activity maps are currently set to 'Blurred'. To change this, please access your privacy settings in 'Profile'")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.ghostSubtext)
                            }
                            Spacer()
                        }
                    }

                    Spacer(minLength: 12)
                }
                .padding()
            }
            .background(Color.ghostBg.ignoresSafeArea())
            .navigationTitle("Record An Activity")
        }
    }

}

struct ModernActivityButton: View {
    let title: String
    let icon: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ZStack {
                    RoundedRectangle(cornerRadius: 14, style: .continuous)
                        .fill(Color.ghostDarkTeal.opacity(0.55))
                        .frame(width: 46, height: 46)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .stroke(Color.ghostStroke, lineWidth: 1)
                        )
                    Image(systemName: icon)
                        .foregroundStyle(Color.ghostMint)
                        .font(.title3)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(Color.ghostText)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .foregroundStyle(Color.ghostLightBlue)
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .fill(Color.ghostSurface2)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 18, style: .continuous)
                    .stroke(Color.ghostStroke, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}

