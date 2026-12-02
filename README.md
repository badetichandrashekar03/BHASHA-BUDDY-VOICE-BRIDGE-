# BhashaBuddy: VoiceBridge Jam

A multilingual technical-English learning web application designed for regional-medium engineering students. Learners can study 50 technical terms with Telugu and Hindi meanings, listen to native browser speech, practise pronunciation, complete daily quizzes, and track progress.

## Features

### Core requirements
- **Bilingual interface:** switch the main navigation and core controls between Telugu, Hindi, Tamil and English. Vocabulary cards provide Telugu, Hindi and Tamil translations.
- **50-word technical vocabulary deck:** progressive Beginner, Intermediate and Advanced terms grouped into engineering units, with Telugu, Hindi and Tamil meanings. Every entry includes an English word, phonetic guide, Telugu translation, Hindi translation, Tamil translation, contextual engineering sentence and a concept diagram.
- **Pronunciation practice:** uses the browser Web Speech Recognition API (English–India locale where supported), then compares recognized text with the target using normalized Levenshtein similarity. A text-entry fallback is provided. The percentage is a speech-to-text match, not a phoneme-level or accent-quality assessment.
- **Text-to-speech:** uses the browser Web Speech Synthesis API for English words and sentences. If speech synthesis is unavailable, a local recorded pronunciation clip is used for vocabulary words.
- **Daily interactive quiz:** five mixed multiple-choice meaning and sentence-completion questions with bilingual answer choices and an instant result summary.
- **Daily goals and progress:** tracks mastered words, words completed today, daily goal and study streak in LocalStorage. Progress is also sent to the Express API when it is available.
- **Quiz review and history:** stores the latest 20 quiz attempts, shows previous scores and displays the correct bilingual meaning for each question after a quiz.
- **Input validation and API safeguards:** the backend validates progress fields, duplicate completion IDs, date formats, score ranges, quiz-history size, pronunciation word IDs and peer-practice audio payloads. API responses include basic security/cache headers and peer vote counters are bounded.

### Stretch features
- **Vernacular learning buddy:** a rule-based bilingual study assistant backed by the included vocabulary repository. It is not a generative-AI chatbot and does not call a cloud AI service.
- **Offline audio cache:** 50 compressed English word-pronunciation clips are bundled and precached by the Service Worker using the Cache API. Offline vocabulary playback uses these cached clips; Web Speech Synthesis remains the normal online speech engine. Context sentences rely on the browser speech engine and may depend on device voice availability.
- **Pictorial dictionary:** concept-flow diagrams, visual cues and topic filters for all 50 terms.
- **Peer pronunciation challenge:** select a vocabulary word, record and replay an anonymous practice sample, and upvote recordings through the Express server. When deployed to a shared server, connected classmates can access the same feed. The included local development setup uses one computer/server; public classroom access requires deployment to a reachable HTTPS host.

## Technology stack
- Frontend: React 18, Vite, React Context, Tailwind CSS, custom responsive CSS, Lucide React icons.
- Backend: Node.js and Express REST API.
- Persistence: browser LocalStorage provides an offline-first cache; the Express API persists shared progress and peer-practice samples in SQLite (`server/data/bhashabuddy.sqlite`) using Node.js built-in `node:sqlite`. Existing `progress.json` and `peer.json` files are imported automatically on first database initialization.
- Browser APIs: Web Speech Recognition, Web Speech Synthesis, MediaRecorder, Service Worker and Cache API.

## Requirements
- Node.js 22.13 or later and npm 10 or later (uses the built-in `node:sqlite` module; no third-party database package is required).
- A modern browser. Chrome or Edge is recommended for the most complete Web Speech Recognition support.
- Microphone permission for speech recognition and peer recording. The microphone generally requires `localhost` or HTTPS.

## Installation (Windows)

1. Install Node.js 20 LTS or later from the official Node.js website.
2. Extract the ZIP file.
3. Open the **inner `bhashabuddy-voicebridge` folder**. It must contain `package.json`, `client`, and `server`.
4. Double-click `START_PROJECT_WINDOWS.bat`. The script installs dependencies (first run), starts the React frontend and Express API, and opens the browser.

If you prefer PowerShell, open a terminal in this same project-root folder and run:

```powershell
npm install
npm run dev
```

Do not run `npm install` from the outer Downloads extraction folder. Run it only in the folder containing the root `package.json`.

## Run in development

```bash
npm run dev
```

- React app: http://localhost:5173
- Express API: http://localhost:4000

Vite proxies `/api` requests to the Express server.

## Production build and run

```bash
npm run build
npm start
```

The Express server serves the built React application (when `client/dist` exists) and the API at http://localhost:4000.

## API endpoints

| Method | Endpoint | Purpose |
|---|---|---|
| GET | `/api/health` | API status and vocabulary count |
| GET | `/api/words` | Return all words; supports `level`, `unit`, and `search` query parameters |
| GET | `/api/progress` | Read saved progress JSON |
| POST | `/api/progress` | Save progress JSON |
| POST | `/api/pronunciation` | Save a pronunciation score/transcript |

Example:

```bash
curl http://localhost:4000/api/words?level=beginner
```

## Data and storage
- `client/src/words.js` is the offline vocabulary source bundled into the frontend.
- `server/data/words.json` is the backend vocabulary repository.
- `server/data/bhashabuddy.sqlite` is created automatically by the API. Existing JSON progress and peer files are imported on first startup when present.
- Learning progress and local peer samples are stored in the browser's LocalStorage. Clearing browser site data removes this local demo data.

## Testing

```bash
npm test
npm run build
```

On Windows, you can also double-click `CHECK_PROJECT_WINDOWS.bat`. It runs the automated tests and then attempts the production build. A successful test suite alone does not replace browser, microphone, and offline checks.

The server tests validate the 50 vocabulary entries, required fields, sequential unique IDs, supported difficulty tiers, frontend/backend data parity, audio asset coverage, progress rules, pronunciation submissions and peer-sample payload validation.

## Browser compatibility and limitations
- Web Speech Recognition is not supported in every browser. If unavailable, the app provides a manual transcript field and fuzzy text score. Recognition quality varies by microphone, accent, browser and network.
- Web Speech Synthesis voices are supplied by the operating system/browser. Voice quality and offline availability vary by device.
- Peer recordings are anonymous and stored as audio data URLs in SQLite on the local server. The prototype does not yet provide user accounts, per-user voting enforcement, moderation, or managed media storage. Do not expose this anonymous peer feed publicly; real classroom deployment requires authentication, consent controls, upload limits, secure media storage, moderation and abuse prevention. Do not upload recordings containing personal information.
- The chatbot is a deterministic vocabulary helper, not a generative AI assistant.
- The service worker requires a secure context (`localhost` or HTTPS) and precaches the app shell plus 50 word-audio clips during installation. The first load requires a connection. If an audio clip is unavailable, the app falls back to browser speech synthesis where supported.

## Suggested live demo
1. Start the app and choose Telugu from the language selector.
2. Open the vocabulary deck and select **Algorithm**.
3. Review the Telugu/Hindi meanings and phonetic guide; press **Listen**.
4. Press **Speak**, grant microphone permission and say “Algorithm”. If recognition is unavailable, type the spoken word into the fallback field.
5. Mark the word as learned and show the daily goal meter.
6. Complete the daily quiz and open the pictorial dictionary or bilingual buddy.

## Project structure

```text
bhashabuddy-voicebridge/
├── client/
│   ├── public/                 # PWA manifest, service worker and cached pronunciation audio
│   │   └── audio/              # 50 compressed offline word clips
│   ├── src/
│   │   ├── main.jsx            # React app and screen composition\n│   │   ├── components/ErrorBoundary.jsx\n│   │   ├── lib/progress.js      # Progress persistence and similarity utilities
│   │   ├── style.css           # Responsive UI styling
│   │   └── words.js            # 50 bilingual vocabulary entries
│   ├── index.html
│   ├── package.json
│   ├── postcss.config.js
│   ├── tailwind.config.js
│   └── vite.config.js
├── server/
│   ├── data/words.json         # Backend vocabulary repository
│   ├── index.js                # Express API
│   ├── index.test.js           # Data integrity tests
│   └── package.json
├── package.json
├── START_PROJECT_WINDOWS.bat
├── CHECK_PROJECT_WINDOWS.bat
├── PROJECT_EVALUATION_GUIDE.md
├── TEST_REPORT.md
└── README.md
```


## Improved learner feedback

- Quiz attempts are stored locally with date, score, total questions and correct-answer review (latest 20 attempts).
- The quiz landing page displays recent attempts; the completion page shows each word and its correct meaning in the selected learning language.
- The backend rejects invalid progress IDs, out-of-range goals/streaks/scores, oversized quiz histories and invalid peer-practice word selections.
- The study assistant is explicitly labelled as a vocabulary knowledge-base assistant so the project does not claim an external AI integration that is not present.

See [PROJECT_EVALUATION_GUIDE.md](PROJECT_EVALUATION_GUIDE.md) for the demonstration sequence, verification checklist and known limitations.


## Final architecture and reliability improvements

- **SQLite persistence:** normalized `learner_progress` and `peer_samples` tables, indexes, WAL mode, constraints, and one-time import of legacy JSON files. The demo uses a single local learner profile; multi-user identity is not implemented.
- **Reusable frontend utilities:** progress loading/saving and Levenshtein similarity are isolated in `client/src/lib/progress.js`.
- **React error boundary:** an unexpected rendering failure displays a recovery screen rather than leaving a blank page.
- **Structured API observability:** each request receives an `X-Request-Id`; JSON request logs include method, path, status, duration and timestamp. Error responses avoid exposing internal stack traces.
- **Safer API defaults:** CORS allows local Vite origins by default. Add trusted deployed origins as a comma-separated `CORS_ORIGINS` environment variable.
- **Atomicity:** SQLite transactions and WAL-backed persistence protect database updates; legacy JSON files are only migration inputs.

### Database tables

| Table | Main fields | Purpose |
|---|---|---|
| `learner_progress` | `learner_key` (PK), `payload_json`, `updated_at` | Persist the demo learner's progress |
| `peer_samples` | `id` (PK), `word`, `audio_data_url`, `votes`, `created_at` | Store peer pronunciation samples and vote counts |

**Known limitation:** this is still a classroom prototype, not a production multi-user service. Peer practice remains anonymous and does not have authentication or per-user vote enforcement. The local-demo progress row is not a substitute for separate student accounts. These limitations are stated explicitly rather than claiming features that are not implemented.
