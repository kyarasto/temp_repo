//
//  HomeView.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//


import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {

                    header

                    GhostCard {
                        HStack(alignment: .top, spacing: 12) {
                            Image(systemName: "sparkles")
                                .font(.title3)
                                .foregroundStyle(Color.ghostMint)

                            VStack(alignment: .leading, spacing: 6) {
                                Text("Feed placeholder")
                                    .font(.headline)
                                    .foregroundStyle(Color.ghostText)
                                Text("See your friends activities!")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.ghostSubtext)
                            }

                            Spacer()
                        }
                    }

                    GhostCard {
                        HStack {
                            VStack(alignment: .leading, spacing: 6) {
                                Text("Quick action")
                                    .font(.headline)
                                    .foregroundStyle(Color.ghostText)
                                Text("Record a new activity.")
                                    .font(.subheadline)
                                    .foregroundStyle(Color.ghostSubtext)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundStyle(Color.ghostLightBlue)
                        }
                    }
                }
                .padding()
            }
            .background(Color.ghostBg.ignoresSafeArea())
            .navigationTitle("Ghost Routes")
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Move unseen.")
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(Color.ghostText)
        }
        .padding(.top, 4)
    }
}

