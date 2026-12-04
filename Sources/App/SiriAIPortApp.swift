import SwiftUI
import SwiftData

@main
struct SiriAIPortApp: App {
    var body: some Scene {
        WindowGroup {
            ConversationListView()
        }
        .modelContainer(for: [Conversation.self, ChatMessage.self])
    }
}
