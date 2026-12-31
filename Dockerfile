FROM sonarqube:26.12.0.136340-community
ADD --chown=sonarqube:0 --chmod=644 --checksum=sha256:c27432e52a6ebc698b77ad42bf3d98f5e34fb20d3f398799bda74fbc008f8612 https://github.com/insideapp-fr/sonar-apple/releases/download/0.5.1/sonar-apple-plugin-0.5.1.jar /opt/sonarqube/extensions/plugins/
