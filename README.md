# DoKo

Work Smart, Not Hard with DoKo!

## Description

DoKo is a personal task management app that lets you organize your tasks into groups, monitor them through a calendar view, and colaborate with your friends.

## Features

- **Task Groups**
  You can group your task into a group for better management and more productivity!
- **Tasks**
  You can add your task and monitor the progress easily, manage them as quick as possible
- **Focus Mode**
  Do your tasks better with focus mode, helps you to stay focus and complete all your tasks
- **User Collaboration**
  Now you can add your friends to your task group and collaborate with them!

## Tech Stack

- **Flutter** as framework for mobile app
- **Supabase** for Backend as a Service and Database

## Instalation adn Setup

Follow these steps to run the project

### 1. Getting Started

1. clone this repository

```bash
git clone https://github.com/pens-pbl/2025-doko-mobile.git
cd 2025-doko-mobile
```

2. Create `.env` file according to the `.env.example`

```bash
cp .env.example .env
```

3. Create `build.gradle.kts` according to the `build.gradle.kts.example`

```bash
cd android/app/
cp build.gradle.kts.example build.gradle.kts
```

fill `<code-number>` with any number you like
set the version in `x.y.z` format

4. Get all required dependencies:

```bash
flutter pub get
```

## Run the project

Once the setup is complete, you can run the app

```bash
flutter run
```

App will be running on connected device or emulator

## Unit Test

This project includes unit testing on Models, Notifier/Provider, and Pages. These tests verivfy that the components working correctly and return the expected result.

Here's the command to run the tests:

```bash
flutter test
```

or if you want to test it one-by-one

```bash
flutter test test/features/.../[file-you-want-to-test]
```