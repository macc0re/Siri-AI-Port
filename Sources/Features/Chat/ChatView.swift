import SwiftUI
import SwiftData

struct ChatView: View {
    @Environment(\\.modelContext) private var modelContext
    let conversation: Conversation
    @State private var draft = ""

    private var orderedMessages: [ChatMessage] {
        conversation.messages.sorted { $0.createdAt < $1.createdAt }
    }

    var body: some View {
        VStack(spacing: 0) {
            if orderedMessages.isEmpty {
                VStack(spacing: 12) {
                    Spacer()
                    Image(systemName: "sparkle")
                        .font(.system(size: 38, weight: .light))
                        .foregroundStyle(.secondary)
                    Text("What can I help with?")
                        .font(.title2.weight(.semibold))
                    Text("The AI provider will be connected in a later phase.")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                        .multilineTextAlignment(.center)
                    Spacer()
                }
                .frame(maxWidth: .infinity)
                .padding(24)
            } else {
                ScrollView {
                    LazyVStack(spacing: 14) {
                        ForEach(orderedMessages) { message in
                            HStack {
                                if message.role == .assistant {
                                    GlassSurface(cornerRadius: 20) {
                                        Text(message.content)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                    }
                                    Spacer(minLength: 48)
                                } else {
                                    Spacer(minLength: 48)
                                    Text(message.content)
                                        .foregroundStyle(.white)
                                        .padding(14)
                                        .background(Color.accentColor, in: RoundedRectangle(cornerRadius: 20))
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
            composer
        }
        .navigationTitle(conversation.title)
        .navigationBarTitleDisplayMode(.inline)
    }

    private var composer: some View {
        HStack(alignment: .bottom, spacing: 10) {
            TextField("Message Siri", text: $draft, axis: .vertical)
                .lineLimit(1...5)
                .textFieldStyle(.plain)
                .padding(.horizontal, 15)
                .padding(.vertical, 12)
                .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 22))

            Button(action: sendMessage) {
                Image(systemName: "arrow.up")
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(width: 42, height: 42)
                    .background(canSend ? Color.accentColor : Color.gray, in: Circle())
            }
            .disabled(!canSend)
            .accessibilityLabel("Send message")
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(.bar)
    }

    private var canSend: Bool {
        !draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    private func sendMessage() {
        let text = draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else { return }
        let message = ChatMessage(content: text, role: .user, conversation: conversation)
        modelContext.insert(message)
        conversation.messages.append(message)
        conversation.updatedAt = .now
        if conversation.title == "New Chat" {
            conversation.title = String(text.prefix(36))
        }
        draft = ""
    }
}
