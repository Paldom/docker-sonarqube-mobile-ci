# docker-sonarqube-mobile-ci

SonarQube Community Build with Swift and Objective-C analysis, for mobile projects.

> [!WARNING]
> The image `dpal/docker-sonarqube-mobile-ci` on Docker Hub is unmaintained since May 2021. It contains SonarQube 8.9.0 and gets no security updates. Do not use it. Build the image from this repository instead.

The free edition of SonarQube analyses Java and Kotlin, but not Swift or Objective-C. This Dockerfile adds [sonar-apple](https://github.com/insideapp-fr/sonar-apple), a community plugin that does.

## Build and run

```sh
docker build -t sonarqube-mobile https://github.com/Paldom/docker-sonarqube-mobile-ci.git
docker run -d --name sonarqube -p 127.0.0.1:9000:9000 sonarqube-mobile
```

Open http://localhost:9000, sign in with `admin` / `admin`, change the password and create a token under *My Account > Security*.

This setup is for trying it out: the data is gone when you remove the container. For a real server, follow the [official Docker guide](https://docs.sonarsource.com/sonarqube-community-build/server-installation/from-docker-image) and use `sonarqube-mobile` as the image. Start with an empty `extensions` volume, because files in an old one hide the plugin.

## Scan a project

You need [SonarScanner](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/scanners/sonarscanner) and [SwiftLint](https://github.com/realm/SwiftLint) on the machine that runs the scan. Try it with the sample project:

```sh
cd sample
SONAR_TOKEN=<your token> sonar-scanner
```

The project `mobile-sample` then shows 9 issues, among them a force cast and a force try.

**If SwiftLint is missing, the scan still succeeds and reports no Swift issues.** Look for `Parsed 9 SwiftLint issue(s)` in the scanner output.

Objective-C also needs OCLint and a compilation database, and coverage needs Xcode. See the [sonar-apple documentation](https://github.com/insideapp-fr/sonar-apple). I have not tested either.

## Android

Java and Kotlin work without a plugin. To see detekt and Android Lint findings too, run those tools first and pass their reports:

```properties
sonar.kotlin.detekt.reportPaths=build/reports/detekt/detekt.xml
sonar.androidLint.reportPaths=build/reports/lint-results-debug.xml
```

## Versions

Tested on 2026-12-31 with SonarQube Community Build 26.12, sonar-apple 0.5.1, SwiftLint 0.65.1 and SonarScanner 7.2, on Apple silicon. The image also builds for `amd64`.

SonarQube releases a new version every month and supports only the newest one. To update, change the version in the first line of the Dockerfile, build, and scan the sample again. There are no regular updates here.

## Coming from the old image

- There is no branch or pull request analysis any more. The [community branch plugin](https://github.com/mc1arke/sonarqube-community-branch-plugin) has its own images.
- Checkstyle, PMD, SpotBugs, detekt, YAML and mutation analysis plugins are gone. SonarQube can [import reports](https://docs.sonarsource.com/sonarqube-community-build/analyzing-source-code/importing-external-issues/external-analyzer-reports) from most of these tools.
- Swift rules come from sonar-apple, so old Swift quality profiles do not carry over.
- To keep your data, back up the database and follow Sonar's [update path](https://docs.sonarsource.com/sonarqube-community-build/server-update-and-maintenance/update/determine-path).
