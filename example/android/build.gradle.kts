allprojects {
    repositories {
        google()
        mavenCentral()
        // Local libs directory for .aar files
        flatDir {
            dirs("libs")
        }
        // GitHub Packages repository for toastylibrarydemo
        // Published at: https://github.com/Persistent-Mobile-Foundation/pmfbase/packages/2722927
        maven {
            val githubOwner = project.findProperty("githubOwner") as String? ?: "Persistent-Mobile-Foundation"
            val githubRepo = project.findProperty("githubRepo") as String? ?: "pmfbase"
            url = uri("https://maven.pkg.github.com/${githubOwner}/${githubRepo}")
            credentials {
                username = project.findProperty("githubUsername") as String?
                    ?: System.getenv("GITHUB_USERNAME")
                    ?: ""
                password = project.findProperty("githubToken") as String?
                    ?: System.getenv("GITHUB_TOKEN")
                    ?: ""
            }
        }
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
