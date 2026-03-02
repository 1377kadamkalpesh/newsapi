plugins {
    id("com.google.gms.google-services") version "4.4.4" apply false
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir = rootProject.layout.buildDirectory
    .dir("../../build")
    .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
    
    // Apply Google Services plugin to app module
    if (project.name == "app") {
        apply(plugin = "com.google.gms.google-services")
    }
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}