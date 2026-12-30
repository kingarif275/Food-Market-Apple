import SwiftUI
import UIKit

extension Color {
    static let marketBlue = Color(red: 5/255, green: 85/255, blue: 115/255)
}

extension View {
    @ViewBuilder func marketGlass(prominent: Bool = false) -> some View {
        #if compiler(>=6.2)
        if #available(iOS 26, *) {
            if prominent {
                self.glassEffect(.regular.tint(.marketBlue).interactive(), in: .capsule)
            } else {
                self.glassEffect(.regular.interactive(), in: .capsule)
            }
        } else {
            frosted(prominent)
        }
        #else
        frosted(prominent)
        #endif
    }

    private func frosted(_ prominent: Bool) -> some View {
        background(.regularMaterial, in: Capsule())
            .background(prominent ? Color.marketBlue : Color.clear, in: Capsule())
            .overlay(Capsule().stroke(.white.opacity(0.45), lineWidth: 1))
    }
}

private let mascotData = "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"

struct Brand: View {
    var body: some View {
        HStack(spacing: 6) {
            if let data = Data(base64Encoded: mascotData), let logo = UIImage(data: data) {
                Image(uiImage: logo).resizable().frame(width: 36, height: 36)
            }
            Text("food market").font(.system(size: 25, weight: .heavy, design: .rounded))
                .tracking(-1.1).foregroundStyle(Color.marketBlue).fixedSize()
        }.accessibilityElement(children: .combine)
    }
}

@main
struct FoodMarket: App {
    @State private var market = Market()
    var body: some Scene {
        WindowGroup {
            TabView {
                Tab("Discover", systemImage: "safari") { Catalog() }
                Tab("Saved", systemImage: "heart") { Catalog(savedOnly: true) }
                Tab("Basket", systemImage: "bag") { Basket() }.badge(market.count)
                Tab("Account", systemImage: "person") { GuestAccount() }
            }
            .environment(market)
            .tint(.marketBlue)
            .preferredColorScheme(.light)
            .sensoryFeedback(.success, trigger: market.count) { old, new in new > old }
        }
    }
}

private struct GuestAccount: View {
    @State private var showSaved = false
    @State private var showBasket = false
    @Environment(Market.self) private var market

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Brand()
                    Label("Guest", systemImage: "person.crop.circle")
                }
                Section {
                    Button { showSaved = true } label: {
                        LabeledContent("Saved", value: String(market.saved.count))
                    }
                    Button { showBasket = true } label: {
                        LabeledContent("Basket", value: ringgit(market.total))
                    }
                } header: {
                    Text("On this iPad or iPhone")
                } footer: {
                    Text("Saved dishes and your basket stay on this device. Sign-in and checkout are unavailable in this preview.")
                }
            }.navigationTitle("Account")
            .sheet(isPresented: $showSaved) { Catalog(savedOnly: true).presentationDragIndicator(.visible) }
            .sheet(isPresented: $showBasket) { Basket().presentationDragIndicator(.visible) }
        }
    }
}

struct Catalog: View {
    @Environment(Market.self) private var market
    @ScaledMetric(relativeTo: .body) private var cardWidth: CGFloat = 156
    var savedOnly = false
    @State private var region = "All regions"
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
            (region == "All regions" || $0.seller.region == region) && $0.matches(query) && (category == "All" || $0.category == category)
                && (method == "Any" || $0.methods.contains(method))
        }
    }

    var body: some View {
        Group {
            GeometryReader { geometry in
                let width = min(geometry.size.width, 1180)
                let browsing = !savedOnly && channel == "Discover" && region == "All regions" && query.isEmpty && category == "All" && method == "Any"
                let split = browsing && width >= 700 && cardWidth < 200
                let columns = max(1, min(3, Int(((split ? (width - 60) / 2 : width - 32) + 10) / (cardWidth * 0.70))))
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        AdaptiveRow {
                            Brand()
                            Spacer()
                            Menu {
                                Button("All regions") { region = "All regions" }
                                ForEach(Set(market.products.map(\.seller.region)).sorted(), id: \.self) { value in
                                    Button(value) { region = value }
                                }
                            } label: {
                                HStack(spacing: 5) {
                                    Image(systemName: "mappin.and.ellipse")
                                    Text(region)
                                    Image(systemName: "chevron.down").font(.caption2)
                                }.font(.subheadline.bold()).padding(.horizontal, 12)
                                    .frame(minHeight: 44).marketGlass()
                            }
                        }
                        HStack(spacing: 10) {
                            Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                            TextField("Search food or shops", text: $query)
                            if !query.isEmpty {
                                Button("Clear", systemImage: "xmark.circle.fill") { query = "" }.labelStyle(.iconOnly)
                            }
                            Divider().frame(height: 20)
                            filters
                        }.padding(.horizontal, 16).padding(.vertical, 4)
                            .background(Color.marketBlue.opacity(0.06), in: Capsule())

                        if width >= 1000 && browsing, let feature = results.first {
                            Button { selected = feature } label: {
                                Feature(item: feature, pantry: channel == "Market", wide: width > 700)
                            }.buttonStyle(.plain)
                        }

                        ScrollView(.horizontal) {
                            HStack(spacing: 8) {
                                ForEach(["Any", "Pickup", "Local delivery", "Parcel shipping"], id: \.self) { value in
                                    let labels = ["Any": "All", "Local delivery": "Delivery", "Parcel shipping": "Parcel"]
                                    chip(labels[value] ?? value, active: method == value) { method = value }
                                }
                                Divider().frame(height: 22)
                                ForEach(["All"] + Set(available.map(\.category)).sorted(), id: \.self) { value in
                                    chip(value == "All" ? "All food" : value, active: category == value) {
                                        category = value
                                    }
                                }
                            }
                        }.scrollIndicators(.hidden)
                        if results.isEmpty {
                            ContentUnavailableView(savedOnly && market.saved.isEmpty ? "Save dishes with the heart" : "No matches",
                                                   systemImage: savedOnly ? "heart" : "magnifyingglass")
                            Button("Reset filters") {
                                query = ""; category = "All"; method = "Any"; channel = "Discover"; region = "All regions"
                            }
                        } else if !browsing {
                            matchesList
                        } else {
                            let snacks = results.filter { $0.channel == "Market" }
                            let meals = results.filter { $0.channel == "Food" }
                            let layout = split ? AnyLayout(HStackLayout(alignment: .top, spacing: 28)) : AnyLayout(VStackLayout(alignment: .leading, spacing: 22))
                            layout {
                                if !snacks.isEmpty {
                                    shelf("Browse the market", subtitle: "Local kitchens, shops and snack makers", items: snacks, columns: columns)
                                }
                                if !meals.isEmpty {
                                    shelf("Local kitchens", subtitle: "Order meals and snacks from independent makers.", items: meals, columns: columns)
                                }
                            }
                        }
                    }.padding(.horizontal, 16).padding(.top, 8).padding(.bottom, 20)
                        .frame(width: width).frame(maxWidth: .infinity, alignment: .top)

                }
                .defaultScrollAnchor(.top, for: .alignment)
                .scrollBounceBehavior(.basedOnSize, axes: .vertical)
                .scrollDismissesKeyboard(.interactively)
            }
            .onChange(of: channel) { category = "All" }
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

private extension Catalog {
    var matchesList: some View {
        VStack(alignment: .leading, spacing: 16) {
            AdaptiveRow {
                Text(savedOnly ? "Saved" : (category == "All" ? "Results" : category))
                    .font(.title2.bold())
                Text(String(results.count)).font(.subheadline.bold()).foregroundStyle(.secondary)
                Spacer()
                if !query.isEmpty || category != "All" || method != "Any" || region != "All regions" || channel != "Discover" {
                    Button("Reset filters") {
                        query = ""; category = "All"; method = "Any"
                        channel = "Discover"; region = "All regions"
                    }.font(.subheadline.bold())
                }
            }
            ForEach(results) { item in
                ResultRow(item: item) { selected = item }
                Divider()
            }
        }
    }

    var filters: some View {
        Menu {
            if !savedOnly {
                Picker("Browse", selection: $channel) {
                    ForEach(["Discover", "Food", "Market"], id: \.self) { Text($0) }
                }
            }
            Picker("Fulfilment", selection: $method) {
                ForEach(["Any"] + Set(market.products.flatMap(\.methods)).sorted(), id: \.self) { Text($0) }
            }
        } label: {
            Image(systemName: method == "Any" && channel == "Discover" ? "slider.horizontal.3" : "checkmark.circle.fill")
                .frame(width: 36, height: 40).accessibilityLabel("Fulfilment: \(method)")
        }
    }

    func chip(_ title: String, active: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title).font(.subheadline.weight(.semibold))
                .padding(.horizontal, 15).frame(minHeight: 38)
                .foregroundStyle(active ? Color.white : Color.marketBlue)
                .background(active ? Color.marketBlue : Color.marketBlue.opacity(0.065), in: Capsule())
        }.buttonStyle(.plain).accessibilityAddTraits(active ? .isSelected : [])
    }

    func shelf(_ title: String, subtitle: String? = nil, items: [Product], columns: Int) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(title).font(.title2.bold()).tracking(-0.6)
                if let subtitle { Text(subtitle).font(.subheadline).foregroundStyle(.secondary) }
            }
            let shops = items.map { $0.seller.name }.reduce(into: [String]()) { names, name in
                if !names.contains(name) { names.append(name) }
            }
            ForEach(shops, id: \.self) { name in
                ShopShelf(items: items.filter { $0.seller.name == name }, columns: columns) { selected = $0 }
            }
        }.frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct ResultRow: View {
    let item: Product
    let open: () -> Void
    @Environment(Market.self) private var market
    @Environment(\.dynamicTypeSize) private var typeSize

    var body: some View {
        let stacked = typeSize.isAccessibilitySize
        let layout = stacked ? AnyLayout(VStackLayout(alignment: .leading, spacing: 12)) : AnyLayout(HStackLayout(alignment: .center, spacing: 16))
        layout {
            Button(action: open) {
                item.photo.resizable().scaledToFill()
                    .frame(width: 124, height: 124).clipShape(.rect(cornerRadius: 18))
            }.buttonStyle(.plain).accessibilityLabel(item.name)
            ViewThatFits(in: .horizontal) {
                HStack(spacing: 16) {
                    info.frame(minWidth: 220)
                    actions
                }
                VStack(alignment: .leading, spacing: 10) {
                    info
                    actions
                }
            }
        }
    }

    private var info: some View {
        Button(action: open) {
            VStack(alignment: .leading, spacing: 6) {
                Text(item.name).font(.headline)
                Text("\(item.seller.name) · \(item.seller.area)").font(.subheadline).foregroundStyle(.secondary)
                Text(ringgit(item.price)).font(.headline).foregroundStyle(Color.marketBlue)
                Text(item.time).font(.caption).foregroundStyle(.secondary)
            }.multilineTextAlignment(.leading)
                .frame(maxWidth: .infinity, alignment: .leading)
        }.buttonStyle(.plain)
    }

    private var actions: some View {
        let saved = market.saved.contains(item.id)
        return HStack(spacing: 12) {
            Button { market.toggle(item) } label: {
                Image(systemName: saved ? "heart.fill" : "heart")
                    .foregroundStyle(saved ? Color.red : Color.marketBlue)
                    .frame(width: 44, height: 44).marketGlass()
            }.accessibilityLabel(saved ? "Unsave \(item.name)" : "Save \(item.name)")
            Button { market.change(item, by: 1) } label: {
                Image(systemName: "plus").foregroundStyle(.white)
                    .frame(width: 44, height: 44)
                    .background(Color.marketBlue, in: Circle()).marketGlass(prominent: true)
            }.disabled(market.quantity(item) >= 99)
                .accessibilityLabel("Add \(item.name) to basket")
        }.buttonStyle(.plain)
    }
}

private struct ShopShelf: View {
    let items: [Product]
    let columns: Int
    let select: (Product) -> Void
    @State private var expanded = true

    var body: some View {
        if let first = items.first {
            if items.count == 1 {
                ResultRow(item: first) { select(first) }
            } else {
                VStack(alignment: .leading, spacing: 10) {
                    Button { withAnimation { expanded.toggle() } } label: {
                        HStack(spacing: 12) {
                            first.photo.resizable().scaledToFill().frame(width: 58, height: 58)
                                .clipShape(.rect(cornerRadius: 16))
                            VStack(alignment: .leading, spacing: 3) {
                                Text(first.seller.name).font(.headline)
                                Text("\(first.seller.kind) · \(first.seller.area), \(first.seller.region)")
                                    .font(.caption).foregroundStyle(.secondary)
                            }
                            Spacer(minLength: 0)
                            Image(systemName: expanded ? "chevron.up" : "chevron.down").font(.caption.bold())
                        }.multilineTextAlignment(.leading).contentShape(Rectangle())
                    }.buttonStyle(.plain)
                    if expanded {
                        LazyVGrid(columns: Array(repeating: GridItem(.flexible(minimum: 0), spacing: 10, alignment: .top), count: columns), spacing: 16) {
                            ForEach(items) { item in
                                FoodTile(item: item) { select(item) }
                            }
                        }
                    }
                }.padding(.vertical, 4)
            }
        }
    }
}

private struct Feature: View {
    let item: Product
    let pantry: Bool
    let wide: Bool
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(pantry ? "Good things from\nthe pantry." : "Good food.\nGreat finds.")
                .font(.system(size: wide ? 47 : 34, weight: .bold, design: .serif))
                .tracking(-1).fixedSize(horizontal: false, vertical: true)
            if wide {
                Text("Fresh from local kitchens, favourites from Malaysian makers.")
                    .font(.headline).frame(maxWidth: 350, alignment: .leading)
            }
            HStack {
                Text(item.name).font(.subheadline.bold())
                Image(systemName: "arrow.up.right")
            }.padding(.horizontal, 15).padding(.vertical, 11)
                .background(.black.opacity(0.22), in: Capsule()).marketGlass()
        }.multilineTextAlignment(.leading).foregroundStyle(.white)
            .padding(wide ? 34 : 20)
            .frame(maxWidth: .infinity, minHeight: wide ? 285 : 200, alignment: .leading)
            .background {
                GeometryReader { bounds in
                    item.photo.resizable().scaledToFill()
                        .frame(width: bounds.size.width, height: bounds.size.height)
                        .overlay(LinearGradient(colors: [Color(red: 0.03, green: 0.12, blue: 0.16).opacity(0.94), .black.opacity(0.05)], startPoint: .leading, endPoint: .trailing))
                }
            }.clipShape(.rect(cornerRadius: 24)).environment(\.colorScheme, .dark)
    }
}

private struct FoodTile: View {
    let item: Product
    let open: () -> Void
    @Environment(Market.self) private var market
    @Environment(\.dynamicTypeSize) private var size

    var body: some View {
        let saved = market.saved.contains(item.id)
        let count = market.quantity(item)
        VStack(alignment: .leading, spacing: 6) {
            Color.clear.aspectRatio(1, contentMode: .fit)
                .overlay {
                    Button(action: open) {
                        GeometryReader { box in
                            item.photo.resizable().scaledToFill()
                                .frame(width: box.size.width, height: box.size.height)
                                .clipped()
                        }
                    }.accessibilityLabel(item.name)
                }
                .clipShape(.rect(cornerRadius: 15))
                .overlay(alignment: .topTrailing) {
                    Button { market.change(item, by: 1) } label: {
                        Image(systemName: "plus").font(.system(size: 17, weight: .semibold))
                            .frame(width: 33, height: 33).foregroundStyle(Color.marketBlue)
                            .background(.white.opacity(0.85), in: Circle()).marketGlass()
                            .frame(width: 44, height: 44).contentShape(Rectangle())
                    }.disabled(count >= 99).accessibilityLabel("Add \(item.name) to basket")
                }
                .overlay(alignment: .bottomTrailing) {
                    Button { market.toggle(item) } label: {
                        Image(systemName: saved ? "heart.fill" : "heart")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(saved ? Color.red : Color.marketBlue)
                            .frame(width: 29, height: 29)
                            .background(.white.opacity(0.85), in: Circle()).marketGlass()
                            .frame(width: 44, height: 44).contentShape(Rectangle())
                    }.accessibilityLabel(saved ? "Unsave \(item.name)" : "Save \(item.name)")
                }
            Button(action: open) {
                VStack(alignment: .leading, spacing: 3) {
                    Text(item.name).font(.footnote.weight(.semibold)).minimumScaleFactor(0.87)
                        .lineLimit(size.isAccessibilitySize ? 4 : 2, reservesSpace: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Text(ringgit(item.price)).font(.footnote.bold()).foregroundStyle(Color.marketBlue)
                    Text(item.time).font(.caption).foregroundStyle(.secondary)
                }.multilineTextAlignment(.leading)
            }
        }.buttonStyle(.plain)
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
