# BOOKY — AI DEVELOPMENT GUIDE

## Project Requirements, Architecture, Design System & Coding Standards

| Item | Value |
|---|---|
| **Project** | Booky — Library Management System |
| **Course** | Programming Languages — Final Project 2026–2027 |
| **Frontend** | Flutter / Dart |
| **Backend** | Laravel REST API |
| **Architecture** | MVVM (Model–View–ViewModel) |
| **State Management** | Provider / ChangeNotifier |
| **Localization** | Arabic and English |
| **Development Scope** | First Seven Screens Only |

---

# 1. GENERAL INSTRUCTIONS

You are working on an existing university project called **Booky**, a Library Management System.

Your responsibility is to develop the Flutter application while preserving the existing code, architecture, visual identity, and contributions made by other team members.

This document is the primary development guide for GitHub Copilot.

## Mandatory Rules

1. Read this entire document before making any changes.
2. Inspect the existing Booky project before creating or modifying files.
3. Inspect the `base_project` directory before implementing features.
4. Inspect all available design references inside `ai_guide`.
5. Follow the approved Booky visual identity consistently.
6. Use MVVM architecture with the agreed folder organization.
7. Implement only the first seven screens described in this document.
8. Do not recreate, redesign, delete, or rewrite existing Authentication or Splash screens.
9. Preserve all existing code written by other team members.
10. Do not invent backend API endpoints, JSON fields, or business rules.
11. Implement features incrementally, not all at once.
12. Explain important implementation decisions and modified files.
13. Never claim that something works unless it has actually been tested.
14. Ask for approval before major structural changes or destructive operations.

If any requirement conflicts with the existing project, report the conflict before making changes.

---

# 2. PROJECT OVERVIEW

Booky is a mobile Library Management System that allows users to discover books available in a library, browse categories, search for books, view book details, and manage favorite books.

The wider project also includes authentication, borrowing requests, return dates, inventory management, and library-owner operations.

## Technology Stack

- Flutter
- Dart
- Laravel REST API
- Provider
- ChangeNotifier
- Dio
- SharedPreferences
- Flutter Secure Storage
- Easy Localization, subject to existing localization compatibility
- Cached Network Image

Use the existing project dependencies whenever possible.

Do not upgrade or replace packages without a clear technical reason and approval.

---

# 3. OFFICIAL PROJECT REQUIREMENTS

Follow the university project specification.

The overall application requirements include:

## 3.1 Authentication

- Register using a mobile phone number.
- Log in and log out.
- Manage authentication sessions.

## 3.2 Library Owner — Book Management

The library owner must be able to add books with:

- Book title.
- Category.
- Author.
- Available quantity.
- Price.
- Description.

## 3.3 Book Discovery

- Browse available books by category.
- Search for a specific book or category.
- Search using book title or category.
- Select a book and view its details.

## 3.4 Borrowing

- Submit borrowing requests containing book names.
- Select an individual return date for each book.
- Allow users to view their borrowing requests.
- Display request statuses:
  - Pending Preparation.
  - Sent.
  - Received.

## 3.5 Owner Request Management

- Allow the library owner to view borrowing requests.
- Allow the owner to update request statuses.
- Allow the owner to change payment status:
  - Unpaid.
  - Paid.

## 3.6 Inventory Business Rule

Book quantities must decrease automatically when a borrowing request changes to the **Sent** status.

Confirm whether Laravel handles this operation.

Do not independently decrement inventory in Flutter if the backend is responsible for this business rule.

## 3.7 Additional Requirements

The wider project specification also mentions:

- Notifications.
- Favorites.
- Arabic and English localization.
- RTL and LTR layouts.
- Reports.

These requirements belong to the overall project scope, but they must not expand the current seven-screen implementation phase.

---

# 4. CURRENT DEVELOPMENT SCOPE — FIRST SEVEN SCREENS ONLY

Implement the following seven screens in this exact order.

## Screen 1 — Home Screen

The main application landing page.

Expected content according to the approved design:

- Welcome or introductory section.
- Search entry point.
- Book categories or category shortcuts.
- Featured books, if supported.
- Recently added books, if supported.
- Navigation to the main application sections.

## Screen 2 — Book Catalog Screen

Display the available books.

Expected functionality:

- Display books in a suitable grid or list.
- Show book covers.
- Show book titles and authors.
- Display relevant information supported by the backend.
- Navigate to Book Details.
- Handle loading, empty, and error states.

## Screen 3 — Book Details Screen

Display information about a selected book.

Expected information, when available:

- Book cover.
- Book title.
- Author.
- Category.
- Description.
- Price.
- Available quantity.

The screen must use the selected book's actual data.

Do not invent book information.

## Screen 4 — Categories Screen

Display available book categories.

Expected functionality:

- Display categories using the approved design.
- Allow the user to select a category.
- Navigate to Category Books.

## Screen 5 — Category Books Screen

Display books belonging to a selected category.

Expected functionality:

- Receive the selected category.
- Display the appropriate books.
- Allow navigation to Book Details.
- Handle loading, empty, and error states.

## Screen 6 — Search Screen

Allow users to search for books and categories according to the confirmed project requirements.

Expected functionality:

- Search input.
- Display matching results.
- Handle empty search results.
- Handle loading and error states.
- Navigate to the selected book or category.

## Screen 7 — Favorites Screen

Display the user's favorite books.

Expected functionality:

- Display favorite books.
- Add and remove favorites.
- Update the UI when favorites change.
- Display an appropriate empty state.

If authentication is required for favorites, follow the existing authentication architecture.

---

# 5. STRICT SCOPE LIMITATION

This guide is intended to implement **only the first seven screens**.

Do not implement new screens for:

- Borrowing Cart.
- Return Date Selection.
- Borrowing Confirmation.
- My Borrowing Requests.
- Borrowing Request Details.
- Borrowing History.
- Notifications.
- Owner Dashboard.
- Manage Books.
- Add Book.
- Edit Book.
- Manage Borrowing Requests.
- Payment Management.

These features may be implemented in later development phases.

Keep the architecture extensible for future features, but do not implement them now.

Do not remove existing files or work related to these features.

---

# 6. EXISTING AUTHENTICATION AND SPLASH — DO NOT TOUCH

Authentication and Splash implementation already exists in the current Booky project.

The existing files and screens must be preserved.

They may include:

- Splash Screen.
- Welcome Screen.
- Login Screen.
- Registration Screen.
- Profile Screen.
- Existing authentication logic.
- Existing localization implementation.
- Existing theme and shared UI components.

## Strict Rules

- Do not recreate these screens.
- Do not redesign them.
- Do not replace their code.
- Do not delete their files.
- Do not create duplicate Authentication or Splash widgets.
- Do not modify their UI or behavior without explicit approval.

Your responsibility is only to **connect the new seven-screen experience to the existing application flow when necessary**.

Before modifying navigation:

1. Inspect `main.dart`.
2. Inspect existing routes and navigation.
3. Inspect the current Splash and Welcome flow.
4. Inspect the existing Login flow.
5. Identify the correct destination after successful authentication.
6. Preserve existing navigation behavior.
7. Make only the minimum necessary integration changes.

If the correct navigation destination or authentication state is unclear, ask before changing it.

List and explain every existing file that must be modified.

---

# 7. UNIFIED BOOKY VISUAL IDENTITY

The directory `ai_guide/design_references/` contains approved design screenshots and visual references.

These references must guide the implementation of the new screens.

The new screens must look like natural extensions of the existing Booky application.

Do not create a different visual identity for each feature.

## 7.1 Official Color Palette

Use the established Booky colors:

| Color Name | Hex Value | Purpose |
|---|---|---|
| Deep Forest | `#243C35` | Primary color |
| Warm Gold | `#D5A96B` | Secondary and accent color |
| Ivory | `#F7F4ED` | Main page background |
| White | `#FFFFFF` | Cards and input backgrounds |
| Charcoal | `#333333` | Main text |
| Terracotta | `#B65C50` | Errors and warnings |
| Grey | `#888888` | Secondary text |
| Light Grey | `#E8E5DE` | Borders and dividers |

Rules:

- Reuse the existing `AppColors` implementation.
- Do not create duplicate color definitions.
- Do not introduce unrelated colors.
- Preserve the existing theme.
- Maintain good contrast and readability.

## 7.2 Typography

Use the existing project fonts:

- Arabic: **Cairo**.
- English: **Poppins**.

Rules:

- Preserve the existing font configuration.
- Maintain consistent heading and body styles.
- Support Arabic and English correctly.
- Do not introduce additional font families.

## 7.3 UI Components

Maintain visual consistency across:

- AppBars.
- Buttons.
- Text fields.
- Book cards.
- Category cards.
- Search fields.
- Icons.
- Dialogs.
- Bottom navigation.
- Loading indicators.
- Empty states.
- Error states.
- Success messages.

Match the approved screenshots for:

- Spacing.
- Padding.
- Component dimensions.
- Corner radii.
- Borders.
- Shadows.
- Typography.
- Icon sizes.
- Layout and alignment.

## 7.4 Responsive Design

- Support different screen sizes.
- Avoid overflow.
- Use responsive Flutter layouts.
- Avoid unnecessary fixed positioning.
- Support Arabic RTL.
- Support English LTR.
- Ensure the layout direction changes correctly with the selected language.

## 7.5 Design Reference Inspection

Before implementing each screen:

1. Find its corresponding design image.
2. Study its layout.
3. Identify its colors and typography.
4. Identify reusable components.
5. Compare it with existing Adel screens.
6. Implement the screen to match the reference.
7. Report missing or unclear design details.

If a screen has no reference image, report that before inventing a design.

---

# 8. ARCHITECTURE — MVVM

Use **MVVM (Model–View–ViewModel)** with Provider.

The required feature folder structure is:

- `models`
- `services`
- `widgets`
- `pages`
- `providers`

Each feature must follow this organization.

## 8.1 Model — `models/`

Responsibilities:

- Represent application data.
- Define data properties.
- Handle JSON serialization and deserialization.
- Keep data separate from UI.
- Follow confirmed backend contracts.

Do not guess backend field names or data types.

## 8.2 Service — `services/`

Responsibilities:

- Communicate with the Laravel REST API.
- Handle HTTP requests through the shared Dio client.
- Retrieve and submit data.
- Map API responses to Models.
- Handle network errors.
- Isolate temporary mock data when needed.

Never put HTTP requests inside Pages or Widgets.

## 8.3 ViewModel — `providers/`

Use Provider with ChangeNotifier.

In this project, Provider classes act as the ViewModels.

Responsibilities:

- Manage feature state.
- Communicate with Services.
- Expose data to Pages.
- Handle loading states.
- Handle errors.
- Handle successful operations.
- Notify listeners using `notifyListeners()`.

Do not put UI layout code inside Providers.

## 8.4 View — `pages/`

Pages represent complete application screens.

Responsibilities:

- Display UI.
- Consume Provider state.
- Handle user interactions.
- Handle navigation.
- Reuse Widgets.
- Display loading, empty, error, and success states.

Pages must not contain direct HTTP requests.

## 8.5 Reusable UI — `widgets/`

Responsibilities:

- Build reusable components.
- Keep UI components small and understandable.
- Avoid duplicated UI code.
- Follow the Booky visual identity.

Use feature-specific widgets inside their corresponding feature.

Use shared widgets only when a component is genuinely reused across multiple features.

---

# 9. CORE DIRECTORY

Create a shared `lib/core/` directory.

Before creating files, inspect the existing project to avoid duplicating existing functionality.

The intended structure is:

```text
lib/
│
├── main.dart
│
├── app/
│   ├── routes/
│   ├── theme/
│   └── providers/
│
├── core/
│   ├── constants/
│   ├── network/
│   ├── storage/
│   ├── errors/
│   ├── utils/
│   └── localization/
│
├── features/
│   ├── books/
│   │   ├── models/
│   │   ├── services/
│   │   ├── widgets/
│   │   ├── pages/
│   │   └── providers/
│   │
│   ├── categories/
│   │   ├── models/
│   │   ├── services/
│   │   ├── widgets/
│   │   ├── pages/
│   │   └── providers/
│   │
│   └── favorites/
│       ├── models/
│       ├── services/
│       ├── widgets/
│       ├── pages/
│       └── providers/
│
└── shared/
    └── widgets/
```

## Core Responsibilities

| Folder | Responsibility |
|---|---|
| `constants/` | Application-wide constants and configuration values. |
| `network/` | Shared Dio configuration and API client. |
| `storage/` | Storage wrappers for local preferences and secure data. |
| `errors/` | Common application and network error handling. |
| `utils/` | Small reusable helper functions. |
| `localization/` | Shared localization helpers only if needed. |

**Important:** This is the intended architecture, not permission to restructure the entire existing project.

Preserve existing working folders and files whenever possible.

---

# 10. REQUIRED PACKAGES

The project should use the following packages:

1. `provider`
2. `shared_preferences`
3. `easy_localization`
4. `flutter_secure_storage`
5. `dio`
6. `cached_network_image`
7. `flutter_launcher_icons`

## Package Responsibilities

### `provider`

State management using Provider and ChangeNotifier.

### `shared_preferences`

Store simple non-sensitive preferences, such as selected language or UI settings.

Do not store sensitive authentication tokens here.

### `easy_localization`

Localization support for Arabic and English.

> **IMPORTANT:** Inspect the current localization implementation first. If the existing project already uses Flutter localization and generated localization files, do not introduce a second competing localization system. Report the conflict and request approval before replacing or migrating the existing localization architecture.

### `flutter_secure_storage`

Store sensitive information such as authentication tokens when required.

Follow the existing authentication implementation.

### `dio`

Handle HTTP requests and communication with Laravel.

Use a shared Dio client rather than creating unrelated clients throughout the application.

### `cached_network_image`

Display and cache remote book cover images when appropriate.

Handle missing or invalid image URLs gracefully.

### `flutter_launcher_icons`

Configure and generate application launcher icons when explicitly requested.

This package is a development/configuration tool, not a runtime UI dependency.

Do not replace the existing application icon without approval.

## Dependency Rules

Before modifying `pubspec.yaml`:

1. Inspect the existing dependencies.
2. Check the current Flutter and Dart versions.
3. Check package compatibility.
4. Reuse packages already installed.
5. Avoid duplicate packages.
6. Do not upgrade dependencies unnecessarily.
7. Explain any required dependency changes.

Use valid package names exactly as published on pub.dev.

---

# 11. BASE PROJECT — IMPORTANT REFERENCE

The developer will add a reference Flutter project inside `ai_guide/base_project/`.

You **MUST** inspect this project before implementing Booky features.

The base project is intended to demonstrate:

- Folder organization.
- MVVM architecture.
- Model implementation.
- Service implementation.
- Provider implementation.
- Page implementation.
- Widget implementation.
- Naming conventions.
- Code formatting.
- API handling.
- State management.
- Error handling.
- Reusable components.

## Inspection Requirements

Inspect:

1. Folder and file structure.
2. `pubspec.yaml`.
3. Package versions.
4. Models.
5. Services.
6. Providers.
7. Pages.
8. Widgets.
9. Routing.
10. Theme.
11. API configuration.
12. Naming conventions.
13. Error and loading-state handling.

## Base Project Rules

- Follow its architecture and coding style where compatible.
- Reuse good implementation patterns.
- Do not blindly copy unrelated features.
- Do not replace the existing Booky project with the base project.
- Do not copy unnecessary dependencies.
- Do not duplicate existing Booky functionality.
- Do not change Booky's visual identity to match a different project.

Before implementation, provide a short report describing:

- What patterns you found.
- Which patterns should be reused.
- Which patterns are unsuitable for Booky.
- Any differences between the base project and the existing Booky project.

If the base project is missing or inaccessible, report this clearly and wait for the developer to provide it.

Never pretend that you inspected files you could not access.

---

# 12. BACKEND INTEGRATION — LARAVEL

Laravel is the source of truth for backend data and business rules.

Before implementing any API operation, confirm:

- Endpoint URL.
- HTTP method.
- Request parameters.
- JSON request body.
- JSON response structure.
- Authentication requirements.
- Error response structure.

Use Dio through the shared API client.

**Never:**

- Invent endpoints.
- Guess JSON field names.
- Assume response structures.
- Hardcode authentication tokens.
- Place HTTP requests inside Pages or Widgets.
- Display fake success messages as real backend operations.
- Duplicate backend business logic without agreement.

If API documentation is unavailable:

1. Implement the UI first.
2. Use clearly separated temporary mock data if needed.
3. Place mock data behind Services.
4. Mark mock implementations clearly.
5. Document the missing API information.
6. Keep the implementation ready for future Laravel integration.

---

# 13. CODING STANDARDS

Write clean, understandable, maintainable Dart code.

Rules:

- Follow Dart and Flutter naming conventions.
- Use descriptive names.
- Keep each class focused on one responsibility.
- Avoid oversized files.
- Avoid unnecessary abstractions.
- Use `const` constructors whenever possible.
- Handle null values safely.
- Handle asynchronous operations correctly.
- Dispose controllers and resources properly.
- Reuse existing code where appropriate.
- Avoid duplicated business logic.
- Avoid unnecessary dependencies.

## Learning and Comments

The developer is a Flutter beginner and must understand the code for university evaluation.

Therefore:

- Add meaningful comments to important or non-obvious logic.
- Explain unfamiliar concepts.
- Keep methods readable.
- Avoid excessive comments on obvious statements.
- Explain how Models, Services, Providers, Pages, and Widgets interact.
- Do not generate large amounts of unexplained code.

The goal is to create code that the developer can understand, maintain, and explain.

---

# 14. IMPLEMENTATION WORKFLOW

Follow these phases in order.

## Phase 1 — Read-Only Inspection

Do not modify any files yet.

1. Read this guide.
2. Inspect the existing Booky project.
3. Inspect `pubspec.yaml`.
4. Inspect the existing Authentication and Splash files.
5. Inspect existing routing and navigation.
6. Inspect existing theme and localization.
7. Inspect `ai_guide/design_references/`.
8. Inspect `ai_guide/base_project/`.
9. Identify reusable components.
10. Identify missing design references.
11. Identify missing backend contracts.

Then provide an inspection report.

## Phase 2 — Implementation Plan

Prepare a clear plan for the first seven screens.

Include:

- Screen implementation order.
- Navigation flow.
- Existing files to reuse.
- New files to create.
- Models required.
- Services required.
- Providers/ViewModels required.
- Pages required.
- Widgets required.
- Core infrastructure required.
- Backend dependencies.
- Testing requirements.

Wait for approval before major structural changes.

## Phase 3 — Implementation

Implement one screen at a time.

For each screen:

1. Inspect the matching design.
2. Confirm required data.
3. Implement or reuse Models.
4. Implement or reuse Services.
5. Implement the Provider/ViewModel.
6. Implement the Page.
7. Create reusable Widgets.
8. Connect navigation.
9. Verify RTL and LTR.
10. Run Flutter analysis.
11. Explain the implementation.

Do not implement all seven screens simultaneously unless explicitly requested.

## Phase 4 — Integration

Check:

- Navigation between screens.
- Provider registration.
- Shared state.
- Existing authentication flow.
- API integration.
- Theme consistency.
- Localization.
- Error handling.

Do not break existing functionality.

## Phase 5 — Testing

Run appropriate commands from the project root:

```bash
flutter pub get
flutter analyze
flutter test
```

Run only commands appropriate to the current project state.

Report the actual results.

Do not claim tests passed if they were not executed.

Test the application on a physical device whenever possible.

---

# 15. GIT AND FILE SAFETY

- Preserve all existing project files.
- Do not delete existing code.
- Do not overwrite another developer's work.
- Avoid unrelated modifications.
- Do not commit or push without explicit authorization.
- Do not reset branches or perform destructive Git operations.
- Explain possible merge conflicts before resolving them.
- Keep changes small and reviewable.

---



# 16. FINAL DEVELOPMENT PRINCIPLE

The objective is to build a consistent, maintainable, understandable, and properly integrated Booky application.

For this development phase:

- Implement only the first seven screens.
- Preserve all existing Authentication and Splash work.
- Connect existing screens without recreating them.
- Follow MVVM architecture.
- Use models, services, widgets, pages, and providers.
- Create a shared core directory.
- Inspect and follow the base project.
- Follow the approved Booky design references.
- Use the required packages responsibly.
- Integrate with Laravel only through confirmed API contracts.



