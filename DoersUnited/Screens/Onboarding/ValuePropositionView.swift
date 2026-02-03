import SwiftUI

// MARK: - Value Proposition View

/// Swipeable carousel of 3 value proposition pages
///
/// Pages:
/// 1. Event-First Networking
/// 2. AI-Powered Matching
/// 3. Intent-Driven Connections
///
/// Design:
/// - Horizontal paging with TabView
/// - Page indicators at bottom
/// - Skip or Continue CTA
struct ValuePropositionView: View {
    let onContinue: () -> Void

    @State private var currentPage = 0
    @Environment(\.colorScheme) private var colorScheme

    private let pages = ValuePropositionPage.allPages

    var body: some View {
        VStack(spacing: 0) {
            // Skip button
            HStack {
                Spacer()
                Button("Skip") {
                    onContinue()
                }
                .font(DUFont.buttonMedium)
                .foregroundStyle(textSecondaryColor)
            }
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.top, DUSpacing.sm)

            // Page content
            TabView(selection: $currentPage) {
                ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                    PropositionPageView(page: page)
                        .tag(index)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))

            // Page indicator
            pageIndicator
                .padding(.bottom, DUSpacing.lg)

            // Continue button
            Button(action: handleContinue) {
                Text(currentPage == pages.count - 1 ? "Continue" : "Next")
                    .font(DUFont.buttonLarge)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 56)
                    .background(
                        RoundedRectangle(cornerRadius: DURadius.xl)
                            .fill(DUColors.primary)
                    )
            }
            .buttonStyle(.plain)
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.bottom, DUSpacing.xxl)
        }
    }

    // MARK: - Page Indicator

    private var pageIndicator: some View {
        HStack(spacing: DUSpacing.xxs) {
            ForEach(0..<pages.count, id: \.self) { index in
                Circle()
                    .fill(index == currentPage ? DUColors.primary : indicatorInactiveColor)
                    .frame(width: index == currentPage ? 10 : 8, height: index == currentPage ? 10 : 8)
                    .animation(.easeInOut(duration: 0.2), value: currentPage)
            }
        }
    }

    // MARK: - Actions

    private func handleContinue() {
        if currentPage < pages.count - 1 {
            withAnimation {
                currentPage += 1
            }
        } else {
            onContinue()
        }
    }

    // MARK: - Colors

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }

    private var indicatorInactiveColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Value Proposition Page Data

struct ValuePropositionPage {
    let icon: String
    let iconColors: [Color]
    let title: String
    let description: String

    static let allPages: [ValuePropositionPage] = [
        ValuePropositionPage(
            icon: "calendar.badge.checkmark",
            iconColors: [Color(hex: "8B5CF6"), Color(hex: "6366F1")],
            title: "Event-First\nNetworking",
            description: "Connect with founders, investors, and operators at curated events. No endless scrolling, just meaningful introductions."
        ),
        ValuePropositionPage(
            icon: "sparkles",
            iconColors: [Color(hex: "F59E0B"), Color(hex: "EF4444")],
            title: "AI-Powered\nMatching",
            description: "Our SuperDoer AI understands who you're looking for and surfaces the perfect matches based on your intent."
        ),
        ValuePropositionPage(
            icon: "arrow.triangle.merge",
            iconColors: [Color(hex: "10B981"), Color(hex: "06B6D4")],
            title: "Intent-Driven\nConnections",
            description: "State what you need—investors, partners, or advice—and we'll connect you with people who can help."
        )
    ]
}

// MARK: - Proposition Page View

private struct PropositionPageView: View {
    let page: ValuePropositionPage

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        VStack(spacing: DUSpacing.xl) {
            Spacer()

            // Icon
            ZStack {
                // Glow background
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                page.iconColors[0].opacity(0.3),
                                page.iconColors[0].opacity(0)
                            ],
                            center: .center,
                            startRadius: 50,
                            endRadius: 120
                        )
                    )
                    .frame(width: 240, height: 240)

                // Icon circle
                Circle()
                    .fill(
                        LinearGradient(
                            colors: page.iconColors,
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 120, height: 120)
                    .overlay(
                        Image(systemName: page.icon)
                            .font(.system(size: 48, weight: .medium))
                            .foregroundStyle(.white)
                    )
                    .shadow(color: page.iconColors[0].opacity(0.4), radius: 20, x: 0, y: 10)
            }

            // Text content
            VStack(spacing: DUSpacing.md) {
                Text(page.title)
                    .font(DUFont.displayMedium)
                    .foregroundStyle(textPrimaryColor)
                    .multilineTextAlignment(.center)

                Text(page.description)
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textSecondaryColor)
                    .multilineTextAlignment(.center)
                    .lineSpacing(4)
                    .padding(.horizontal, DUSpacing.lg)
            }

            Spacer()
            Spacer()
        }
        .padding(.horizontal, DUSpacing.screenHorizontal)
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textSecondaryColor: Color {
        colorScheme == .dark ? DUColors.textSecondaryDark : DUColors.textSecondaryLight
    }
}

// MARK: - Preview

#Preview {
    ValuePropositionView {}
}
