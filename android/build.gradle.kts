plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")

    // Flutter Gradle plugin
    id("dev.flutter.flutter-gradle-plugin")

    // Firebase Google Services plugin
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.meal_app"   // <<— СМЕНИ ГО ОВА со твојот package name!
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    defaultConfig {
        applicationId = "com.example.meal_app" // <<— И ОВА СМЕНИ ГО ако е различно!
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // За сега debug keystore (дозволено за develop)
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }
}

flutter {
    source = "../.."
}

// Ова НЕ ГО БРИШИ – го активира google-services.json
// Google Services plugin ќе ја конфигурира Firebase апликацијата автоматски.
