# syntax=docker/dockerfile:1

ARG OSVENDOR=ubuntu
ARG OSVERSION=bionic
ARG GOVERSION=1.27.5

FROM golang:${GOVERSION} AS go

FROM $OSVENDOR:$OSVERSION

ARG GOVERSION
ARG OSVERSION

ENV GOLANG_VERSION $GOVERSION
ENV GOPATH /go

ARG DEBIAN_FRONTEND=noninteractive
ARG DEBCONF_NONINTERACTIVE_SEEN=true
ENV TZ=Etc/UTC
RUN ln -snf "/usr/share/zoneinfo/$TZ" "/etc/localtime" \
 && echo "$TZ" > /etc/timezone
# from buildpack-deps-curl
RUN set -eux; \
	apt-get update; \
	apt-get install -y --no-install-recommends \
		ca-certificates \
		curl \
		dirmngr \
		gnupg \
		netbase \
		wget \
# https://bugs.debian.org/929417
		tzdata \
# from buildpack-deps-curl-scm
# procps is very common in build systems, and is a reasonably small package
		fossil \
		git \
		mercurial \
		openssh-client \
		subversion \
		\
		procps \
		\
# from buildpack-deps
		autoconf \
		automake \
		build-essential \
		bzip2 \
		default-libmysqlclient-dev \
		dpkg-dev \
		file \
		g++ \
		gcc \
		imagemagick \
		libbz2-dev \
		libc6-dev \
		libcurl4-openssl-dev \
		libdb-dev \
		libevent-dev \
		libffi-dev \
		libgdbm-dev \
		libglib2.0-dev \
		libgmp-dev \
		libjpeg-dev \
		libkrb5-dev \
		liblzma-dev \
		libmagickcore-dev \
		libmagickwand-dev \
		libmaxminddb-dev \
		libncurses5-dev \
		libncursesw5-dev \
		libpng-dev \
		libpq-dev \
		libreadline-dev \
		libsqlite3-dev \
		libssl-dev \
		libtool \
		libwebp-dev \
		libxml2-dev \
		libxslt-dev \
		libyaml-dev \
		make \
		patch \
		unzip \
		xz-utils \
		zlib1g-dev \
# The Go external linker needs gold on arm64.
		$( \
			case "$OSVERSION" in \
				bionic|focal) echo bzr ;; \
				jammy|noble|resolute) echo libcrypt-dev ;; \
			esac; \
			case "$OSVERSION" in \
				noble|resolute) echo sq ;; \
			esac; \
			if [ "$(dpkg --print-architecture)" = arm64 ]; then \
				echo binutils-gold; \
			fi \
		) \
		\
# from buildpack-deps golang
# install cgo-related dependencies
		g++ \
		gcc \
		libc6-dev \
		make \
		pkg-config \
	; \
	rm -rf /var/lib/apt/lists/*
COPY --from=go /usr/local/go /opt/go
RUN mkdir -p "$GOPATH/src" "$GOPATH/bin" && chmod -R 777 "$GOPATH"
WORKDIR $GOPATH
ENV PATH /opt/go/bin:$GOPATH/bin:$PATH
RUN go version
