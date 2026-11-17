# Meterly

**An electricity meter tracking and usage-analysis app for households.**

Meterly is a mobile application where households record their electricity meter readings, follow monthly usage and estimated bills, and understand unusual consumption. Its standout feature is photo-based reading capture with plain-language explanations: a user points the phone camera at the meter, OCR reads the digits, the user confirms them, and Meterly's own engine calculates usage and the bill. When usage rises unusually, a language model explains what changed in everyday words.

The application's own engine decides what is unusual and calculates the bill. The AI only explains it in plain language.

Because households see their usage as soon as a reading is saved, instead of waiting for the bill, they notice changes within days and can act on them.

## Features

### Meters and readings
- Register, edit and delete electricity meters (name, meter number, provider, tariff type, billing day)
- Record a reading by scanning the meter with the phone camera, or type the digits manually
- Confirm or correct the detected digits before saving
- Every reading is validated against the previous one
- View, edit and delete past readings; filter by date and cycle

### Usage and bills
- Units used since the last reading and total for the billing cycle
- Estimated bill from the user's own tariff (slab rates, service charge, VAT) with a breakdown by band
- Projected bill for the end of the cycle
- Dashboard with usage trends and a comparison with the previous cycle
- Usage and bill reports as PDF and CSV to keep or share *(stretch)*

### Insights
- Unusual-usage detection against the household's own history
- Plain-language explanation of what changed and by how much
- Mark an insight as expected or dismiss it
- Ask the AI about your usage, for example "Why was my bill higher in August?" *(stretch)*

### Reminders and account
- Push reminders to record a reading and alerts when unusual usage is found
- Register and log in with email or Google; sessions expire after a set time
- Profile, password, notification and tariff settings
- Fingerprint login, weekly summary with tips, Nepali interface *(stretch)*

## User roles

| Role | Can do |
|---|---|
| User (household) | Register and log in, manage meters and tariffs, record and edit readings, view usage, bills and insights, set reminders |

There is a single role and no admin side. Each user can only see their own data.

Bills in Meterly are **estimates**. Meterly does not connect to any electricity provider, so a bill is only as accurate as the tariff the user enters.

## System architecture

┌──────────────────┐        HTTPS / JSON        ┌──────────────────────────┐
│  Mobile app      │ ─────────────────────────▶ │  Backend API             │
│  (Flutter, MVVM) │ ◀───────────────────────── │  auth · readings · bills │
└──────────────────┘                            │  usage · insights ·      │
                                                │  notifications           │
                                                └───┬──────────┬───────┬───┘
                                                    │          │       │
                                                    ▼          ▼       ▼
                                      ┌────────────────┐ ┌──────────┐ ┌─────────────────┐
                                      │ OCR pipeline   │ │ MongoDB  │ │ AI service      │
                                      │ Multer → Sharp │ │ accounts │ │ (LLM API)       │
                                      │ → Tesseract    │ │ meters   │ │ facts → text    │
                                      │ photo stays in │ │ readings │ └─────────────────┘
                                      │ memory only    │ │ bills    │
                                      └────────────────┘ │ insights │
                                                         └──────────┘
        Backend ── push alerts and reminders ──▶ Push service ──▶ user's phone


**Storage rule:** meter photos are never saved. A photo is held in memory only while OCR runs and is then discarded. MongoDB stores only the confirmed reading, how it was recorded (camera or manual) and the OCR confidence.

## Core flows

### 1. Reading capture (the primary flow)


User scans the meter
   │
   ▼
Upload                 Multer, memory only; image types and size limited
   │
   ▼
Preprocess             Sharp: crop to the digit window, grayscale, raise contrast
   │
   ▼
OCR                    Tesseract, digits only
   │
   ▼
Backend validation     Digit count; not lower than the previous reading;
   │                   plausible jump; date not earlier than the previous reading
   ▼
User confirms          Detected digits shown; low-confidence digits highlighted
   │
   ▼
Reading saved          source, ocrConfidence, units used
   │
   ▼
Usage, bill and unusual-usage checks run

OCR runs only when the user scans. Manual entry skips it and goes straight to validation.

### 2. Usage and bill calculation

Reading saved
   → units since the previous reading
   → units so far in the billing cycle
   → bill calculation: slabs → service charge → VAT
   → projected bill for the end of the cycle
   → dashboard and bill screens update


### 3. Unusual usage and explanation

Reading saved
   → daily usage worked out from the readings
   → compared with the household's own baseline
   → above threshold: backend creates an insight with the facts
   → LLM turns the facts into a plain-language explanation
   → backend checks the numbers in the text against the facts
   → insight stored, push alert sent

The AI is called only when an insight is created or the user asks a question in the chat, not on every reading.

### 4. Reminders

Scheduler runs daily
   → finds users whose last reading is older than their reminder interval
   → sends a push reminder at the time they chose

## Tech stack

| Layer | Choice |
|---|---|
| Mobile app | Flutter and Dart, MVVM (`camera` for scanning, `fl_chart` for charts, `firebase_messaging` for push, `google_sign_in`, `flutter_secure_storage` for the token) |
| Backend API | Node.js with Express and TypeScript |
| Database | MongoDB (Mongoose) |
| Image upload | Multer (memory storage) |
| Image preparation | Sharp |
| OCR | Tesseract (Tesseract.js) |
| AI service | LLM API with structured JSON output |
| Validation | Zod |
| Auth | JWT with Google sign-in |
| Push notifications | Firebase Cloud Messaging (proposed) |
| Scheduling | node-cron (reminders) |
| Reports (stretch) | PDFKit for PDF, json2csv for CSV |
| Testing | Jest for unit tests, Postman for the API |


## Folder structure

meterly/
├── README.md
│
├── docs/
│   ├── diagrams/
│   │   ├── meterly_er_diagram.drawio
│   │   ├── meterly_er_diagram.png
│   │   ├── meterly_class_diagram.drawio
│   │   ├── meterly_class_diagram.png
│   │   └── meterly_system_architecture.png
│   ├── wireframes/
│   ├── mockups/
│   └── project-overview.md
│
├── backend/
│   ├── package.json
│   ├── tsconfig.json
│   ├── .env.example                  # MONGO_URI, JWT_SECRET, GOOGLE_CLIENT_ID, LLM_API_KEY, FCM_*
│   ├── src/
│   │   ├── server.ts                 # starts the HTTP server
│   │   ├── app.ts                    # express app, middleware, route mounting
│   │   │
│   │   ├── config/
│   │   │   ├── env.ts                # loads and validates environment variables
│   │   │   ├── db.ts                 # MongoDB connection
│   │   │   ├── llm.ts                # LLM client settings
│   │   │   └── push.ts               # push service client
│   │   │
│   │   ├── models/                   # Mongoose schemas, one per collection
│   │   │   ├── User.ts
│   │   │   ├── Meter.ts
│   │   │   ├── Tariff.ts
│   │   │   ├── Reading.ts
│   │   │   ├── Bill.ts
│   │   │   ├── Insight.ts
│   │   │   ├── ChatMessage.ts
│   │   │   ├── NotificationSetting.ts
│   │   │   ├── Device.ts
│   │   │   └── Report.ts
│   │   │
│   │   ├── routes/                   # URL → controller mapping
│   │   │   ├── auth.routes.ts
│   │   │   ├── meters.routes.ts
│   │   │   ├── readings.routes.ts
│   │   │   ├── usage.routes.ts
│   │   │   ├── bills.routes.ts
│   │   │   ├── insights.routes.ts
│   │   │   ├── notifications.routes.ts
│   │   │   └── reports.routes.ts
│   │   │
│   │   ├── controllers/              # request/response handling only
│   │   │   └── (one per route file)
│   │   │
│   │   ├── services/                 # business logic
│   │   │   ├── auth.service.ts
│   │   │   ├── reading.service.ts    # validation, units used, save
│   │   │   ├── usage.service.ts      # daily usage, cycle totals, comparison
│   │   │   ├── notification.service.ts
│   │   │   ├── report.service.ts     # PDF and CSV (stretch)
│   │   │   │
│   │   │   ├── ocr/
│   │   │   │   ├── ocr.service.ts    # scan(image) → digits and confidence
│   │   │   │   ├── preprocess.ts     # Sharp: crop, grayscale, contrast
│   │   │   │   └── parseDigits.ts    # clean OCR text into a reading
│   │   │   │
│   │   │   ├── billing/
│   │   │   │   ├── calculator.ts     # calculateBill(units, tariff)
│   │   │   │   ├── slabs.ts          # charge per band
│   │   │   │   ├── vat.ts            # VAT on units above the threshold
│   │   │   │   └── projection.ts     # end-of-cycle projection
│   │   │   │
│   │   │   ├── anomaly/
│   │   │   │   ├── detector.ts       # compare recent usage with baseline
│   │   │   │   └── baseline.ts       # median daily usage
│   │   │   │
│   │   │   └── ai/
│   │   │       ├── ai.service.ts     # facts → explanation
│   │   │       ├── promptBuilder.ts  # builds the prompt from the facts
│   │   │       ├── schema.ts         # Zod schema for the facts and the output
│   │   │       └── validator.ts      # check numbers; fall back to template text
│   │   │
│   │   ├── jobs/
│   │   │   └── reminders.ts          # daily reminder scheduler
│   │   │
│   │   ├── middleware/
│   │   │   ├── auth.ts               # verify JWT
│   │   │   ├── validate.ts           # request body validation
│   │   │   ├── upload.ts             # Multer, memory storage, size and type limits
│   │   │   └── errorHandler.ts
│   │   │
│   │   ├── utils/
│   │   │   ├── asyncHandler.ts
│   │   │   └── logger.ts
│   │   │
│   │   └── seed/
│   │       ├── seed.ts               # wipe and reload demo data
│   │       └── data/
│   │           ├── tariffs.json
│   │           └── readings.json     # ~60 days of readings with a seeded spike
│   │
│   └── tests/
│       ├── billing/
│       │   └── calculator.test.ts
│       ├── anomaly/
│       │   └── detector.test.ts
│       ├── ocr/
│       │   └── parseDigits.test.ts
│       └── fixtures/
│           ├── meter-photos/         # ~30 test photos for the OCR accuracy check
│           └── tariffs/              # tariff cases with hand-calculated bills
│
├── mobile/                           # Flutter app (MVVM)
│   ├── pubspec.yaml
│   └── lib/
│       ├── main.dart
│       ├── data/
│       │   ├── models/               # Meter, Reading, Tariff, Bill, Insight
│       │   ├── repositories/         # one per data type, single source of truth
│       │   └── services/             # api, camera, secure storage, notifications
│       └── ui/
│           ├── core/                 # theme, shared widgets (digit boxes, charts)
│           ├── auth/                 # views and view models
│           ├── meters/               # meters and tariff
│           ├── readings/             # scan, confirm, manual entry, history
│           ├── usage/                # dashboard and bills
│           ├── insights/             # insights and AI chat
│           └── settings/             # reminders, account
│
└── scripts/
    └── generate_demo_readings.ts     # create a demo household with a usage spike

## Development roadmap

Finish and test each phase before starting the next. This keeps a wrong result traceable to one component.

| Phase | Work | Done when |
|---|---|---|
| 0. Setup | Project structure, MongoDB connection, `.env`, Flutter project with MVVM folders | Server starts and the app reaches it |
| 1. Accounts and setup | JWT and Google login, session expiry, meters and tariffs | Login, logout and session-expiry tests pass; CRUD tests on meters and tariffs pass |
| 2. Readings | Manual entry, validation, units used, view, edit and delete | A reading lower than the previous one is rejected in Postman |
| 3. Camera and OCR | Multer upload, Sharp preprocessing, Tesseract, confirm screen | On ~30 test photos, at least 80% of readings are correct before user correction |
| 4. Usage and bills | Calculator, projection, dashboard, cycle comparison | Calculated bills match hand-calculated results for five tariff cases |
| 5. Insights | Anomaly detector, explanation layer, insight screens | Every seeded spike is flagged and the text uses the correct figures |
| 6. Alerts and testing | Reminders, push alerts, end-to-end test on Android and iOS | Full journey from registration to alert works with no critical defects |
| 7. Stretch goals | AI chat, PDF and CSV reports, weekly summary, fingerprint login, Nepali interface | Each stretch feature works on top of the finished core |

## Getting started

### Prerequisites

- Node.js 20 or newer
- A MongoDB instance (local or Atlas)
- A Google OAuth client ID
- An LLM API key
- A Firebase project for push notifications
- Flutter SDK (for the mobile app)
- A physical phone for testing the camera (emulators are unreliable for scanning)

Tesseract runs inside Node through Tesseract.js, so there is no separate install.

### Backend

cd backend
cp .env.example .env        # fill in the values
npm install
npm run seed                # loads a demo household with a seeded usage spike
npm run dev                 # starts the API


### Mobile

cd mobile
flutter pub get
flutter run

## Scope and non-goals

Meterly is built as a demo, not a production-grade or highly scalable service.

**In scope:** accounts, meters and tariffs, camera and manual readings with OCR, usage and bill estimates, dashboard, unusual-usage detection with AI explanations, reminders and alerts. Reports, AI chat and the other stretch goals are attempted only if time allows.

**Out of scope for now:**

- A web dashboard (built as a separate project)
- Payments, or any link to an electricity provider's systems or official bills
- Automatic readings from electricity sensors (MQTT), which are planned as future work
- Storing meter photos
- An administrator interface
- Machine-learning forecasting
- Real-time updates, caching layers and queues
- Offline mode

