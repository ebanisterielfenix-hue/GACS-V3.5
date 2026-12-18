
import org.gradle.api.file.Directory
import org.gradle.api.tasks.Delete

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
}

// Dependencia del proyecto principal
subprojects {
    project.evaluationDependsOn(":app")
}

// Configuración Android API 36
subprojects {
    plugins.withId("com.android.library") {
        extensions.configure<com.android.build.gradle.LibraryExtension>(
            "android"
        ) {
            compileSdk = 36
        }
    }
}

// Una sola tarea clean
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
