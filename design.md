# 🏫 UniNav — Campus Navigation & Smart Guide App

> **Production-Ready Design Document**
> *Platform: Android + iOS | Framework: Flutter | Architecture: Clean Architecture*

---

## 📑 Table of Contents

1. [Mission & Scope](#-mission--scope)
2. [Development Phases & Roadmap](#-development-phases--roadmap)
3. [Project Folder Structure](#-project-folder-structure)
4. [Key Screen Definitions](#-key-screen-definitions)
5. [UI Screens Description](#-ui-screens-description-for-presentation)
6. [Database & Data Models](#-database--data-models)
7. [Technical Architecture](#-technical-architecture)
8. [Design System & UI/UX](#-design-system--uiux)
9. [Offline & Low-Connectivity Strategy](#-offline--low-connectivity-strategy)
10. [Future Scope](#-future-scope)
11. [Conclusion](#-conclusion)

---

## 🎯 Mission & Scope

**App Name:** UniNav — Campus Navigation & Smart Guide
**Target Users:** University students, faculty, staff, and campus visitors
**Problem Statement:** Navigating large university campuses is confusing and time-consuming, especially for new students and visitors. Finding classrooms, departments, labs, offices, and campus facilities wastes valuable time.

**Solution:** A cross-platform mobile app providing interactive campus maps, real-time step-by-step navigation, searchable location directory, voice-guided directions, and offline map support — all wrapped in a clean, accessible UI.

### Core Objectives

| # | Objective | Priority |
|---|-----------|----------|
| 1 | Authenticate users (Email, Google, Guest) | P0 |
| 2 | Display interactive campus map with building markers | P0 |
| 3 | Search & discover campus locations | P0 |
| 4 | Provide step-by-step walking navigation | P0 |
| 5 | Support offline cached maps | P1 |
| 6 | Voice-guided navigation for accessibility | P1 |
| 7 | AR-based navigation overlay | P2 |
| 8 | Indoor positioning (BLE/WiFi) | P2 |

---

## 🚀 Development Phases & Roadmap

### Phase 1 — Project Initialization (Week 1–2)

**GitHub Milestone:** `v0.1.0-init`

| Task | Details |
|------|---------|
| Flutter project scaffolding | Create project with clean architecture folder structure |
| Dependency setup | Add `google_maps_flutter`, `firebase_core`, `firebase_auth`, `cloud_firestore`, `hive`, `provider`/`riverpod`, `geolocator`, `flutter_tts` |
| Firebase configuration | Setup Firebase project, add `google-services.json` / `GoogleService-Info.plist` |
| Theme & design tokens | Define color palette, typography, spacing for light + dark modes |
| Splash screen | Animated app logo with route transition |
| Auth flow | Email/password login, Google Sign-In, Guest mode |

**Commits:**
```
feat: scaffold flutter project with clean architecture
feat: configure firebase (auth + firestore)
feat: implement splash screen with animations
feat: add email, google and guest authentication
feat: define app theme (light + dark mode)
```

---

### Phase 2 — Maps Integration (Week 3–4)

**GitHub Milestone:** `v0.2.0-maps`

| Task | Details |
|------|---------|
| Google Maps widget | Embed interactive map on Home screen |
| Campus boundaries | Set map bounds, default camera position, zoom limits |
| Building markers | Custom markers for departments, labs, offices, facilities |
| Marker info windows | Tap to view building name, floor count, departments |
| Location permission | Request & handle GPS permissions gracefully |
| Current location | Show user's real-time position on map |

**Commits:**
```
feat: integrate google maps with campus boundaries
feat: add custom markers for campus buildings
feat: implement location permission flow
feat: show user's current location on map
```

---

### Phase 3 — Search & Navigation Logic (Week 5–7)

**GitHub Milestone:** `v0.3.0-navigation`

| Task | Details |
|------|---------|
| Search engine | Query Firestore for buildings, rooms, facilities with auto-suggestions |
| Categorized results | Group results by type: Building, Department, Lab, Office, Facility |
| Directions API | Fetch walking routes between user location and destination |
| Polyline rendering | Draw route on map with animated polyline |
| Turn-by-turn data | Parse direction steps, distance, duration |
| Navigation screen | Full-screen navigation mode with step list |
| Voice guidance | Text-to-speech for each navigation step |

**Commits:**
```
feat: implement search with auto-suggestions
feat: add categorized search results
feat: integrate directions API for walking routes
feat: render polyline route on map
feat: build navigation screen with turn-by-turn steps
feat: add voice-guided navigation (TTS)
```

---

### Phase 4 — Offline & UI Enhancements (Week 8–9)

**GitHub Milestone:** `v0.4.0-polish`

| Task | Details |
|------|---------|
| Offline map caching | Cache map tiles & location data using Hive |
| Offline search | Local Hive-based search when no connectivity |
| Connectivity detection | Show offline banner, switch data sources |
| UI polish | Animations, transitions, micro-interactions |
| Settings screen | Theme toggle, clear cache, voice settings, about |
| Accessibility | Large text mode, high contrast, screen reader labels |
| Error handling | Graceful error states, retry mechanisms |

**Commits:**
```
feat: implement offline map caching with hive
feat: add connectivity detection and offline mode
feat: polish UI with animations and transitions
feat: build settings screen
feat: add accessibility features
feat: implement comprehensive error handling
```

---

### Phase 5 — Testing & Deployment (Week 10)

**GitHub Milestone:** `v1.0.0-release`

| Task | Details |
|------|---------|
| Unit tests | Test use cases, repositories, data sources |
| Widget tests | Test key UI components |
| Integration tests | End-to-end navigation flow test |
| Performance | Optimize map rendering, reduce startup time |
| Build | Generate release APK/AAB and iOS IPA |
| Documentation | README, setup guide, API key instructions |

---

## 📁 Project Folder Structure

```
uninav/
├── android/                          # Android native config
├── ios/                              # iOS native config
├── assets/
│   ├── images/                       # App icons, markers, illustrations
│   ├── fonts/                        # Custom fonts (Inter, Roboto)
│   ├── maps/                         # Offline map tile cache seeds
│   └── animations/                   # Lottie animation files
├── lib/
│   ├── main.dart                     # App entry point
│   ├── app.dart                      # MaterialApp config, theme, routes
│   │
│   ├── core/                         # Shared utilities & constants
│   │   ├── constants/
│   │   │   ├── app_colors.dart       # Color palette (light + dark)
│   │   │   ├── app_strings.dart      # Static text strings
│   │   │   ├── app_dimensions.dart   # Spacing, sizing tokens
│   │   │   └── map_constants.dart    # Campus bounds, default zoom, API keys
│   │   ├── theme/
│   │   │   ├── app_theme.dart        # ThemeData for light & dark
│   │   │   └── text_styles.dart      # Typography definitions
│   │   ├── errors/
│   │   │   ├── failures.dart         # Failure classes (ServerFailure, CacheFailure)
│   │   │   └── exceptions.dart       # Custom exception classes
│   │   ├── network/
│   │   │   └── network_info.dart     # Connectivity checker
│   │   ├── usecases/
│   │   │   └── usecase.dart          # Base UseCase<Type, Params> abstract class
│   │   └── utils/
│   │       ├── input_validator.dart   # Email, search input validation
│   │       └── location_utils.dart    # Distance calc, bearing, coordinate helpers
│   │
│   ├── config/
│   │   ├── routes/
│   │   │   └── app_router.dart       # Named route definitions & generation
│   │   └── injection/
│   │       └── injection_container.dart  # Dependency injection setup (GetIt)
│   │
│   ├── features/                     # Feature-based modules (Clean Architecture)
│   │   │
│   │   ├── auth/                     # ── Authentication Feature ──
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── user_entity.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── auth_repository.dart        # Abstract repo
│   │   │   │   └── usecases/
│   │   │   │       ├── sign_in_email.dart
│   │   │   │       ├── sign_in_google.dart
│   │   │   │       ├── sign_in_guest.dart
│   │   │   │       ├── sign_out.dart
│   │   │   │       └── get_current_user.dart
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   └── user_model.dart             # Firestore serialization
│   │   │   │   ├── datasources/
│   │   │   │   │   └── auth_remote_datasource.dart # Firebase Auth calls
│   │   │   │   └── repositories/
│   │   │   │       └── auth_repository_impl.dart
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── auth_provider.dart           # State management
│   │   │       ├── screens/
│   │   │       │   ├── login_screen.dart
│   │   │       │   └── signup_screen.dart
│   │   │       └── widgets/
│   │   │           ├── social_login_button.dart
│   │   │           └── auth_form_field.dart
│   │   │
│   │   ├── map/                      # ── Interactive Campus Map Feature ──
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── campus_location.dart
│   │   │   │   │   └── map_marker.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── map_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── get_campus_locations.dart
│   │   │   │       ├── get_building_details.dart
│   │   │   │       └── get_user_location.dart
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   ├── campus_location_model.dart
│   │   │   │   │   └── map_marker_model.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── map_remote_datasource.dart   # Firestore
│   │   │   │   │   └── map_local_datasource.dart    # Hive cache
│   │   │   │   └── repositories/
│   │   │   │       └── map_repository_impl.dart
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── map_provider.dart
│   │   │       ├── screens/
│   │   │       │   └── map_screen.dart              # Home / Map Dashboard
│   │   │       └── widgets/
│   │   │           ├── campus_map_widget.dart        # GoogleMap wrapper
│   │   │           ├── marker_info_sheet.dart        # Bottom sheet on tap
│   │   │           └── location_permission_dialog.dart
│   │   │
│   │   ├── search/                   # ── Search & Discovery Feature ──
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   └── search_result.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── search_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── search_locations.dart
│   │   │   │       └── get_suggestions.dart
│   │   │   ├── data/
│   │   │   │   ├── datasources/
│   │   │   │   │   ├── search_remote_datasource.dart
│   │   │   │   │   └── search_local_datasource.dart
│   │   │   │   └── repositories/
│   │   │   │       └── search_repository_impl.dart
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── search_provider.dart
│   │   │       ├── screens/
│   │   │       │   └── search_screen.dart
│   │   │       └── widgets/
│   │   │           ├── search_bar_widget.dart
│   │   │           ├── suggestion_list.dart
│   │   │           └── category_filter_chips.dart
│   │   │
│   │   ├── navigation/               # ── Step-by-Step Navigation Feature ──
│   │   │   ├── domain/
│   │   │   │   ├── entities/
│   │   │   │   │   ├── route_entity.dart
│   │   │   │   │   └── navigation_step.dart
│   │   │   │   ├── repositories/
│   │   │   │   │   └── navigation_repository.dart
│   │   │   │   └── usecases/
│   │   │   │       ├── get_directions.dart
│   │   │   │       └── start_navigation.dart
│   │   │   ├── data/
│   │   │   │   ├── models/
│   │   │   │   │   ├── route_model.dart
│   │   │   │   │   └── navigation_step_model.dart
│   │   │   │   ├── datasources/
│   │   │   │   │   └── directions_api_datasource.dart  # Google Directions API
│   │   │   │   └── repositories/
│   │   │   │       └── navigation_repository_impl.dart
│   │   │   └── presentation/
│   │   │       ├── providers/
│   │   │       │   └── navigation_provider.dart
│   │   │       ├── screens/
│   │   │       │   └── navigation_screen.dart
│   │   │       └── widgets/
│   │   │           ├── route_polyline_painter.dart
│   │   │           ├── step_instruction_card.dart
│   │   │           └── navigation_bottom_bar.dart
│   │   │
│   │   └── settings/                 # ── Settings Feature ──
│   │       ├── presentation/
│   │       │   ├── screens/
│   │       │   │   └── settings_screen.dart
│   │       │   └── widgets/
│   │       │       ├── theme_toggle_tile.dart
│   │       │       ├── voice_settings_tile.dart
│   │       │       └── cache_management_tile.dart
│   │       └── providers/
│   │           └── settings_provider.dart
│   │
│   └── services/                     # Cross-cutting services
│       ├── voice_service.dart        # TTS wrapper for voice navigation
│       ├── location_service.dart     # GPS stream, permission handling
│       ├── connectivity_service.dart # Network state monitoring
│       └── cache_service.dart        # Hive box management
│
├── test/
│   ├── unit/
│   │   ├── auth/
│   │   ├── map/
│   │   ├── search/
│   │   └── navigation/
│   ├── widget/
│   │   ├── login_screen_test.dart
│   │   ├── map_screen_test.dart
│   │   └── search_screen_test.dart
│   └── integration/
│       └── navigation_flow_test.dart
│
├── pubspec.yaml
├── analysis_options.yaml
└── README.md
```

---

## 📱 Key Screen Definitions

### 1. Splash Screen

| Property | Value |
|----------|-------|
| Route | `/` |
| Duration | 2.5 seconds |
| Elements | Animated UniNav logo, university tagline, loading indicator |
| Logic | Check auth state → navigate to Login or Home |
| Transition | Fade + scale animation |

---

### 2. Login / Guest Screen

| Property | Value |
|----------|-------|
| Route | `/login` |
| Auth Options | Email/Password, Google Sign-In, Guest Mode |
| Validation | Email format, password min 6 chars |
| Guest Mode | Skip auth, limited features (no saved favorites) |
| UI Elements | Logo header, form fields, social buttons, guest link |

---

### 3. Home — Map Dashboard

| Property | Value |
|----------|-------|
| Route | `/home` |
| Primary Widget | Google Maps (full-screen with overlay controls) |
| Overlays | Search bar (top), category chips, current location FAB |
| Markers | Color-coded by category (academic, admin, facility, recreation) |
| Bottom Sheet | Tap marker → building info, departments, "Navigate" button |
| Gestures | Pinch zoom, pan, double-tap zoom, rotation |

---

### 4. Search Screen

| Property | Value |
|----------|-------|
| Route | `/search` |
| Input | Auto-focus search field with debounced query (300ms) |
| Results | Grouped by category with icons |
| Categories | Buildings, Departments, Labs, Offices, Cafeterias, Libraries, Sports |
| Empty State | Illustration + "No results found" message |
| Action | Tap result → navigate to Map with marker highlighted |

---

### 5. Navigation Screen

| Property | Value |
|----------|-------|
| Route | `/navigate` |
| Map View | Route polyline with start/end markers |
| Info Bar | Total distance, estimated walking time |
| Step List | Swipeable cards with turn-by-turn instructions |
| Voice Toggle | Enable/disable audio directions |
| Controls | Re-center, end navigation, report issue |
| Live Updates | User position tracked along route |

---

### 6. Settings Screen

| Property | Value |
|----------|-------|
| Route | `/settings` |
| Sections | Appearance, Navigation, Data, About |
| Options | Theme toggle (light/dark/system), voice on/off, speech rate, clear cache, app version, licenses |

---

## 🖼️ UI Screens Description (for Presentation)

### Splash Screen
A visually striking entry point featuring the UniNav logo with a smooth scale-up animation. A pulsating location pin icon reinforces the navigation theme. The screen automatically transitions to the appropriate destination based on authentication state. Uses the app's primary gradient as background.

### Login Screen
A clean, card-based layout with the university crest at the top. Two prominent social login buttons (Google, Email) are centered, with a subtle "Continue as Guest" text button below. Form fields use outlined borders with floating labels. Error messages appear inline with a red accent. The screen supports both light and dark themes seamlessly.

### Home — Map Dashboard
The hero screen of the app. A full-bleed Google Map occupies the entire viewport with semi-transparent UI overlays. The top search bar features a frosted-glass effect. Category filter chips sit below the search bar for quick filtering (Academic, Admin, Food, Sports). Custom-designed map markers use distinct colors per category. Tapping a marker slides up a bottom sheet with building details, photo, floor list, and a prominent "Navigate Here" CTA button. A floating action button anchors the user's current location.

### Search Screen
Opens with keyboard active and cursor in the search field. As the user types, results appear instantly with a smooth list animation. Each result row shows an icon (based on category), location name, building name, and floor. Category tabs at the top allow quick filtering. Recent searches are shown when the field is empty. The screen uses a white/dark card-based layout for readability.

### Navigation Screen
Enters a focused navigation mode. The map zooms to fit the entire route with an animated blue polyline. A bottom card shows the current step instruction in large text with a directional icon (↑ → ← ↰). Swiping the card reveals the next step. Total distance and ETA are displayed in a compact header. A speaker icon toggles voice guidance. The user's location dot moves smoothly along the route in real time. An "End Navigation" button with a confirmation dialog ensures accidental exits are prevented.

### Settings Screen
A clean list-based layout organized into logical sections with subtle dividers. Theme toggle uses a segmented control (Light / Dark / System). Voice settings include an on/off toggle and a speech rate slider. The data section shows cache size with a "Clear Cache" button. The about section links to the university website, app version, and open-source licenses.

---

## 🗃️ Database & Data Models

### Technology Stack

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Remote DB | Cloud Firestore | Locations, buildings, user profiles |
| Auth | Firebase Auth | Email, Google, Anonymous sign-in |
| Storage | Firebase Storage | Building images, map overlays |
| Local Cache | Hive | Offline locations, cached map data, preferences |
| Local DB (alt) | SQLite (drift) | Complex offline queries (optional) |

---

### Data Models

#### 1. User

```dart
// Firestore Collection: users/{uid}
class UserEntity {
  final String uid;
  final String displayName;
  final String email;
  final String? photoUrl;
  final String role;            // 'student' | 'faculty' | 'visitor'
  final DateTime createdAt;
  final DateTime lastLoginAt;
  final Map<String, dynamic> preferences;  // theme, voice, etc.
}
```

#### 2. CampusLocation (Buildings, Rooms, Facilities)

```dart
// Firestore Collection: locations/{locationId}
class CampusLocation {
  final String id;
  final String name;
  final String description;
  final String category;        // 'academic' | 'admin' | 'facility'
                                // | 'recreation' | 'food' | 'library'
  final String type;            // 'building' | 'room' | 'lab' | 'office'
                                // | 'cafeteria' | 'library' | 'sports'
  final double latitude;
  final double longitude;
  final int? floor;             // null for outdoor locations
  final String? parentBuildingId; // for rooms within buildings
  final String? imageUrl;
  final List<String> tags;     // searchable keywords
  final Map<String, String> operatingHours; // {'mon': '9:00-17:00', ...}
  final bool isAccessible;     // wheelchair accessible
  final DateTime updatedAt;
}
```

#### 3. Route

```dart
// Computed at runtime via Directions API, optionally cached
class RouteEntity {
  final String id;
  final LatLng origin;
  final LatLng destination;
  final String destinationName;
  final double totalDistanceMeters;
  final int estimatedDurationSeconds;
  final String encodedPolyline;
  final List<NavigationStep> steps;
  final DateTime cachedAt;
}
```

#### 4. NavigationStep

```dart
class NavigationStep {
  final int stepIndex;
  final String instruction;     // "Turn right onto Main Path"
  final String maneuver;        // 'turn-right' | 'turn-left' | 'straight'
  final double distanceMeters;
  final int durationSeconds;
  final LatLng startLocation;
  final LatLng endLocation;
}
```

#### 5. CachedMapTile (Offline)

```dart
// Hive Box: 'cached_maps'
class CachedMapTile {
  final String tileKey;         // z/x/y tile coordinates
  final Uint8List tileData;     // PNG tile image bytes
  final DateTime cachedAt;
  final DateTime expiresAt;
}
```

---

### Firestore Schema Diagram

```
firestore-root/
├── users/
│   └── {uid}/
│       ├── displayName: string
│       ├── email: string
│       ├── role: string
│       ├── preferences: map
│       └── ...
│
├── locations/
│   └── {locationId}/
│       ├── name: string
│       ├── category: string
│       ├── type: string
│       ├── latitude: number
│       ├── longitude: number
│       ├── floor: number?
│       ├── parentBuildingId: string?
│       ├── tags: array<string>
│       ├── operatingHours: map
│       └── ...
│
└── campus_config/
    └── settings/
        ├── campusCenter: geopoint
        ├── defaultZoom: number
        ├── mapBoundsNE: geopoint
        ├── mapBoundsSW: geopoint
        └── lastDataUpdate: timestamp
```

---

## 🏗️ Technical Architecture

### Architecture Pattern: Clean Architecture

```
┌──────────────────────────────────────────────────┐
│                 PRESENTATION                      │
│  ┌──────────┐  ┌──────────┐  ┌──────────────┐   │
│  │ Screens  │  │ Widgets  │  │  Providers   │   │
│  └────┬─────┘  └────┬─────┘  └──────┬───────┘   │
│       │              │               │            │
├───────┼──────────────┼───────────────┼────────────┤
│       │         DOMAIN               │            │
│  ┌────▼─────────────────────────┐    │            │
│  │        Use Cases             │    │            │
│  └────┬─────────────────────────┘    │            │
│  ┌────▼─────────────────────────┐    │            │
│  │   Repository (Abstract)      │    │            │
│  └────┬─────────────────────────┘    │            │
│       │                              │            │
├───────┼──────────────────────────────┼────────────┤
│       │          DATA                │            │
│  ┌────▼─────────────────────────┐    │            │
│  │  Repository (Implementation) │◄───┘            │
│  └────┬──────────┬──────────────┘                 │
│  ┌────▼─────┐ ┌──▼──────────┐                    │
│  │ Remote   │ │   Local     │                    │
│  │ DataSrc  │ │  DataSrc    │                    │
│  │(Firebase)│ │ (Hive/SQL)  │                    │
│  └──────────┘ └─────────────┘                    │
└──────────────────────────────────────────────────┘
```

### State Management: Provider / Riverpod

```dart
// Example: MapProvider
class MapProvider extends ChangeNotifier {
  final GetCampusLocations getCampusLocations;
  final GetUserLocation getUserLocation;

  List<CampusLocation> _locations = [];
  LatLng? _userPosition;
  MapState _state = MapState.initial;

  // Load locations (online → Firestore, offline → Hive)
  Future<void> loadLocations() async { ... }

  // Track user location stream
  void startLocationTracking() { ... }
}
```

### Dependency Injection

```dart
// Using GetIt for service locator pattern
final sl = GetIt.instance;

Future<void> init() async {
  // Providers
  sl.registerFactory(() => AuthProvider(signIn: sl(), signOut: sl()));
  sl.registerFactory(() => MapProvider(getLocations: sl()));

  // Use Cases
  sl.registerLazySingleton(() => SignInEmail(sl()));
  sl.registerLazySingleton(() => GetCampusLocations(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remoteDatasource: sl()),
  );

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(firebaseAuth: sl()),
  );

  // External
  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);
}
```

---

## 🎨 Design System & UI/UX

### Color Palette

| Token | Light Mode | Dark Mode | Usage |
|-------|-----------|-----------|-------|
| `primary` | `#1565C0` (Blue 800) | `#90CAF9` (Blue 200) | Buttons, active states, links |
| `primaryVariant` | `#0D47A1` | `#42A5F5` | App bar, status bar |
| `secondary` | `#00897B` (Teal 600) | `#80CBC4` (Teal 200) | FABs, accents, navigation line |
| `background` | `#FAFAFA` | `#121212` | Scaffold background |
| `surface` | `#FFFFFF` | `#1E1E1E` | Cards, sheets, dialogs |
| `error` | `#D32F2F` | `#EF9A9A` | Error states, validation |
| `onPrimary` | `#FFFFFF` | `#000000` | Text on primary color |
| `onBackground` | `#212121` | `#E0E0E0` | Body text |
| `onSurface` | `#424242` | `#BDBDBD` | Secondary text |

### Marker Colors (Map)

| Category | Color | Hex |
|----------|-------|-----|
| Academic | Blue | `#1565C0` |
| Administrative | Purple | `#7B1FA2` |
| Food & Dining | Orange | `#EF6C00` |
| Library | Amber | `#FF8F00` |
| Sports & Recreation | Green | `#2E7D32` |
| Facilities (ATM, Parking) | Grey | `#546E7A` |

### Typography

| Style | Font | Size | Weight | Usage |
|-------|------|------|--------|-------|
| Headline 1 | Inter | 28sp | Bold | Screen titles |
| Headline 2 | Inter | 22sp | SemiBold | Section headers |
| Body 1 | Inter | 16sp | Regular | Content text |
| Body 2 | Inter | 14sp | Regular | Secondary text |
| Caption | Inter | 12sp | Regular | Labels, timestamps |
| Button | Inter | 14sp | SemiBold | Button text (uppercase) |

### Spacing Scale

| Token | Value | Usage |
|-------|-------|-------|
| `xs` | 4dp | Tight padding |
| `sm` | 8dp | Icon gaps, chip padding |
| `md` | 16dp | Card padding, list item spacing |
| `lg` | 24dp | Section spacing |
| `xl` | 32dp | Screen edge padding |
| `xxl` | 48dp | Major section dividers |

### Elevation

| Element | Elevation |
|---------|-----------|
| Cards | 2dp |
| Bottom sheet | 8dp |
| Navigation bar | 4dp |
| FAB | 6dp |
| Dialog | 24dp |

### Accessibility Guidelines

- **Minimum touch target:** 48x48dp
- **Color contrast:** WCAG AA minimum (4.5:1 text, 3:1 large text)
- **Semantic labels:** All icons and interactive elements have `Semantics` widgets
- **Text scaling:** Supports system font size up to 200%
- **Screen reader:** Full TalkBack/VoiceOver compatibility
- **Voice navigation:** All navigation steps readable via TTS

---

## 📡 Offline & Low-Connectivity Strategy

### Architecture

```
┌─────────────┐      ┌──────────────────┐      ┌────────────┐
│   UI Layer  │ ───► │  Repository Impl │ ───► │  Network   │
│             │      │  (decides source) │      │  Checker   │
└─────────────┘      └──────┬───────────┘      └──────┬─────┘
                            │                          │
                    ┌───────┼──────────┐              │
                    ▼                  ▼              │
             ┌──────────┐      ┌──────────┐          │
             │ Remote   │      │  Local   │   ◄──────┘
             │ DataSrc  │      │ DataSrc  │   (online → remote,
             │(Firestore)│      │ (Hive)  │    offline → local)
             └──────────┘      └──────────┘
```

### Strategy

| Scenario | Behavior |
|----------|----------|
| **Online, first launch** | Fetch all locations from Firestore → cache to Hive |
| **Online, subsequent** | Fetch delta updates (check `lastDataUpdate` timestamp) |
| **Offline** | Serve all data from Hive, show offline banner |
| **Partial connectivity** | Attempt remote calls with 5s timeout, fallback to cache |
| **Map tiles** | Pre-cache campus area tiles on first load; serve from disk |
| **Navigation** | Cache last 5 routes; voice steps work offline from cache |

### Data Sync Flow

```dart
Future<List<CampusLocation>> getLocations() async {
  if (await networkInfo.isConnected) {
    try {
      final remoteData = await remoteDataSource.getLocations();
      await localDataSource.cacheLocations(remoteData);
      return remoteData;
    } catch (e) {
      return localDataSource.getCachedLocations();
    }
  } else {
    return localDataSource.getCachedLocations();
  }
}
```

---

## 🔮 Future Scope

### Phase 6 — AR Navigation (v2.0)

| Feature | Details |
|---------|---------|
| AR Overlay | Camera-based directional arrows using ARCore/ARKit |
| Technology | `ar_flutter_plugin` or native platform channels |
| UX | Point camera → see floating arrows guiding to destination |
| Fallback | Gracefully degrade to standard map navigation on unsupported devices |

### Phase 7 — Indoor Positioning (v2.5)

| Feature | Details |
|---------|---------|
| BLE Beacons | Install Bluetooth beacons in buildings for indoor tracking |
| WiFi Fingerprinting | Use WiFi signal strength for position triangulation |
| Floor Detection | Barometer sensor for floor-level detection |
| Indoor Maps | Custom floor plan overlays on Google Maps |

### Phase 8 — Event-Based Navigation (v3.0)

| Feature | Details |
|---------|---------|
| Campus Events Feed | Pull events from university calendar API |
| Navigate to Event | "Take me to the seminar" → auto-route to venue |
| Live Crowd Data | Show venue capacity / occupancy if sensors available |

### Phase 9 — Social & Collaboration (v3.5)

| Feature | Details |
|---------|---------|
| Share Location | Share your live location with classmates |
| Study Group Finder | Find available rooms near your group |
| Crowd-Sourced Updates | Report closed paths, construction, or temporary changes |

### Phase 10 — Analytics Dashboard (v4.0)

| Feature | Details |
|---------|---------|
| Admin Panel | Web dashboard for university admins |
| Heatmaps | Popular routes and buildings |
| Facility Utilization | Track which spaces are most used |
| Feedback System | In-app feedback for location accuracy |

---

## 📦 Key Dependencies (pubspec.yaml)

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management
  provider: ^6.1.0
  # OR riverpod: ^2.5.0

  # Firebase
  firebase_core: ^2.27.0
  firebase_auth: ^4.17.0
  cloud_firestore: ^4.15.0
  firebase_storage: ^11.6.0
  google_sign_in: ^6.2.0

  # Maps & Location
  google_maps_flutter: ^2.6.0
  geolocator: ^11.0.0
  flutter_polyline_points: ^2.0.0
  geocoding: ^3.0.0

  # Local Storage
  hive: ^2.2.3
  hive_flutter: ^1.1.0

  # Networking
  http: ^1.2.0
  connectivity_plus: ^6.0.0

  # Voice / TTS
  flutter_tts: ^4.0.0

  # UI Utilities
  flutter_svg: ^2.0.0
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  lottie: ^3.1.0
  google_fonts: ^6.2.0

  # Dependency Injection
  get_it: ^7.6.0

  # Functional Programming
  dartz: ^0.10.1

  # Permissions
  permission_handler: ^11.3.0

dev_dependencies:
  flutter_test:
    sdk: flutter
  mockito: ^5.4.0
  build_runner: ^2.4.0
  hive_generator: ^2.0.0
  flutter_lints: ^3.0.0
```

---

## ✅ Conclusion

**UniNav** is architected to be a production-grade campus navigation solution that balances feature richness with practical constraints:

- **Clean Architecture** ensures maintainability, testability, and separation of concerns across all features
- **Offline-first design** guarantees usability in low-connectivity campus environments (basements, lecture halls)
- **Progressive enhancement** allows the MVP (map + search + navigation) to ship in ~10 weeks while future phases add AR, indoor positioning, and social features
- **Accessibility-first** design ensures the app serves all users, including those relying on voice guidance and screen readers
- **Demo-ready** on basic lab PC setups — the app runs on Android emulator or connected device with minimal setup (Flutter SDK + Firebase project + Google Maps API key)

### Quick Start for Demo

```bash
# 1. Clone the repository
git clone https://github.com/your-org/uninav.git

# 2. Install dependencies
flutter pub get

# 3. Add your API keys
# - Google Maps API key → android/app/src/main/AndroidManifest.xml
# - Firebase config → google-services.json / GoogleService-Info.plist

# 4. Run the app
flutter run
```

> **Note:** All map data is seeded via a Firestore import script (`scripts/seed_data.dart`) that pre-populates campus locations, making the app instantly functional for demonstrations.

---

*Document Version: 1.0.0 | Last Updated: April 2026 | Author: UniNav Development Team*