import Foundation
import HADesignSystemKit
import SwiftUI
import Testing

/// The timer's text changes with every run, so these check that it is drawn rather than snapshot it.
@MainActor
struct WidgetTileTickingDateTests {
    @Test(arguments: WidgetTileKind.allCases)
    func aTickingDateIsDrawnInPlaceOfTheState(kind: WidgetTileKind) throws {
        let ticking = try #require(Self.image(kind: kind, tickingDate: Date(timeIntervalSinceNow: 3600)))
        let still = try #require(Self.image(kind: kind, tickingDate: nil))

        #expect(ticking.pngData() != still.pngData())
    }

    private static func image(kind: WidgetTileKind, tickingDate: Date?) -> UIImage? {
        let tile = WidgetTileView(
            model: .init(
                id: "1",
                title: "Dishwasher",
                subtitle: "In 1 hour",
                tickingDate: tickingDate,
                icon: .thermometerIcon
            ),
            sizeStyle: .single,
            family: .systemSmall,
            kind: kind,
            tinted: false
        )
        return ImageRenderer(content: tile.frame(width: 160, height: 160)).uiImage
    }
}
