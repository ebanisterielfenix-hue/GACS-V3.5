
import org.gradle.api.file.Directory
import org.gradle.api.tasks.Delete
import com.android.build.gradle.LibraryExtension

// Repositorios generales
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// Directorio general de compilación
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()

rootProject.layout.buildDirectory.value(newBuildDir)

// FORZAR ANDROID API 36 EN TODAS LAS BIBLIOTECAS
plugins.withId("com.android.library") {
    afterEvaluate {
        extensions.findByType(
            LibraryExtension::class.java
        )?.compileSdk = 36
    }
}
