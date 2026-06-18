# India Vision Foundation — App Architecture

> A feature-first Flutter architecture derived from the Stitch design
> (`stitch_india_vision_app/`). The app helps citizens — with a focus on
> rehabilitation, education and welfare access — discover **government schemes**,
> enrol in **skill-development programs**, attend **virtual support meetings**,
> and learn how to obtain **essential identity documents**.
>
> State management: **`provider`** (`ChangeNotifier` + `Provider`/`MultiProvider`).
> Each screen section below is described in three layers:
> **UI** (widgets) · **Data** (models / sources) · **Provider** (state + intent).

---

## 1. High-Level Architecture

```
                 ┌──────────────────────────────────────────┐
                 │                  UI layer                  │
                 │   Screens → Sections → Reusable widgets    │
                 └───────────────▲────────────────────────────┘
                                 │ watch / read
                 ┌───────────────┴────────────────────────────┐
                 │             Provider layer                  │
                 │   ChangeNotifiers (one per feature/section) │
                 │   expose ViewState<T> + intent methods      │
                 └───────────────▲────────────────────────────┘
                                 │ calls
                 ┌───────────────┴────────────────────────────┐
                 │            Repository layer                 │
                 │   Abstract repos → Remote/Local sources     │
                 └───────────────▲────────────────────────────┘
                                 │
                 ┌───────────────┴────────────────────────────┐
                 │       Data sources (API / mock / cache)     │
                 └─────────────────────────────────────────────┘
```

**Layering rules**

- Widgets never call a repository directly — only through a Provider.
- Providers never import Flutter widgets — they expose plain state + methods.
- Repositories return **models**; sources return **DTOs/JSON** and map to models.
- All async state flows through one shared wrapper, `ViewState<T>`
  (`idle | loading | data | empty | error`), so every section renders loading,
  empty and error consistently.

---

## 2. Folder Structure (feature-first)

```
lib/
├── main.dart                       # runApp + MultiProvider root
├── app.dart                        # MaterialApp, theme, router
│
├── core/                           # shared, feature-agnostic
│   ├── theme/
│   │   ├── app_colors.dart         # DESIGN.md color tokens
│   │   ├── app_typography.dart     # Inter + Atkinson Hyperlegible scales
│   │   ├── app_spacing.dart        # 8px scale, radii
│   │   └── app_theme.dart          # ThemeData (light/dark)
│   ├── routing/
│   │   ├── app_router.dart         # route table
│   │   └── routes.dart             # route name constants
│   ├── state/
│   │   └── view_state.dart         # ViewState<T> sealed wrapper
│   ├── widgets/                    # design-system components (shared)
│   │   ├── app_top_bar.dart
│   │   ├── app_bottom_nav.dart
│   │   ├── app_scaffold.dart       # top bar + body + bottom nav + FAB
│   │   ├── primary_button.dart     # navy
│   │   ├── action_button.dart      # saffron
│   │   ├── ghost_button.dart       # navy outline
│   │   ├── status_chip.dart        # pill badge (pending/approved/review…)
│   │   ├── category_chip.dart      # filter pill
│   │   ├── search_field.dart
│   │   ├── section_header.dart     # title + optional "View All"
│   │   ├── info_card.dart          # white card, 16px radius, 1px border
│   │   └── state_views.dart        # Loading / Empty / Error views
│   └── utils/
│       └── result.dart             # Result<T> / failures
│
└── features/
    ├── shell/                      # navigation scaffold host
    │   ├── presentation/
    │   │   ├── main_shell_screen.dart   # IndexedStack of the 5 tabs
    │   │   └── widgets/
    │   └── providers/
    │       └── nav_provider.dart        # selected tab index
    │
    ├── home/
    │   ├── data/
    │   │   ├── models/        (hero_banner.dart, quick_action.dart,
    │   │   │                   live_meeting_alert.dart, update_item.dart)
    │   │   ├── sources/home_remote_source.dart
    │   │   └── repositories/home_repository.dart
    │   ├── providers/
    │   │   ├── home_provider.dart
    │   │   └── recent_updates_provider.dart
    │   └── presentation/
    │       ├── home_screen.dart
    │       └── widgets/ (hero_section.dart, quick_access_grid.dart,
    │                     live_meeting_card.dart, trending_carousel.dart,
    │                     recent_updates_list.dart)
    │
    ├── schemes/
    │   ├── data/ (models: scheme.dart, scheme_category.dart;
    │   │          sources/schemes_remote_source.dart;
    │   │          repositories/schemes_repository.dart)
    │   ├── providers/
    │   │   ├── schemes_list_provider.dart
    │   │   └── scheme_detail_provider.dart
    │   └── presentation/
    │       ├── schemes_screen.dart
    │       ├── scheme_detail_screen.dart
    │       └── widgets/ (scheme_search_header.dart, category_filter_bar.dart,
    │                     featured_scheme_banner.dart, scheme_card.dart)
    │
    ├── skill_development/
    │   ├── data/ (models: course.dart, training_center.dart, course_filter.dart;
    │   │          sources/training_remote_source.dart;
    │   │          repositories/training_repository.dart)
    │   ├── providers/
    │   │   ├── courses_provider.dart
    │   │   ├── centers_map_provider.dart
    │   │   └── enrollment_provider.dart
    │   └── presentation/
    │       ├── skill_development_screen.dart
    │       └── widgets/ (course_search_filters.dart, centers_map_card.dart,
    │                     course_card.dart, featured_course_card.dart,
    │                     career_counseling_cta.dart)
    │
    ├── support_room/
    │   ├── data/ (models: meeting.dart, training_video.dart, support_resource.dart,
    │   │          counselling_request.dart;
    │   │          sources/support_remote_source.dart;
    │   │          repositories/support_repository.dart)
    │   ├── providers/
    │   │   ├── support_room_provider.dart
    │   │   ├── meetings_provider.dart
    │   │   └── counselling_provider.dart
    │   └── presentation/
    │       ├── support_room_screen.dart
    │       └── widgets/ (live_status_header.dart, meeting_card.dart,
    │                     video_library_grid.dart, resource_row.dart)
    │
    └── documents/
        ├── data/ (models: identity_document.dart, doc_tip.dart, helpline.dart;
        │          sources/documents_remote_source.dart;
        │          repositories/documents_repository.dart)
        ├── providers/
        │   ├── documents_provider.dart
        │   └── document_detail_provider.dart
        └── presentation/
            ├── documents_screen.dart
            ├── document_detail_screen.dart
            └── widgets/ (documents_hero.dart, document_card.dart,
                          pro_tips_card.dart, helplines_card.dart)
```

---

## 3. Core / Design System (shared by every feature)

### 3.1 Theme tokens (`core/theme/`) — from `DESIGN.md`

| Token | Value | Flutter use |
|---|---|---|
| `primary` (Navy) | `#00003C` | headers, nav, primary buttons |
| `primaryContainer` | `#000080` | hero backgrounds |
| `secondary` (Saffron) | `#8F4E00` / container `#FE9832` | action buttons, "Apply Now", active-nav dot |
| `tertiary` (Green) | container `#002812`, on `#009D59` | success / "Available Online" |
| `surface` | `#F8F9FA` | scaffold background |
| `surfaceContainerLowest` | `#FFFFFF` | cards |
| `outlineVariant` | `#C6C5D5` | 1px card borders |
| `error` | `#BA1A1A` | error states |

Typography → `TextTheme`:
`headlineLg 32/700`, `headlineMd 24/600`, `headlineSm 20/600` (Inter);
`bodyLg 18`, `bodyMd 16`, `labelMd 14/600`, `labelSm 12/500`
(`labelMd/labelSm` use **Atkinson Hyperlegible Next** for low-vision a11y).

Shape: buttons/inputs `8px`, cards `16px`, chips/badges full-pill.
Spacing: 8px base; `containerPadding 16`, `stackGap 12`, `sectionGap 24`, `gridGutter 16`.
Touch targets ≥ 44×44.

### 3.2 Shared widgets

- **`AppScaffold`** — fixed `AppTopBar` (menu + "India Vision" + notification bell
  with saffron dot) + scrolling body + `AppBottomNav` + optional saffron FAB.
- **`AppBottomNav`** — 5 tabs `Home · Schemes · Meetings · My Docs · More`;
  active = navy filled icon + saffron dot. Driven by `NavProvider`.
- **`StatusChip`** — pill with tinted bg: Pending(amber)/Approved(green)/Review(blue)
  + variants `Active`, `Urgent`, `Available Online`, `Review Needed`.
- **`SearchField`, `CategoryChip`, `PrimaryButton`, `ActionButton`, `GhostButton`,
  `InfoCard`, `SectionHeader`, `StateViews`**.

### 3.3 Shared state wrapper (`core/state/view_state.dart`)

```dart
sealed class ViewState<T> {
  const ViewState();
}
class Idle<T>    extends ViewState<T> { const Idle(); }
class Loading<T> extends ViewState<T> { const Loading(); }
class Data<T>    extends ViewState<T> { final T value; const Data(this.value); }
class Empty<T>   extends ViewState<T> { const Empty(); }
class Failure<T> extends ViewState<T> { final String message; const Failure(this.message); }
```

Every provider exposes its section state as `ViewState<...>`; widgets pattern-match
on it via `StateViews` to render loading/empty/error uniformly.

### 3.4 Provider registration (`main.dart`)

```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => NavProvider()),
    // repositories injected once, providers created lazily per screen:
    Provider<SchemesRepository>(create: (_) => SchemesRepositoryImpl(...)),
    ChangeNotifierProvider(create: (c) => HomeProvider(c.read())..load()),
    ChangeNotifierProvider(create: (c) => SchemesListProvider(c.read())),
    ChangeNotifierProvider(create: (c) => SupportRoomProvider(c.read())..load()),
    ChangeNotifierProvider(create: (c) => CoursesProvider(c.read())),
    ChangeNotifierProvider(create: (c) => DocumentsProvider(c.read())..load()),
  ],
  child: const IndiaVisionApp(),
)
```

> Detail-screen providers (e.g. `SchemeDetailProvider`) are created locally with
> `ChangeNotifierProvider` at the route, scoped to that page.

---

## 4. Navigation Shell (feature: `shell`)

**Screen:** `MainShellScreen` — hosts the 5 bottom-nav destinations in an
`IndexedStack` so each tab keeps its scroll position & provider state.

| Tab | Icon | Routes to |
|---|---|---|
| Home | `home` | `HomeScreen` |
| Schemes | `description` | `SchemesScreen` |
| Meetings | `video_chat` | `SupportRoomScreen` |
| My Docs | `folder_open` | `DocumentsScreen` |
| More | `more_horiz` | `MoreScreen` (Skill Dev, Scholarships, Settings, About) |

- **UI:** `AppBottomNav` + `IndexedStack`.
- **Data:** none.
- **Provider:** `NavProvider { int index; select(i) }`.

> Skill Development is reached from Home → Quick Access "Skill Training" and from
> the More tab; it pushes `SkillDevelopmentScreen` as a full route.

---

## 5. Feature: HOME / Dashboard

**Screen:** `HomeScreen` — top bar + scrolling column of sections.

### 5.1 Hero Section
- **UI:** `HeroSection` — `primaryContainer` rounded card (16:9), overlay image,
  "Empowering Change" headline, subtitle, saffron **Support Room** button → Meetings tab.
- **Data:** `HeroBanner { title, subtitle, imageUrl, ctaLabel, ctaRoute }`.
- **Provider:** part of `HomeProvider.banner` (`ViewState<HeroBanner>`); CTA calls `NavProvider.select(2)`.

### 5.2 Search Bar
- **UI:** `SearchField` — "Search schemes, docs, or training…".
- **Data:** query string; results route to a global search.
- **Provider:** `HomeProvider.query` / `onSearchSubmitted` → navigates to Schemes search.

### 5.3 Quick Access (2×2 bento grid)
- **UI:** `QuickAccessGrid` — 4 tiles: Govt Schemes, Scholarships, Skill Training, Essential Docs (icon in tinted circle + label).
- **Data:** `QuickAction { id, label, icon, route }` (static list).
- **Provider:** `HomeProvider.quickActions`; tap → router / `NavProvider`.

### 5.4 Live Meeting Alert
- **UI:** `LiveMeetingCard` — navy card, "Live Meeting - Today", title, "Starts in 45 mins • 2:30 PM", white **Join** button.
- **Data:** `LiveMeetingAlert { id, title, startsAt, minutesUntilStart, joinUrl }`.
- **Provider:** `HomeProvider.liveMeeting` (`ViewState<LiveMeetingAlert?>`); Join → `MeetingsProvider.join(id)`.

### 5.5 Trending Schemes (horizontal carousel)
- **UI:** `TrendingCarousel` of `SchemeCard` (image, status chip, category, title, summary, **Details**) + "View All".
- **Data:** reuses `Scheme` model (§6).
- **Provider:** `HomeProvider.trending` (`ViewState<List<Scheme>>`); "View All" → Schemes tab.

### 5.6 Recent Updates
- **UI:** `RecentUpdatesList` — rows with tinted icon, title, relative time, body (e.g. "Application Approved · 2h ago").
- **Data:** `UpdateItem { id, type(application|policy|meeting), title, body, timestamp, read }`.
- **Provider:** `RecentUpdatesProvider` (`ViewState<List<UpdateItem>>`, `markRead`).

### 5.7 FAB
- **UI:** saffron rounded FAB (`add`) — quick action sheet (new application / ask for help).
- **Provider:** local sheet state.

**`HomeProvider`** (composition): `banner`, `quickActions`, `liveMeeting`,
`trending` + `load()` / `refresh()`. Backed by `HomeRepository`.

---

## 6. Feature: GOVERNMENT SCHEMES

**Screens:** `SchemesScreen` (list) → `SchemeDetailScreen`.

### 6.1 Header / Search
- **UI:** `SchemeSearchHeader` — "Government Schemes" title + intro + `SearchField` with filter (`tune`) button.
- **Data:** query + `SchemeFilters`.
- **Provider:** `SchemesListProvider.setQuery`, `openFilters`.

### 6.2 Category Filter Bar
- **UI:** `CategoryFilterBar` — horizontal `CategoryChip`s: All, Healthcare, Education, Agriculture, Skill Dev, Financial Inclusion (active = navy fill).
- **Data:** `SchemeCategory { id, label }`.
- **Provider:** `SchemesListProvider.selectedCategory` / `selectCategory(id)` → refilters list.

### 6.3 Featured Banner
- **UI:** `FeaturedSchemeBanner` — image, "Trending" pill, title, one-line summary.
- **Data:** `Scheme` (featured flag).
- **Provider:** `SchemesListProvider.featured`.

### 6.4 Scheme List
- **UI:** vertical list of `SchemeCard` — category badge, star (bookmark), title, eligibility row (icon + group), 2-line description, footer "Apply Now / View Details" + chevron. + **Show More Schemes** (pagination).
- **Data:**
  ```dart
  class Scheme {
    String id, title, summary, description;
    SchemeCategory category;
    String eligibilityLabel; IconData eligibilityIcon;
    SchemeStatus status;          // active | urgent | trending
    SchemeActionType action;      // applyNow | viewDetails
    bool bookmarked; String? imageUrl, applyUrl;
  }
  ```
- **Provider:** `SchemesListProvider`
  - state: `ViewState<List<Scheme>>`, `selectedCategory`, `query`, `page`, `hasMore`
  - methods: `load()`, `loadMore()`, `selectCategory()`, `setQuery()`, `toggleBookmark(id)`, `filtered` getter.

### 6.5 Scheme Detail (pushed route)
- **UI:** `SchemeDetailScreen` — hero, eligibility, benefits, documents-required checklist, **Apply Now** (saffron).
- **Data:** `Scheme` + `SchemeDetail { steps[], documentsRequired[], officialUrl }`.
- **Provider:** `SchemeDetailProvider(schemeId)` — `load()`, `apply()`.

Backed by `SchemesRepository { list(filter,page), byId(id), toggleBookmark(id) }`.

---

## 7. Feature: SKILL DEVELOPMENT (Training Programs)

**Screen:** `SkillDevelopmentScreen`.

### 7.1 Search & Filters
- **UI:** `CourseSearchFilters` — search ("IT, Vocational…") + chips: Location (Delhi NCR, active), Category ▾, Duration, Placement.
- **Data:** `CourseFilter { location, category, duration, placementOnly, query }`.
- **Provider:** `CoursesProvider.setFilter(...)`.

### 7.2 Training Centers Map Card
- **UI:** `CentersMapCard` — map image, "12 Training Centers", subtitle, saffron **View List**, map toggle badge.
- **Data:** `TrainingCenter { id, name, lat, lng, address, region }` + count.
- **Provider:** `CentersMapProvider` (`ViewState<List<TrainingCenter>>`, `count`, `region`); View List → centers list route.

### 7.3 Available Programs (asymmetric grid)
- **UI:** `CourseCard` (category badge, verified/trending icon, title, description, meta grid: duration / eligibility / placement, CTA **Enrollment Interest** or **View Course Details**) + a wide highlighted `FeaturedCourseCard` ("Communication & Soft Skills", "Highly Recommended", Weekend Batches, Limited to 20 seats, **Apply Now**).
- **Data:**
  ```dart
  class Course {
    String id, title, description;
    CourseCategory category;       // vocational | informationTech | softSkills
    String duration, eligibility, placementNote;
    bool certified, trending, featured; int? seatsLimit; String? batchInfo;
    CourseCtaType cta;             // enrollmentInterest | viewDetails | applyNow
  }
  ```
- **Provider:** `CoursesProvider` — `ViewState<List<Course>>`, `featured`, `load()`, `setFilter()`, `expressInterest(id)`.

### 7.4 Career Counseling CTA
- **UI:** `CareerCounselingCta` — "Need Career Counseling?", saffron **Request Callback** + **WhatsApp Inquiry**.
- **Data:** `CounselingRequest { name, phone, preferredCourseId }`.
- **Provider:** `EnrollmentProvider.requestCallback()` / `openWhatsApp()` (submit + status).

Backed by `TrainingRepository { courses(filter), centers(region), expressInterest(), requestCallback() }`.

---

## 8. Feature: SUPPORT ROOM (Meetings & Counselling) — "Meetings" tab

**Screen:** `SupportRoomScreen`.

### 8.1 Live Status Header
- **UI:** `LiveStatusHeader` — "Virtual Support Room" + animated "Live Chat Active" pill + intro + saffron **Request Counselling**.
- **Data:** `SupportRoomStatus { liveChatActive: bool }`.
- **Provider:** `SupportRoomProvider.status`; button → `CounsellingProvider.request()`.

### 8.2 Upcoming Meetings
- **UI:** `MeetingCard` — date chip (OCT / 24), title, "02:30 PM • Hosted by Dr. Mehta", **Join Now** (navy, if live) or **Set Reminder** (ghost). + "View Calendar".
- **Data:**
  ```dart
  class Meeting {
    String id, title, host, location;
    DateTime startsAt; bool isLive, reminderSet;
    String? joinUrl;
  }
  ```
- **Provider:** `MeetingsProvider` — `ViewState<List<Meeting>>`, `join(id)`, `toggleReminder(id)`.

### 8.3 Orientation & Training (video bento grid)
- **UI:** `VideoLibraryGrid` — 1 large + 2 square thumbnails (play overlay, title, duration) + **Browse Video Library**.
- **Data:** `TrainingVideo { id, title, durationLabel, thumbnailUrl, videoUrl, featured }`.
- **Provider:** `SupportRoomProvider.videos` (`ViewState<List<TrainingVideo>>`).

### 8.4 Available Resources
- **UI:** `ResourceRow` list — Orientation Handbook (download), Room Guidelines & FAQs (chevron).
- **Data:** `SupportResource { id, title, type(downloadable|link), url }`.
- **Provider:** `SupportRoomProvider.resources`; `open(resource)`.

**Providers:** `SupportRoomProvider` (status + videos + resources, `load()`),
`MeetingsProvider`, `CounsellingProvider` (`request()`, submission state).
Backed by `SupportRepository`.

---

## 9. Feature: ESSENTIAL DOCUMENTS (Identity Guide) — "My Docs" tab

**Screens:** `DocumentsScreen` → `DocumentDetailScreen`.

### 9.1 Hero & Search
- **UI:** `DocumentsHero` — navy banner ("Identity Guide", "Empowering citizens through knowledge of essential documentation") + `SearchField` ("Search for documents…").
- **Data:** query.
- **Provider:** `DocumentsProvider.setQuery`.

### 9.2 Document Cards
- **UI:** `DocumentCard` for each: **Aadhaar, PAN, Voter ID (EPIC), Ration Card** — icon, status chip (Available Online / Review Needed / Election Special / Family Doc), title, description, primary CTA (Learn How to Apply / **Apply Now** / Registration Steps / Apply for Ration Card) + secondary ghost (Documents Checklist / Checklist / Find Booth / Eligibility Criteria).
- **Data:**
  ```dart
  class IdentityDocument {
    String id, title, description;
    DocStatus status;             // availableOnline | reviewNeeded | electionSpecial | familyDoc
    String primaryCta;  String? primaryUrl;
    String secondaryCta; DocSecondaryType secondaryType; // checklist | findBooth | eligibility | steps
    List<String> checklist; List<String> steps; IconData icon;
  }
  ```
- **Provider:** `DocumentsProvider` — `ViewState<List<IdentityDocument>>`, `load()`, `filtered`, `open(doc)`.

### 9.3 Pro Tips for Document Safety
- **UI:** `ProTipsCard` — tinted card, "Never share OTPs", "Use DigiLocker" with icons.
- **Data:** `DocTip { id, title, body, icon }`.
- **Provider:** `DocumentsProvider.tips` (static/remote).

### 9.4 National Helplines
- **UI:** `HelplinesCard` — tappable rows: Aadhaar Helpline **1947**, Voter Helpline **1950** (→ `tel:`).
- **Data:** `Helpline { id, label, number }`.
- **Provider:** `DocumentsProvider.helplines`; `call(number)` via `url_launcher`.

### 9.5 Document Detail (pushed route)
- **UI:** `DocumentDetailScreen` — full how-to steps, checklist, official links.
- **Provider:** `DocumentDetailProvider(docId)`.

Backed by `DocumentsRepository { documents(query), tips(), helplines(), byId(id) }`.

---

## 10. Cross-Cutting Concerns

| Concern | Approach |
|---|---|
| **Search** | Per-feature query state; Home search routes to Schemes search. Optional global `SearchProvider` later. |
| **Notifications** | Bell in `AppTopBar` → `NotificationsProvider` (badge count, list). |
| **Bookmarks/Favorites** | `toggleBookmark` on schemes/courses; persisted via local source. |
| **External actions** | `url_launcher` for `tel:` (helplines), WhatsApp, official apply URLs. |
| **Offline/Cache** | Repositories try remote → fall back to local source; `ViewState` surfaces errors with retry. |
| **Accessibility** | Atkinson Hyperlegible for labels, ≥16px body, ≥44px targets, AA contrast, `Semantics` on icon-only buttons. |
| **Theming** | Single `AppTheme` (light + dark variants present in tokens). |
| **i18n** | Strings centralized (Hindi/English ready) — content is India-specific. |

---

## 11. Suggested Dependencies (`pubspec.yaml`)

```yaml
dependencies:
  provider: ^6.1.2          # state management
  go_router: ^14.0.0        # declarative routing (shell + detail routes)
  url_launcher: ^6.3.0      # tel:, WhatsApp, apply links
  cached_network_image: ^3.4.0
  intl: ^0.19.0             # dates ("Starts in 45 mins", OCT 24)
  google_fonts: ^6.2.1      # Inter + Atkinson Hyperlegible Next
  equatable: ^2.0.5         # value models
# (add http/dio + a local store such as shared_preferences/hive when wiring real data)
```

---

## 12. Build Order (recommended)

1. **Core** — theme tokens, `ViewState`, shared widgets (`AppScaffold`, nav, buttons, chips, cards).
2. **Shell** — `MainShellScreen` + `NavProvider` (empty tab placeholders).
3. **Home** — models + repo (mock source) + `HomeProvider` + sections.
4. **Schemes** — list + filters + detail (the richest data flow; template for others).
5. **Skill Development**, **Support Room**, **Documents** — replicate the list/detail pattern.
6. Swap mock sources for real API/`url_launcher` integrations.
