//
//  UIComponents.swift
//  GhostRoutes
//
//  Created by Zoie Geronimi on 2/15/26.
//

import SwiftUI

struct GhostCard<Content: View>: View {
    let content: Content
    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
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
}

struct GhostChip: View {
    let text: String
    let systemImage: String?

    init(_ text: String, systemImage: String? = nil) {
        self.text = text
        self.systemImage = systemImage
    }

    var body: some View {
        HStack(spacing: 6) {
            if let systemImage {
                Image(systemName: systemImage)
            }
            Text(text)
        }
        .font(.caption.weight(.semibold))
        .foregroundStyle(Color.ghostLightBlue)
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(
            Capsule()
                .fill(Color.ghostDarkTeal.opacity(0.35))
        )
        .overlay(
            Capsule()
                .stroke(Color.ghostLightBlue.opacity(0.25), lineWidth: 1)
        )
    }
}
