//
//  ContentView.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//

import SwiftUI

struct ContentView: View {
    @State private var showSplash = true
    
    var body: some View {
        ZStack {
            MainTabView()
                .opacity(showSplash ? 0 : 1)
            
            SplashView()
                .opacity(showSplash ? 1 : 0)
        }
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeOut(duration: 0.8)) {
                    showSplash = false
                }
            }
        }
    }
}

struct SplashView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.ghostBg, Color.ghostDarkTeal.opacity(0.65)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 16) {

                Image("SplashIcon")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 120, height: 120)
                    .shadow(radius: 18)

                Text("Ghost Routes")
                    .font(.system(size: 34, weight: .bold, design: .rounded))
                    .foregroundStyle(Color.ghostText)

                Text("Your route. Your rules.")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(Color.ghostSubtext)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
            .padding()
        }
    }
}


