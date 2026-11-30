plugins {
    id("com.android.application")
}

android {
    namespace = "com.borbie.garden"
    compileSdk = 35

    defaultConfig {
        applicationId = "com.borbie.garden"
        minSdk = 29
        targetSdk = 35
        versionCode = (System.getenv("GITHUB_RUN_NUMBER") ?: "1").toInt()
        versionName = "1.0"
    }

    // The same key signs every build, so a new APK installs over the old one
    // and the garden on the phone is kept. Make a private key of your own
    // before putting the app on the Play Store.
    signingConfigs {
        create("borbie") {
            storeFile = file("borbie.keystore")
            storePassword = "borbiesgarden"
            keyAlias = "borbie"
            keyPassword = "borbiesgarden"
        }
    }

    buildTypes {
        release {
            isMinifyEnabled = false
            signingConfig = signingConfigs.getByName("borbie")
        }
    }

    lint {
        checkReleaseBuilds = false
        abortOnError = false
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }
}

dependencies {
    implementation("androidx.webkit:webkit:1.12.1")
}
