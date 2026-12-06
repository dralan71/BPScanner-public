// MARK: Views/ReadableWidth.swift

import SwiftUI

private struct ReadableContentWidth: ViewModifier {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: horizontalSizeClass == .regular ? 560 : .infinity)
            .frame(maxWidth: .infinity)
    }
}

extension View {
    /// Caps content to a readable width (centered) in regular horizontal size class; compact is unchanged.
    func readableContentWidth() -> some View {
        modifier(ReadableContentWidth())
    }
}
