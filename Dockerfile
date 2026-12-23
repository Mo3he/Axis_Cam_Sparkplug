# Build both architectures from this single Dockerfile:
#   docker build --build-arg ARCH=aarch64 --target package -t sparkplug_edge-aarch64 .
#   docker build --build-arg ARCH=armv7hf --target package -t sparkplug_edge-armv7hf .
#
# Prefer ./build.sh, which does both and collects the .eap files in ./releases.
ARG ARCH=aarch64
ARG SDK_VERSION=12.10.0
ARG UBUNTU_VERSION=24.04
ARG SDK_REPO=axisecp
ARG SDK=acap-native-sdk

FROM $SDK_REPO/$SDK:$SDK_VERSION-$ARCH-ubuntu$UBUNTU_VERSION AS package
ARG ARCH

COPY app /opt/app/
COPY LICENSE /opt/app/LICENSE
WORKDIR /opt/app
# AXIS OS sends no caching rules with the .js and .css files, so after an update a
# browser could go on using those of the version before. The pages therefore ask
# for them with a fingerprint of the page files behind the name.
RUN v=$(find /opt/app/html -type f | LC_ALL=C sort | xargs cat | md5sum | cut -c1-8) && \
    find /opt/app/html -name '*.html' -exec sed -i -E "s/((href|src)=\"[^\":?#]+\.(js|css))\"/\1?v=$v\"/g" {} + && \
    grep -rqF "?v=$v" /opt/app/html

RUN sed -i "s/\"BUILDARCH\"/\"$ARCH\"/" manifest.json && \
    find . -name .DS_Store -delete && \
    # The camera shows only the package's LICENSE, so the third-party
    # licenses go into it, after the app's own license.
    { printf '\n\n==== Third-party software in this package ====\n\n'; \
      cat THIRD_PARTY_LICENSES.txt; } >> LICENSE && rm THIRD_PARTY_LICENSES.txt && \
    . /opt/axis/acapsdk/environment-setup* && \
    acap-build ./

FROM scratch
COPY --from=package /opt/app/*.eap /
