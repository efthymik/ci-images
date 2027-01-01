# ci-images

Shared GitHub Container Registry build images for backwards-compatible Linux CI.

## Images

### `ghcr.io/efthymik/ubuntu20.04-ci`

Ubuntu 20.04 build environment containing the common native/audio/JUCE/xcb/cairo/
PipeWire/Pulse build dependencies, GCC 11 (`gcc-11`/`g++-11`), CMake 3.25.0,
Ninja, Python 3, Xvfb, and fonts.

Tags:

- `ubuntu20.04` — floating latest build.
- `ubuntu20.04-<commit-sha>` — immutable build for a specific publish commit.

The image is published manually from `.github/workflows/publish.yml` via
`workflow_dispatch`. The GHCR package must be set to **public** visibility once
after the first successful publish.

## Use from an origin repository

Keep the GitHub Actions job on a modern Linux runner, and run only the build
inside the prebuilt image:

```yaml
      - name: Build and test in prebuilt Ubuntu 20.04 image
        run: |
          docker run --rm \
            -v "$GITHUB_WORKSPACE:/src" \
            -w /src \
            ghcr.io/efthymik/ubuntu20.04-ci@sha256:REPLACE_WITH_DIGEST \
            bash /src/.github/scripts/linux-ci-20.04.sh
```

The origin script should contain only configure/build/test/audit steps. The
apt, PPA, GCC, Python, and CMake bootstrap steps live in
`ubuntu20.04/bootstrap.sh` and are baked into the image.

Find the current digest with:

```sh
docker buildx imagetools inspect ghcr.io/efthymik/ubuntu20.04-ci:ubuntu20.04
```

## Origin-specific dependencies

Prefer adding truly shared dependencies to `ubuntu20.04/bootstrap.sh`. For
project-only dependencies, publish a thin derived image:

```dockerfile
FROM ghcr.io/efthymik/ubuntu20.04-ci@sha256:...
RUN apt-get update \
    && apt-get install -y --no-install-recommends some-project-lib \
    && rm -rf /var/lib/apt/lists/*
```
