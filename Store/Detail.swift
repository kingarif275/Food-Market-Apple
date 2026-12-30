import SwiftUI

struct Detail: View {
    let item: Product
    @Environment(Market.self) private var market
    let dismiss: () -> Void
    @State private var amount = 1

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 14) {
                    item.photo.resizable().scaledToFit().clipShape(.rect(cornerRadius: 24))
                    Text(item.name).font(.title.bold())
                    Text("\(ringgit(item.price)) · \(item.portion)").font(.headline)
                    Text(item.description)
                    Label(item.time, systemImage: "clock")
                    Text(item.methods.joined(separator: " · "))
                    Text("Allergens: \(item.allergens)").font(.callout.bold())
                    Divider()
                    Text(item.seller.name).font(.title3.bold())
                    Text("\(item.seller.area), \(item.seller.region)").foregroundStyle(.secondary)
                    Text(item.seller.description)
                }.padding().frame(maxWidth: 680)
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) { Button("Done") { dismiss() } }
                ToolbarItem(placement: .primaryAction) {
                    let saved = market.saved.contains(item.id)
                    Button(saved ? "Unsave" : "Save", systemImage: saved ? "heart.fill" : "heart") {
                        market.toggle(item)
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                VStack {
                    let remaining = 99 - market.quantity(item)
                    if remaining > 0 {
                        Stepper("Quantity \(amount)", value: $amount, in: 1...remaining)
                        Button {
                            market.change(item, by: amount)
                            dismiss()
                        } label: {
                            Text("Add to basket · \(ringgit(item.price * amount))")
                                .bold().foregroundStyle(.white).frame(maxWidth: .infinity)
                                .padding(.vertical, 14).background(Color.marketBlue, in: Capsule())
                                .marketGlass(prominent: true)
                        }.buttonStyle(.plain)
                    } else {
                        Text("Maximum quantity in basket")
                    }
                }.padding().background(.bar)
                .onChange(of: market.quantity(item)) {
                    amount = min(amount, max(1, 99 - market.quantity(item)))
                }
            }
        }
    }
}

struct Basket: View {
    @Environment(Market.self) private var market

    var body: some View {
        NavigationStack {
            List {
                ForEach(Set(market.basket.map { $0.seller.name }).sorted(), id: \.self) { shop in
                    Section(shop) {
                        ForEach(market.basket.filter { $0.seller.name == shop }) { item in
                            AdaptiveRow {
                                item.photo.resizable().scaledToFit().frame(width: 76)
                                    .clipShape(.rect(cornerRadius: 10))
                                VStack(alignment: .leading) {
                                    Text(item.name).font(.headline)
                                    Text(ringgit(item.price * market.quantity(item)))
                                    Stepper("Qty \(market.quantity(item))", value: Binding(
                                        get: { market.quantity(item) },
                                        set: { market.change(item, by: $0 - market.quantity(item)) }
                                    ), in: 0...99)
                                }
                            }.swipeActions {
                                Button("Remove", role: .destructive) {
                                    market.change(item, by: -market.quantity(item))
                                }
                            }
                        }
                    }
                }
                if market.count > 0 {
                    Section {
                        LabeledContent("Subtotal", value: ringgit(market.total)).font(.headline)
                    } footer: {
                        Text("Before delivery fees. This catalogue preview does not accept orders or payments.")
                    }
                }
            }
            .contentMargins(.horizontal, 16, for: .scrollContent)
            .navigationTitle("Your basket")
            .overlay {
                if market.count == 0 {
                    ContentUnavailableView("Your basket is empty", systemImage: "basket",
                                           description: Text("Add food from Discover to get started."))
                }
            }
        }
    }
}
