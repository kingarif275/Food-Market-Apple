import SwiftUI

@main
struct FoodMarket: App {
    @State private var market = Market()

    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Discover", systemImage: "safari") { Catalog() }
                Tab("Saved", systemImage: "heart") { Catalog(savedOnly: true) }
                Tab("Basket", systemImage: "basket") { Basket() }.badge(market.count)
            }
            .tabViewStyle(.sidebarAdaptable)
            .environment(market)
            .tint(Color(red: 0.025, green: 0.46, blue: 0.57))
            .sensoryFeedback(.success, trigger: market.count) { old, new in new > old }
        }
    }
}

struct Catalog: View {
    @Environment(Market.self) private var market
    @ScaledMetric(relativeTo: .body) private var cardWidth: CGFloat = 156
    @Environment(\.dynamicTypeSize) private var textSize
    var savedOnly = false
    @State private var query = ""
    @State private var channel = "Discover"
    @State private var category = "All"
    @State private var method = "Any"
    @State private var selected: Product?

    private var available: [Product] {
        market.products.filter {
            (!savedOnly || market.saved.contains($0.id)) &&
            (channel == "Discover" || $0.channel == channel)
        }
    }

    private var results: [Product] {
        available.filter {
            $0.matches(query) && (category == "All" || $0.category == category)
                && (method == "Any" || $0.methods.contains(method))
        }
    }

    var body: some View {
        NavigationStack {
            GeometryReader { bounds in
                let width = max(1, min(bounds.size.width, 1200) - 32)
                let columns = max(1, Int((width + 14) / (max(150, cardWidth) + 14)))
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        if !savedOnly {
                            Text("Local food, closer to home.").foregroundStyle(.secondary)
                            Picker("Explore", selection: $channel) {
                                ForEach(["Discover", "Food", "Market"], id: \.self) { Text($0) }
                            }.modifier(ChannelStyle(large: textSize.isAccessibilitySize || width < 310))
                            .onChange(of: channel) { category = "All"; method = "Any" }
                        }
                        ScrollView(.horizontal) {
                            HStack {
                                ForEach(["All"] + Set(available.map(\.category)).sorted(), id: \.self) { value in
                                    Button(value) { category = value }
                                        .buttonStyle(.borderedProminent)
                                        .tint(category == value ? Color.accentColor : Color.secondary.opacity(0.14))
                                        .foregroundStyle(category == value ? Color.white : Color.primary)
                                }
                            }
                        }.scrollIndicators(.hidden)
                        AdaptiveRow {
                            Text(savedOnly ? "Your favourites" : "Browse the market").font(.headline)
                            Spacer()
                            Menu {
                                Picker("Fulfilment", selection: $method) {
                                    ForEach(["Any"] + Set(available.flatMap(\.methods)).sorted(), id: \.self) { Text($0) }
                                }
                            } label: {
                                Label(method == "Any" ? "Filters" : method, systemImage: "slider.horizontal.3")
                            }
                        }
                        if results.isEmpty {
                            ContentUnavailableView(savedOnly && market.saved.isEmpty ? "Save dishes with the heart" : "No matches",
                                                   systemImage: savedOnly ? "heart" : "magnifyingglass")
                            Button("Reset filters") { query = ""; category = "All"; method = "Any"; channel = "Discover" }
                        }
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 0), spacing: 14), count: columns), spacing: 20) {
                            ForEach(results) { item in
                                VStack(alignment: .leading, spacing: 6) {
                                    Button { selected = item } label: {
                                        VStack(alignment: .leading, spacing: 6) {
                                            item.photo.resizable().scaledToFit()
                                                .clipShape(.rect(cornerRadius: 18))
                                            Text(item.seller.name).font(.caption).foregroundStyle(.secondary)
                                            Text(item.name).font(.subheadline.bold()).fixedSize(horizontal: false, vertical: true)
                                            Text(item.time).font(.caption).foregroundStyle(.secondary)
                                        }.multilineTextAlignment(.leading)
                                    }.buttonStyle(.plain)
                                    AdaptiveRow {
                                        Text(ringgit(item.price)).font(.subheadline.bold())
                                        Spacer()
                                        Button { market.change(item, by: 1) } label: {
                                            Image(systemName: "plus").frame(width: 26, height: 32)
                                        }.buttonStyle(.glass).disabled(market.quantity(item) == 99)
                                        .accessibilityLabel("Add \(item.name) to basket")
                                    }
                                }
                            }
                        }
                    }.padding(.horizontal).padding(.bottom)
                    .frame(maxWidth: 1200)
                    .frame(maxWidth: .infinity)
                }
            }
            .navigationTitle(savedOnly ? "Saved" : "Food Market")
            .searchable(text: $query, prompt: "Search food or shops")
            .inspector(isPresented: Binding(
                get: { selected != nil },
                set: { if !$0 { selected = nil } }
            )) {
                if let selected {
                    Detail(item: selected) { self.selected = nil }
                        .id(selected.id)
                        .inspectorColumnWidth(min: 320, ideal: 370, max: 460)
                        .presentationDetents([.medium, .large])
                }
            }
        }
    }
}

private struct ChannelStyle: ViewModifier {
    let large: Bool

    @ViewBuilder func body(content: Content) -> some View {
        if large {
            content.pickerStyle(.menu)
        } else {
            content.pickerStyle(.segmented)
        }
    }
}

struct AdaptiveRow<Content: View>: View {
    @ViewBuilder let content: () -> Content

    var body: some View {
        ViewThatFits(in: .horizontal) {
            HStack { content() }
            VStack(alignment: .leading) { content() }
        }
    }
}
