## 🐳 Ubuntu golang build containers

Build script that generates Ubuntu golang build containers for both local and remote registries with multi-arch build options.  A single Dockerfile based on the [docker-library](https://github.com/docker-library) repositories: [buildpack-deps](https://github.com/docker-library/buildpack-deps), and [golang](https://github.com/docker-library/golang) is used with docker build args.

The build script selects the latest stable Go release and builds tags in the
form `<go-version>-<ubuntu-codename>` for Ubuntu bionic, focal, jammy, noble,
and resolute, on amd64 and arm64. The Dockerfile defaults to Go 1.27.5 when
used directly. Builds copy the toolchain from the official Go image.

Packages follow Ubuntu's upstream buildpack-deps variants, using the last
upstream versions for bionic and focal. The images retain additional build
tools and include Fossil alongside Git, Mercurial, and Subversion; bionic and
focal also include Bazaar. Applications may require additional libraries.

The GitHub Actions workflow publishes images to
[Docker Hub](https://hub.docker.com/r/rpinz/golang) and
[GitHub Container Registry](https://github.com/rpinz/golang). The local build
script can also push to GitLab's container registry.

## CI and publishing

Pull requests build all five Ubuntu variants for amd64 and arm64 without
pushing. Pushes to the default branch, a weekly schedule, and manual runs on
the default branch build and publish `<go-version>-<ubuntu-codename>` tags to
both registries. Each run selects the latest stable Go release once for all
variants; the schedule picks up new Go releases and refreshed base images.

Configure the repository variable `DOCKERHUB_USERNAME` with the Docker Hub
account username and the repository secret `DOCKERHUB_TOKEN` with an access
token that can push to that account's image repository. The workflow uses
`GITHUB_TOKEN` with package-write permission for GHCR; ensure Actions can
publish packages and that the token has access to any existing GHCR package.
The Docker Hub image name follows the GitHub repository name, and the GHCR
image name follows the GitHub owner and repository name. Registry visibility
is managed separately on each registry.

# PLEASE NOTE: To reduce attack surface in a production environment, these containers should only be used during multi-stage builds as the build container, with run-time containers generated from official builds.

## 📦 Installation

Clone the [repository](https://gitlab.com/rpinz/golang.git) in `${HOME}/containers`:
```shellscript
$ cd ${HOME}/containers
$ git clone https://github.com/rpinz/golang.git
```

### ⚒  Build:

Build containers locally
```shellscript
$ cd ${HOME}/containers/golang
$ ./build.sh local
```

Build containers and push to registry
```shellscript
$ cd ${HOME}/containers/golang
$ ./build.sh build
```

Build multi-arch containers and push to registry
```shellscript
$ cd ${HOME}/containers/golang
$ ./build.sh buildx
```

TODO:
 - [x] Create Ubuntu Dockerfile based on [docker-library](https://github.com/docker-library)
 - [x] Add golang installation to Dockerfile
 - [x] Create build script to generate golang build containers
 - [x] Add buildx multi-arch support to build script
 - [ ] Optimize installed packages to only those needed by typical golang usage
