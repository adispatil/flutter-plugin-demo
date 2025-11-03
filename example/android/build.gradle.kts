allprojects {
    repositories {
        google()
        mavenCentral()
        // Local libs directory for .aar files
        flatDir {
            dirs("libs")
        }
        // GitHub Packages repository (commented out - using local .aar instead)
        // maven {
        //     val githubOwner = project.findProperty("githubOwner") as String? ?: "adispatil"
        //     val githubRepo = project.findProperty("githubRepo") as String? ?: "Toasty-Library"
        //     url = uri("https://maven.pkg.github.com/${githubOwner}/${githubRepo}")
        //     credentials {
        //         username = project.findProperty("githubUsername") as String?
        //             ?: System.getenv("GITHUB_USERNAME")
        //             ?: ""
        //         password = project.findProperty("githubToken") as String?
        //             ?: System.getenv("GITHUB_TOKEN")
        //             ?: ""
        //     }
        // }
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
