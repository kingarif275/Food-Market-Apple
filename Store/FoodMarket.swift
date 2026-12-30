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
            .environment(market)
            .tint(Color(red: 0.025, green: 0.46, blue: 0.57))
            .sensoryFeedback(.success, trigger: market.count) { old, new in new > old }
        }
    }
}

struct Catalog: View {
    @Environment(Market.self) private var market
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
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    if !savedOnly {
                        Text("Local food, closer to home.").foregroundStyle(.secondary)
                        Picker("Explore", selection: $channel) {
                            ForEach(["Discover", "Food", "Market"], id: \.self) { Text($0) }
                        }.pickerStyle(.segmented)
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
                    HStack {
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
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 14)], spacing: 20) {
                        ForEach(results) { item in
                            VStack(alignment: .leading, spacing: 6) {
                                Button { selected = item } label: {
                                    VStack(alignment: .leading, spacing: 6) {
                                        item.photo.resizable().scaledToFit()
                                            .clipShape(.rect(cornerRadius: 18))
                                        Text(item.seller.name).font(.caption).foregroundStyle(.secondary)
                                        Text(item.name).font(.subheadline.bold()).lineLimit(2, reservesSpace: true)
                                        Text(item.time).font(.caption).foregroundStyle(.secondary)
                                    }.multilineTextAlignment(.leading)
                                }.buttonStyle(.plain)
                                HStack {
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
            }
            .navigationTitle(savedOnly ? "Saved" : "Food Market")
            .searchable(text: $query, prompt: "Search food or shops")
            .sheet(item: $selected) { item in Detail(item: item) }
        }
    }
}
