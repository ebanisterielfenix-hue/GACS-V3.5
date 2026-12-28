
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

// Configuración de todos los módulos Android
subprojects {

    val newSubprojectBuildDir: Directory =
        newBuildDir.dir(project.name)

    project.layout.buildDirectory.value(
        newSubprojectBuildDir
    )

    // Forzar Android API 36 en todas las bibliotecas
    plugins.withId("com.android.library") {
        extensions.configure<LibraryExtension> {
            compileSdk = 36
        }
    }
}

// Limpiar compilación
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
