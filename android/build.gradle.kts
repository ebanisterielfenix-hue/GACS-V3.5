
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

// Directorios de los módulos
subprojects {

    val newSubprojectBuildDir: Directory =
        newBuildDir.dir(project.name)

    project.layout.buildDirectory.value(
        newSubprojectBuildDir
    )

    // FORZAR ANDROID API 36 EN LAS BIBLIOTECAS
    plugins.withId("com.android.library") {
        extensions.configure<LibraryExtension> {
            compileSdk = 36
        }
    }
}

// Dependencia del proyecto principal

subprojects {
    project.evaluationDependsOn(":app")

    afterEvaluate {
        val androidExtension = extensions.findByName("android")

        if (androidExtension is com.android.build.gradle.BaseExtension) {
            androidExtension.compileSdkVersion(36)
        }
    }
}
