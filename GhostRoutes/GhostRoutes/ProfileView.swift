//
//  ProfileView.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//


import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {

                    headerCard

                    settingsSection
                }
                .padding()
            }
            .background(Color.ghostBg.ignoresSafeArea())
            .navigationTitle("Profile")
        }
    }


    private var headerCard: some View {
        GhostCard {
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(Color.ghostDarkTeal.opacity(0.65))
                        .frame(width: 64, height: 64)
                        .overlay(
                            Circle()
                                .stroke(Color.ghostStroke, lineWidth: 1)
                        )

                    Image(systemName: "ghost")
                        .font(.title2)
                        .foregroundStyle(Color.ghostMint)
                }

                VStack(alignment: .leading, spacing: 6) {
                    Text("Zoie")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(Color.ghostText)
                }

                Spacer()
            }
        }
    }

    private var statsRow: some View {
        HStack(spacing: 12) {
            statCard(title: "Activities", value: "—", systemImage: "figure.run")
            statCard(title: "Profile", value: "Private", systemImage: "lock")
        }
    }

    private func statCard(title: String, value: String, systemImage: String) -> some View {
        GhostCard {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Image(systemName: systemImage)
                        .foregroundStyle(Color.ghostLightBlue)
                    Spacer()
                }

                Text(title)
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Color.ghostSubtext)

                Text(value)
                    .font(.system(size: 20, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.ghostText)
            }
        }
    }

    private var settingsSection: some View {
        GhostCard {
            VStack(alignment: .leading, spacing: 10) {
                Text("Settings")
                    .font(.headline)
                    .foregroundStyle(Color.ghostText)

                ProfileRow(title: "Profile Visibility", subtitle: "Private", icon: "lock")
                Divider().overlay(Color.ghostStroke)
                ProfileRow(title: "Map Visibility", subtitle: "Blurred", icon: "drop")
                Divider().overlay(Color.ghostStroke)
                ProfileRow(title: "Notifications", subtitle: "Off", icon: "bell.slash")
            }
        }
    }

}

struct ProfileRow: View {
    let title: String
    let subtitle: String
    let icon: String

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(Color.ghostDarkTeal.opacity(0.55))
                    .frame(width: 40, height: 40)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .stroke(Color.ghostStroke, lineWidth: 1)
                    )

                Image(systemName: icon)
                    .foregroundStyle(Color.ghostMint)
            }

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Color.ghostText)

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(Color.ghostSubtext)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundStyle(Color.ghostLightBlue.opacity(0.9))
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
