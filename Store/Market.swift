import SwiftUI
import UIKit

struct Seller: Decodable {
    let name, area, region, kind, description: String
}

struct Product: Decodable, Identifiable {
    let id, name, channel, category, portion, time, image, description, allergens: String
    let price: Int
    let methods, keywords: [String]
    let seller: Seller

    func matches(_ query: String) -> Bool {
        let term = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let terms = [name, seller.name, seller.area, seller.region, category] + keywords
        return term.isEmpty || terms.contains { $0.localizedCaseInsensitiveContains(term) }
    }

    var photo: Image {
        if let path = Bundle.main.path(forResource: image, ofType: "webp"),
           let photo = UIImage(contentsOfFile: path) {
            return Image(uiImage: photo)
        }
        return Image(systemName: "fork.knife")
    }
}

func ringgit(_ sen: Int) -> String {
    String(format: "RM %d.%02d", sen / 100, sen % 100)
}

@MainActor @Observable
final class Market {
    let products: [Product]
    private let defaults = UserDefaults.standard
    private(set) var quantities: [String: Int] {
        didSet { defaults.set(quantities, forKey: "basket") }
    }
    private(set) var saved: Set<String> {
        didSet { defaults.set(Array(saved), forKey: "saved") }
    }
    var basket: [Product] { products.filter { quantities[$0.id] != nil } }
    var count: Int { quantities.values.reduce(0, +) }
    var total: Int { basket.reduce(0) { $0 + $1.price * quantity($1) } }

    init() {
        let url = Bundle.main.url(forResource: "catalog", withExtension: "json")
        let data = url.flatMap { try? Data(contentsOf: $0) }
        let items = data.flatMap { try? JSONDecoder().decode([Product].self, from: $0) } ?? []
        products = items
        let ids = Set(items.map(\.id))
        let stored = UserDefaults.standard.dictionary(forKey: "basket") as? [String: Int] ?? [:]
        quantities = stored.filter { ids.contains($0.key) && (1...99).contains($0.value) }
        saved = Set(UserDefaults.standard.stringArray(forKey: "saved") ?? []).intersection(ids)
    }

    func quantity(_ item: Product) -> Int { quantities[item.id] ?? 0 }

    func change(_ item: Product, by delta: Int) {
        let value = min(99, quantity(item) + delta)
        quantities[item.id] = value > 0 ? value : nil
    }

    func toggle(_ item: Product) {
        if !saved.insert(item.id).inserted { saved.remove(item.id) }
    }
}
