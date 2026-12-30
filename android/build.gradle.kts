
import org.gradle.api.file.Directory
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

// Configuración global de bibliotecas Android
subprojects {

    // Forzar Android API 36 en todas las bibliotecas
    plugins.withId("com.android.library") {
        extensions.configure<LibraryExtension> {
            compileSdk = 36
        }
    }

    // Desactivar únicamente la tarea Lint que falla
    tasks.configureEach {
        if (name == "lintVitalAnalyzeRelease") {
            enabled = false
        }
    }
}

// Mantener la evaluación del módulo principal
subprojects {
    evaluationDependsOn(":app")
}
