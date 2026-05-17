# DermaNest — Flutter Source Code

A complete skincare AI app built in Flutter/Dart.

## Screens

| Screen | File |
|--------|------|
| Splash | `lib/screens/splash_screen.dart` |
| Login | `lib/screens/auth/login_screen.dart` |
| Register | `lib/screens/auth/register_screen.dart` |
| Forgot Password | `lib/screens/auth/forgot_password_screen.dart` |
| Reset Link Sent | `lib/screens/auth/forgot_password_screen.dart` (ResetLinkSentScreen) |
| Reset Password | `lib/screens/auth/forgot_password_screen.dart` (ResetPasswordScreen) |
| Start Assessment | `lib/screens/app/start_assessment_screen.dart` |
| **Skin Questions (AI)** | `lib/screens/app/skin_questions_screen.dart` |
| AI Analyzing | `lib/screens/app/ai_analyzing_screen.dart` |
| Skin Result | `lib/screens/app/skin_result_screen.dart` |
| Daily Routine | `lib/screens/app/daily_routine_screen.dart` |
| Consult (Find Dermatologist) | `lib/screens/app/consult_screen.dart` |
| Doctor Profile | `lib/screens/app/consult_screen.dart` (DoctorProfileScreen) |
| Book Appointment | `lib/screens/app/consult_screen.dart` (BookingScreen) |

## Navigation Flow

```
Splash
  └─ Get Started
       ├─ Login ──────────────────────────────────────┐
       │    ├─ Forgot Password → Reset Link Sent       │
       │    └─ Register                                │
       │                                               ▼
       └─ (Authenticated) → Start Assessment
                                └─ Start Assessment
                                      └─ Skin Questions (AI, 7 steps)
                                            └─ AI Analyzing (animated)
                                                  └─ Skin Result
                                                        ├─ Daily Routine
                                                        └─ Find Dermatologist
                                                              └─ Doctor Profile
                                                                    └─ Book Appointment
```

## Setup

```bash
flutter pub get
flutter run
```

## Dependencies

- **go_router** — Stack-based navigation
- **provider** — State management (AuthProvider, SkinProvider)
- **shared_preferences** — Local persistence
- **google_fonts** — Poppins font

## AI Skin Questions Screen

The `SkinQuestionsScreen` presents 7 AI-generated questions before the analyzing step:

1. **Primary Concern** — Acne, Dryness, Oily, Uneven Tone, Aging, Sensitivity
2. **Skin Feeling** — After cleansing: Tight/Normal/Oily/Very Oily
3. **Midday Check** — Matte / Slightly Shiny / T-Zone / All Shiny
4. **Breakouts** — Never / Rarely / Sometimes / Frequently
5. **Sensitivity** — None / Slight / Moderate / Very reactive
6. **Hydration** — Daily water intake (4 levels)
7. **Sleep** — Hours per night (4 levels)

Features:
- Animated slide transitions between questions
- Progress bar + dot indicators
- "Next Question" button disabled until an answer is selected
- Last question CTA becomes "Analyze My Skin" and navigates to the AI Analyzing screen

## Back Button Fixes

All back buttons use `canPop()` guards with explicit fallback routes:

| Screen | Back Destination |
|--------|-----------------|
| Register | → Login |
| Forgot Password | → Login |
| Reset Password | → Forgot Password |
| Skin Questions (Q1) | → Start Assessment |
| Consult (Find Dermatologist) | → Skin Result |
| Doctor Profile | → Consult |
| Book Appointment | → Consult |

## Color Theme

| Token | Value |
|-------|-------|
| Primary | `#4A7C59` (forest green) |
| Primary Dark | `#2E5C3E` |
| Primary Light | `#6B9E78` |
| Accent | `#D4A96A` (warm gold) |
| Background | `#FAFAF8` |

## Architecture

```
lib/
├── main.dart                      ← App entry + GoRouter config
├── constants/
│   ├── colors.dart                ← All colors & gradients
│   └── typography.dart            ← Poppins text styles
├── models/
│   └── skin_analysis.dart         ← SkinAnalysis + AppUser models
├── context/
│   ├── auth_provider.dart         ← Authentication state
│   └── skin_provider.dart         ← Skin analysis state
├── widgets/
│   ├── gradient_button.dart
│   └── app_input.dart
└── screens/
    ├── splash_screen.dart
    ├── auth/
    │   ├── login_screen.dart
    │   ├── register_screen.dart
    │   └── forgot_password_screen.dart
    └── app/
        ├── start_assessment_screen.dart
        ├── skin_questions_screen.dart   ← NEW
        ├── ai_analyzing_screen.dart
        ├── skin_result_screen.dart
        ├── daily_routine_screen.dart
        └── consult_screen.dart          ← includes DoctorProfile + Booking
```
