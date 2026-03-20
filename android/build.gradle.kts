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
    project.evaluationDependsOn(":app")
}

subprojects {
    plugins.whenPluginAdded {
        val android = project.extensions.findByName("android") as? com.android.build.gradle.BaseExtension
        if (android != null && android.namespace == null && project.name != "app") {
            when (project.name) {
                "isar_flutter_libs" -> android.namespace = "dev.isar.isar_flutter_libs"
                "telephony" -> android.namespace = "com.shounakmulay.telephony"
                "path_provider_android" -> android.namespace = "io.flutter.plugins.pathprovider"
                else -> android.namespace = "com.kazuri.financial_app.${project.name.replace("-", "_")}"
            }
        }
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
