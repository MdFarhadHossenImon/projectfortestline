<div align="center">

<img src="assets/quiz_image.png" alt="Quiz App" width="160" />

# 🧠 Quiz App

**A clean Flutter quiz app that loads questions from a REST API, tracks your progress and shows your final score.**

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.5-0175C2?logo=dart&logoColor=white)
![HTTP](https://img.shields.io/badge/API-REST%20%2F%20JSON-FF9800)
![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-3DDC84)

### 🚀 [Open the live demo](https://mdfarhadhossenimon.netlify.app/quiz/)

</div>

---

## 📌 About

This app was built as a **test-line assignment**. It fetches a full quiz (title, topic, questions and options) from an online JSON API, walks the user through each question with a progress bar, and adds up the score at the end.

## ✨ Features

- 🏠 **Welcome screen** with an illustration and a **Start Quiz** button
- 🌐 **Live quiz data** fetched with `http` from a JSON API
- ❓ **One question at a time**, shown as "Question X of Y"
- 📊 **Progress bar** (`LinearProgressIndicator`) that fills as you go
- ✅ **Automatic scoring**: +1 for every correct option
- 🎉 **Result screen** with "Congratulations!", your score and a **Back to Home** button
- 📴 **Bundled sample quiz** of 10 Flutter questions, used when the API can't be reached

## 🔄 App Flow

```text
Home Screen ──► Quiz Screen ──► Result Screen
   (Start)      (answer each      (score +
                 question)         Back to Home)
```

## 🛠️ Tech Stack

| Purpose | Tool |
|---|---|
| UI | Flutter (Material) |
| Language | Dart |
| Networking | [`http`](https://pub.dev/packages/http) |
| Data | JSON parsed into `QuizModel` |

**API endpoint:** `https://api.jsonserve.com/Uw5CrX`

> ⚠️ This API was offline when last checked in December 2026, so the app shows its sample quiz.

## 📂 Project Structure

```text
lib/
├── main.dart
├── app/
│   └── app.dart                   # MaterialApp setup
├── controllers/
│   └── quiz_service.dart          # Fetches quiz JSON + error dialog
├── models/
│   └── quiz_model.dart            # Quiz, question and option models
├── screens/
│   ├── home_screen.dart           # Welcome page
│   └── quiz_screen.dart           # Quiz logic and score tracking
└── widgets/
    ├── quiz_question_widget.dart  # Question, progress bar, options
    └── quiz_result_widget.dart    # Final score screen
assets/
├── quiz_image.png
└── sample_quiz.json               # Used when the API is offline
```

## 🚀 Getting Started

```bash
# Clone
git clone https://github.com/MdFarhadHossenImon/projectfortestline.git
cd projectfortestline

# Install packages
flutter pub get

# Run
flutter run
```

**Requirements:** Flutter SDK with Dart `^3.5.3`.

## 🗺️ Ideas for Improvement

- [ ] Countdown timer for each quiz
- [ ] Negative marking using the quiz's `negativeMarks` setting
- [ ] Review correct answers after finishing
- [ ] Save high scores locally

## 👨‍💻 Author

**Md Farhad Hossen Imon**: [GitHub](https://github.com/MdFarhadHossenImon) · [LinkedIn](https://www.linkedin.com/in/md-farhad-hossen-imon-403a25259/)

<div align="center">

⭐ If you like this project, give it a star!

</div>
