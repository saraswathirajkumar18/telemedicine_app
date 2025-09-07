# telemedicine_app (Flutter + Firebase)

A simple telemedicine app prototype with:

- Firestore for real-time doctor availability
- Flutter UI with splash screen,login,home,book appointment and doctor status pages

## 🚀 Features

- User login 
- Fetch doctor list from Firestore
- Platform (Android)

## 🛠️ Setup Instructions

### 1. Clone the repo

git clone https://github.com/your-username/telemedicine_app.git
cd telemedicine_app

### 2.Add and Install dependencies
include firebase dependencies by adding below in pubspec.yaml
- cloud_firestore: ^5.4.4   
- firebase_core: ^3.8.0
 install those by using 
- flutter pub get

### 3. Firebase setup

Go to Firebase Console

Create a new project

Add an Android app (use your package name, e.g. com.example.telemedicine)

Download google-services.json → place in android/app/

4. Configure Android project

In android/settings.gradle:

plugins {
    id("com.google.gms.google-services") version "4.4.3" apply false
}

In android/app/build.gradle:

plugins {
    id("com.google.gms.google-services")
}
dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.2.0"))
}


Ensure:

defaultConfig {
    minSdk = 23
}
In my case firebase dependencies not downloaded automatically.For that i refreh the gradle dependencies using
- ./gradlew build --refresh-dependencies

### 5. Run the app
flutter run

## Project Structure

lib/screens/ → UI screens

## Screen Shots

### 1.Splash Screen
![Splash Screen](screenshots/splash.png)

### 2.Login Screen
![Login Screen](screenshots/login.png)

### 3.Home Screen
![Home Screen](screenshots/home.png)

### 4.Book Appointment Screen
![Book Appointment Screen](screenshots/book.png)

### 4.Doctor Avaliablity Screen
![Doctor Avaliablity Screen](screenshots/doctor_availablity.png)
   

