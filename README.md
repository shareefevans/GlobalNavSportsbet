# GlobalNavSportsbet

A SwiftUI prototype demonstrating a **contextual bottom navigation bar** that dynamically adapts its icons and labels based on the current page. Built as a sports betting app concept (Sportsbet), the project showcases how a single floating tab bar component can serve different purposes across three distinct pages.

## Concept

The core idea is a `FloatingTabBar` component with three context modes — `.home`, `.sport`, and `.gameDetail` — each changing the centre tabs' icons and labels to surface relevant actions for the user's current view.

| Tab Position | Home | Sport (e.g. NBA) | Game Detail |
|---|---|---|---|
| Centre-left | Home | Promo | Chat |
| Centre | Favorites | Live | Lineup |
| Centre-right | Socials | Markets | Markets |

The outer two tabs (**Ai Search** and **My Bets**) remain consistent across all contexts.

## Pages

### 1. Home (`ContentView`)
The main landing page with carousels for trending, live, and upcoming events across multiple sports. Uses the `.home` tab bar context. The Favorites tab expands into a full modal showing saved teams by sport.

### 2. Sport (`BasketballView`)
A sport-specific page (NBA) with video highlights and game carousels. Switches the tab bar to `.sport` context — replacing Home/Favorites/Socials with Promo/Live/Markets.

### 3. Game Detail (`GameDetailView`)
An individual match view (e.g. Nuggets vs Lakers) with betting tabs (Match, Player, SGMs, Novelties). Switches the tab bar to `.gameDetail` context — replacing icons and labels with Chat/Lineup/Markets.

## Project Structure

```
Sportsbet/
├── App.swift                  # Entry point
├── ContentView.swift          # Home page
├── Components/
│   ├── FloatingTabBar.swift   # Contextual bottom nav bar
│   ├── HeaderView.swift       # Top header
│   ├── CardView.swift         # Event card
│   ├── CarouselView.swift     # Horizontal scroll carousel
│   ├── FeaturedCardView.swift # Promotional banner
│   ├── VideoCardView.swift    # Video preview card
│   └── FavoritesModal.swift   # Expandable favorites sheet
├── Views/
│   ├── BasketballView.swift   # NBA sport page
│   └── GameDetailView.swift   # Individual game page
└── ColorExtensions/
    └── Color+Extension.swift  # Custom colours
```

## Tech Stack

- **SwiftUI** — declarative UI
- **Xcode** — build system
- **iOS** — target platform (dark mode default)

## How It Works

Navigation between pages is handled with `@State` / `@Binding` flags rather than `NavigationStack`. Each page passes a `.context` value to `FloatingTabBar`, which uses a `TabBarContext` enum to determine the correct icons and labels for the three centre tabs. Transitions use spring animations for a smooth feel, and the tab bar itself uses a glass-morphism style.
