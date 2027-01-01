## 🐳 Ubuntu golang build containers

Ubuntu golang multi-arch build containers, based on the [docker-library](https://github.com/docker-library) repositories: [buildpack-deps](https://github.com/docker-library/buildpack-deps), and [golang](https://github.com/docker-library/golang).

Tags use the form `rpinz/golang:<go-version>-<ubuntu-codename>`.
Supported Ubuntu releases are bionic, focal, jammy, noble, and resolute, on
amd64 and arm64. Builds use the latest stable Go release.

Packages follow the upstream Ubuntu buildpack-deps variants (the last upstream
versions for bionic and focal), with additional build tools and Fossil for Go
source retrieval. Applications may require additional libraries.

# PLEASE NOTE: To reduce attack surface in a production environment, these containers should only be used during multi-stage builds as the build container, with run-time containers generated from official builds.
