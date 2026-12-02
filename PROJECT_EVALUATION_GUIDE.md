# BhashaBuddy – VoiceBridge: Final Evaluation and Demo Guide

## Project objective

BhashaBuddy is a bilingual/multilingual technical-English learning prototype for regional-language engineering students. It combines a 50-term vocabulary deck, Telugu/Hindi/Tamil meanings, browser audio, speech-to-text practice, quizzes, progress tracking, visual concept cards and a peer-practice demonstration.

## Recommended 7–9 minute demonstration

1. **Problem and objective (45 seconds):** explain that students may understand technical concepts but find technical English vocabulary difficult.
2. **Language selection (30 seconds):** switch the interface language and show regional-language meanings on a vocabulary card. Be clear that some headings and explanatory copy remain English.
3. **Vocabulary learning (90 seconds):** search for Algorithm, filter by level/unit, open a card and explain its meaning, phonetic guide and engineering example.
4. **Audio and pronunciation (90 seconds):** play the word, use speech recognition with microphone permission, then show the recognized transcript and match score. Explain that the score is a text-match estimate, not professional phoneme/accent scoring.
5. **Quiz and review (90 seconds):** answer all five questions, show the result and review correct answers. Return to the quiz page to show saved recent attempts.
6. **Progress (45 seconds):** mark a new word as learned and show the daily goal and streak on the dashboard.
7. **Visual dictionary and buddy (60 seconds):** show concept diagrams; ask the local vocabulary assistant about a word. State that it uses local keyword lookup and is not a connected generative AI service.
8. **Peer practice and offline support (60 seconds):** if microphone permission is granted, record and replay a short word sample. Explain that server sharing requires all learners to connect to the same deployed server. For offline demonstration, load the app online first, wait for service-worker installation, then test cached word audio.

## Verification checklist

- [ ] `npm install` completes from the project root.
- [ ] `npm test` completes with all tests passing.
- [ ] `npm run build` completes and creates `client/dist`.
- [ ] `npm run dev` starts the frontend at `http://localhost:5173` and API at `http://localhost:4000`.
- [ ] `/api/health` returns an `ok` status and vocabulary count 50.
- [ ] Search, filters, navigation and language selector work.
- [ ] Audio plays on the demonstration computer.
- [ ] Microphone permission and speech recognition work, or the manual transcript fallback is demonstrated.
- [ ] Quiz answers, answer review and quiz history work.
- [ ] Progress persists after browser refresh.
- [ ] Peer recording/replay works if supported by the browser and permission is granted.
- [ ] Mobile layout and offline cached audio are checked.

## Architecture and reliability additions\n\n- SQLite persistence is implemented through Node.js `node:sqlite`, with learner progress and peer samples stored in separate tables. Existing JSON files are imported on first startup.\n- The frontend has a reusable React Error Boundary and extracted progress/similarity utilities.\n- API requests emit structured JSON logs and request IDs; API errors return safe messages.\n\n## Honest technical limitations

- The assistant is a local rule-based vocabulary helper, not a cloud generative-AI integration.
- Pronunciation percentage is a similarity score between the target word and browser speech-to-text transcript; it does not measure phonemes or accent quality.
- Browser speech recognition and speech voices vary by browser, operating system, microphone and network.
- Some interface labels and explanatory text remain English; do not describe the entire interface as fully translated.
- Localhost peer samples are not automatically shared with classmates. Shared access requires deployment to a reachable HTTPS server and additional authentication, moderation and storage controls for real-world use.
- Offline support covers the app shell and bundled word audio after the service worker has installed. It does not guarantee offline speech recognition or all browser speech synthesis voices.

## Useful commands

```bash
npm install
npm test
npm run build
npm run dev
```
