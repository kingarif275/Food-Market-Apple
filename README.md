# Food Market for iPhone and iPad

Open FoodMarket.xcodeproj in Xcode 26 or later. Select the FoodMarket scheme and an iOS 26 iPhone simulator, then run. For a physical device select your signing team and an available bundle ID.

Store/catalog.json and the eight WebP photos are an offline snapshot of the Food Market web demo at https://food-market-2026.web.app/. Prices are integer sen. Saved products and the basket use device-local UserDefaults. No live orders, accounts or payments are connected.

## Simulator smoke test

1. Search for Dapur Nenek. Open Nasi Lemak Ayam Berempah, save it and add two servings.
2. Clear search, choose Market and add one potato snack priced at RM 7.50.
3. Verify two shop sections, a basket count of three and RM 37.30 subtotal.
4. Relaunch and verify Saved and Basket. Reduce each quantity to zero and check the empty state.

## Adaptive layout checks

Resize the same session across portrait, landscape and iPad multitasking widths. Check a folded and expanded window where available. Confirm the search, selected filters, basket and current detail survive resizing. Repeat at accessibility text sizes. The grid derives its column count from the current window and scaled text metrics.
