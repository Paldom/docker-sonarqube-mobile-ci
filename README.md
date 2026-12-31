# docker-sonarqube-mobile-ci

SonarQube Community Build with Swift and Objective-C analysis, for mobile projects.

> [!WARNING]
> The image `dpal/docker-sonarqube-mobile-ci` on Docker Hub is unmaintained since May 2021. It contains SonarQube 8.9.0 and gets no security updates. Do not use it. Build the image from this repository instead.

The free edition of SonarQube analyses Java and Kotlin, but not Swift or Objective-C. This Dockerfile adds [sonar-apple](https://github.com/insideapp-fr/sonar-apple), a community plugin that does.

## Build and run

```sh
git clone https://github.com/Paldom/docker-sonarqube-mobile-ci.git
cd docker-sonarqube-mobile-ci
docker build -t sonarqube-mobile .
docker run -d --name sonarqube -p 127.0.0.1:9000:9000 -e SONAR_ES_BOOTSTRAP_CHECKS_DISABLE=true sonarqube-mobile
```

Open http://localhost:9000, sign in with `admin` / `admin`, change the password and create a token under *My Account > Security*.

This setup is for trying it out: the data is gone when you remove the container. For a real server, follow the [official Docker guide](https://docs.sonarsource.com/sonarqube-community-build/server-installation/from-docker-image) and use `sonarqube-mobile` as the image. Leave out the `extensions` volume from that guide: it keeps old plugin files, or hides the plugin completely.

## Scan a project

You need [SonarScanner](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/scanners/sonarscanner) and [SwiftLint](https://github.com/realm/SwiftLint) on the machine that runs the scan. Try it with the sample project:

```sh
cd sample
SONAR_TOKEN='your token' sonar-scanner
```

The project `mobile-sample` then shows 9 issues, among them a force cast and a force try.

In your own project, set `sonar.host.url` as the sample does. Without it, SonarScanner sends the scan and the token to SonarQube Cloud.

**If SwiftLint is missing, the scan still succeeds and reports no Swift issues.** Look for `Parsed 9 SwiftLint issue(s)` in the scanner output.

Objective-C also needs OCLint and a compilation database, and coverage needs Xcode. See the [sonar-apple documentation](https://github.com/insideapp-fr/sonar-apple). I have not tested either.

## Android

Java and Kotlin work without a plugin. Build the project first and scan it with [SonarScanner for Gradle](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/scanners/sonarscanner-for-gradle), because the Java analysis needs compiled classes. To see detekt and Android Lint findings too, run those tools first and pass their reports. The paths depend on your module:

```properties
sonar.kotlin.detekt.reportPaths=app/build/reports/detekt/detekt.xml
sonar.androidLint.reportPaths=app/build/reports/lint-results-debug.xml
```

## Versions

Tested on 2026-12-31 with SonarQube Community Build 26.12, sonar-apple 0.5.1, SwiftLint 0.65.1 and SonarScanner 7.2, on Apple silicon. The image also builds for `amd64`.

SonarQube releases a new version every month and supports only the newest one. To update, change the version in the first line of the Dockerfile, build, start a new container, and scan the sample again. This repository offers no support and no regular updates.

## Coming from the old image

- There is no branch or pull request analysis any more. The [community branch plugin](https://github.com/mc1arke/sonarqube-community-branch-plugin) has its own images, without Swift analysis.
- Checkstyle, PMD, SpotBugs, detekt, YAML and mutation analysis plugins are gone. SonarQube can [import reports](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/importing-external-issues/external-analyzer-reports) from most of these tools.
- Swift rules come from sonar-apple, so old Swift quality profiles do not carry over.
- An old SonarScanner may be refused by the new server. I have not tested old versions.
- To keep your data, back up the database, leave the old `extensions` volume behind and follow Sonar's [update path](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/update/determine-path).
