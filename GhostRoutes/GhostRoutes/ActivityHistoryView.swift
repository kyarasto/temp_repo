//
//  ActivityHistoryView.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//


import SwiftUI

struct ActivityHistoryView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {

                    GhostCard {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "clock.arrow.circlepath")
                                .font(.title3)
                                .foregroundStyle(Color.ghostMint)

                            VStack(alignment: .leading, spacing: 6) {
                                Text("Activity History")
                                    .font(.headline)
                                    .foregroundStyle(Color.ghostText)

                                Text("Past activities will be listed here")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.ghostSubtext)
                            }

                            Spacer()
                        }
                    }

                    // Fake items for class demo
                    VStack(spacing: 10) {
                        ActivityHistoryRow(title: "Evening Run", meta: "2.4 mi • 24 min", privacy: "Private Map", icon: "figure.run")
                        ActivityHistoryRow(title: "Walk", meta: "1.1 mi • 19 min", privacy: "Public Map • Blurred", icon: "figure.walk")
                        ActivityHistoryRow(title: "Bike", meta: "5.8 mi • 31 min", privacy: "Public Map • Blurred", icon: "bicycle")
                    }
                }
                .padding()
            }
            .background(Color.ghostBg.ignoresSafeArea())
            .navigationTitle("Activity")
        }
    }
}

struct ActivityHistoryRow: View {
    let title: String
    let meta: String
    let privacy: String
    let icon: String

    var body: some View {
        GhostCard {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(Color.ghostMint)
                    .frame(width: 32)

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(title)
                            .font(.headline)
                            .foregroundStyle(Color.ghostText)
                        Spacer()
                        Text("Today")
                            .font(.caption.weight(.semibold))
                            .foregroundStyle(Color.ghostSubtext)
                    }

                    Text(meta)
                        .font(.subheadline)
                        .foregroundStyle(Color.ghostSubtext)

                    HStack(spacing: 8) {
                        GhostChip(privacy, systemImage: "lock")
                    }
                }

                Image(systemName: "chevron.right")
                    .foregroundStyle(Color.ghostLightBlue.opacity(0.9))
            }
        }
    }
}

#Preview {
    ActivityHistoryView()
        .preferredColorScheme(.dark)
}
