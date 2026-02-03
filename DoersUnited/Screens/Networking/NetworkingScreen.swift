import SwiftUI

// MARK: - Networking Screen (SuperDoer AI)

/// Networking Tab - AI SuperConnector Chat Interface
///
/// Layout:
/// 1. Navigation bar (SuperDoer branding)
/// 2. Chat messages (assistant intro + suggestions)
/// 3. User messages
/// 4. Input field at bottom
///
/// Design Philosophy:
/// - Chat-like interface but NOT ChatGPT
/// - Intent-driven: user states what they want
/// - AI responds with person suggestions
/// - Each suggestion has Network CTA
/// - Feels intentional, professional, premium
struct NetworkingScreen: View {
    @State private var inputText = ""
    @State private var messages: [ChatMessage] = []
    @State private var isTyping = false

    @Environment(\.colorScheme) private var colorScheme

    // Initial welcome message
    private let welcomeMessage = ChatMessage(
        id: "welcome",
        type: .assistant,
        text: "Hi! I'm SuperDoer, your AI networking assistant. Tell me who you're looking to meet and I'll find the right connections for you.",
        timestamp: Date()
    )

    var body: some View {
        VStack(spacing: 0) {
            // Messages
            messagesView

            // Input area
            inputArea
        }
        .background(backgroundColor)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                navigationTitle
            }
        }
        .onAppear {
            if messages.isEmpty {
                messages = [welcomeMessage] + MockData.chatMessages
            }
        }
        .navigationDestination(for: Person.self) { person in
            ProfileScreen(person: person)
        }
    }

    // MARK: - Navigation Title

    private var navigationTitle: some View {
        HStack(spacing: DUSpacing.xxs) {
            LogoImage(size: 28)

            Text("SuperDoer")
                .font(DUFont.headingMedium)
                .foregroundStyle(textPrimaryColor)
        }
    }

    // MARK: - Messages View

    private var messagesView: some View {
        ScrollViewReader { proxy in
            ScrollView {
                LazyVStack(spacing: DUSpacing.md) {
                    ForEach(messages) { message in
                        ChatMessageView(message: message)
                            .id(message.id)
                    }

                    // Typing indicator
                    if isTyping {
                        TypingIndicator()
                            .id("typing")
                    }
                }
                .padding(.horizontal, DUSpacing.screenHorizontal)
                .padding(.top, DUSpacing.md)
                .padding(.bottom, DUSpacing.md)
            }
            .onChange(of: messages.count) { _, _ in
                withAnimation {
                    proxy.scrollTo(messages.last?.id, anchor: .bottom)
                }
            }
        }
    }

    // MARK: - Input Area

    private var inputArea: some View {
        VStack(spacing: 0) {
            Divider()

            ChatInputField(
                text: $inputText,
                placeholder: "Tell me who you want to meet...",
                onSend: sendMessage
            )
            .padding(.horizontal, DUSpacing.screenHorizontal)
            .padding(.vertical, DUSpacing.sm)
            .padding(.bottom, DUSpacing.xxs)
        }
        .background(cardBackground)
    }

    // MARK: - Actions

    private func sendMessage() {
        let text = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }

        // Add user message
        let userMessage = ChatMessage(
            id: UUID().uuidString,
            type: .user,
            text: text,
            timestamp: Date()
        )
        messages.append(userMessage)
        inputText = ""

        // Simulate AI typing
        isTyping = true

        // Simulate AI response (UI only, no real AI)
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isTyping = false

            // Add AI response with suggestions
            let suggestions = Array(MockData.people.shuffled().prefix(2))
            let response = ChatMessage(
                id: UUID().uuidString,
                type: .suggestions(suggestions),
                text: "Here are some suggestions for you:",
                timestamp: Date()
            )
            messages.append(response)
        }
    }

    // MARK: - Colors

    private var backgroundColor: Color {
        colorScheme == .dark ? DUColors.backgroundDark : DUColors.backgroundLight
    }

    private var cardBackground: Color {
        colorScheme == .dark ? DUColors.surfaceDark : DUColors.surfaceLight
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }
}

// MARK: - Chat Message View

private struct ChatMessageView: View {
    let message: ChatMessage

    @Environment(\.colorScheme) private var colorScheme

    var body: some View {
        switch message.type {
        case .user:
            userMessageView

        case .assistant:
            assistantMessageView

        case .suggestions(let people):
            suggestionsMessageView(people: people)
        }
    }

    // MARK: - User Message

    private var userMessageView: some View {
        HStack {
            Spacer()

            VStack(alignment: .trailing, spacing: DUSpacing.xxxs) {
                Text(message.text ?? "")
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(.white)
                    .padding(.horizontal, DUSpacing.md)
                    .padding(.vertical, DUSpacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: DURadius.lg)
                            .fill(DUColors.primary)
                    )

                Text(formattedTime)
                    .font(DUFont.caption)
                    .foregroundStyle(textTertiaryColor)
            }
        }
    }

    // MARK: - Assistant Message

    private var assistantMessageView: some View {
        HStack(alignment: .top, spacing: DUSpacing.xxs) {
            // Avatar
            LogoImage(size: 32)

            VStack(alignment: .leading, spacing: DUSpacing.xxxs) {
                Text(message.text ?? "")
                    .font(DUFont.bodyLarge)
                    .foregroundStyle(textPrimaryColor)
                    .padding(.horizontal, DUSpacing.md)
                    .padding(.vertical, DUSpacing.sm)
                    .background(
                        RoundedRectangle(cornerRadius: DURadius.lg)
                            .fill(surfaceSecondaryColor)
                    )

                Text(formattedTime)
                    .font(DUFont.caption)
                    .foregroundStyle(textTertiaryColor)
            }

            Spacer()
        }
    }

    // MARK: - Suggestions Message

    private func suggestionsMessageView(people: [Person]) -> some View {
        HStack(alignment: .top, spacing: DUSpacing.xxs) {
            // Avatar
            LogoImage(size: 32)

            VStack(alignment: .leading, spacing: DUSpacing.sm) {
                // Text
                if let text = message.text {
                    Text(text)
                        .font(DUFont.bodyLarge)
                        .foregroundStyle(textPrimaryColor)
                }

                // Suggestions cards
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: DUSpacing.sm) {
                        ForEach(people) { person in
                            PersonSuggestionCard(person: person) {
                                // Network action
                            }
                        }
                    }
                }

                // Timestamp
                Text(formattedTime)
                    .font(DUFont.caption)
                    .foregroundStyle(textTertiaryColor)
            }

            Spacer()
        }
    }

    // MARK: - Helpers

    private var formattedTime: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        return formatter.string(from: message.timestamp)
    }

    private var textPrimaryColor: Color {
        colorScheme == .dark ? DUColors.textPrimaryDark : DUColors.textPrimaryLight
    }

    private var textTertiaryColor: Color {
        colorScheme == .dark ? DUColors.textTertiaryDark : DUColors.textTertiaryLight
    }

    private var surfaceSecondaryColor: Color {
        colorScheme == .dark ? DUColors.surfaceSecondaryDark : DUColors.surfaceSecondaryLight
    }
}

// MARK: - Typing Indicator

private struct TypingIndicator: View {
    @State private var dotOpacities: [Double] = [0.4, 0.4, 0.4]

    var body: some View {
        HStack(alignment: .top, spacing: DUSpacing.xxs) {
            LogoImage(size: 32)

            HStack(spacing: 4) {
                ForEach(0..<3) { index in
                    Circle()
                        .fill(DUColors.textSecondaryLight)
                        .frame(width: 8, height: 8)
                        .opacity(dotOpacities[index])
                }
            }
            .padding(.horizontal, DUSpacing.md)
            .padding(.vertical, DUSpacing.sm)
            .background(
                RoundedRectangle(cornerRadius: DURadius.lg)
                    .fill(DUColors.surfaceSecondaryLight)
            )
            .onAppear {
                animateDots()
            }

            Spacer()
        }
    }

    private func animateDots() {
        for i in 0..<3 {
            withAnimation(
                Animation
                    .easeInOut(duration: 0.4)
                    .repeatForever()
                    .delay(Double(i) * 0.15)
            ) {
                dotOpacities[i] = 1.0
            }
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        NetworkingScreen()
    }
}
