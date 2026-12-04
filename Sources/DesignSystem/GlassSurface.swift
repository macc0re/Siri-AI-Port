import SwiftUI

struct GlassSurface<Content: View>: View {
    var cornerRadius: CGFloat = 24
    @ViewBuilder var content: Content

    var body: some View {
        Group {
            if #available(iOS 26.0, *) {
                content
                    .padding(16)
                    .glassEffect(.regular, in: .rect(cornerRadius: cornerRadius))
            } else {
                content
                    .padding(16)
                    .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: cornerRadius))
            }
        }
    }
}
