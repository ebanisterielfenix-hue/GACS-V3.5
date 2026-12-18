allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

// Configurar todos los módulos Android de GACS con API 36
subprojects {
    afterEvaluate {
        val androidExtension = extensions.findByName("android")

        if (androidExtension != null) {
            androidExtension.javaClass
                .getMethod(
                    "setCompileSdkVersion",
                    Int::class.javaPrimitiveType
                )
                .invoke(androidExtension, 36)
        }
    }
}
