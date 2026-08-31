#!/bin/bash
#
# Build, push, and run a Mayhem target from this repo.
#
# Usage:
#     ./mayhem/run.sh <target> [build|push|run]
#
#   - build: builds the image only
#   - push:  builds and pushes
#   - run:   builds, pushes, and launches on Mayhem (default)
#
set -euo pipefail

TARGET="${1:-}"
ACTION="${2:-run}"

if [ -z "$TARGET" ]; then
    cat <<EOF
usage: $0 <target> [build|push|run]

Available targets:
$(find mayhem -mindepth 1 -maxdepth 1 -type d -printf '  - %f\n')
EOF
    exit 1
fi

case "$ACTION" in
    build|push|run) ;;
    *)
        echo "unknown action: $ACTION" >&2
        exit 1
        ;;
esac

if [ ! -d "mayhem/$TARGET" ]; then
    echo "no such target: mayhem/$TARGET" >&2
    exit 1
fi

REPO=ghcr.io
USER=forallsecure
TAG="$REPO/$USER/libretro-common/$TARGET"

# Docker build runs from repo root so the whole tree is in context.
REPO_ROOT="$(git rev-parse --show-toplevel)"
cd "$REPO_ROOT"

docker build \
    --tag "$TAG" \
    --build-arg "TARGET=$TARGET" \
    -f mayhem/Dockerfile \
    .
echo "Built image $TAG"
[ "$ACTION" = "build" ] && exit 0

docker push "$TAG"
echo "Pushed image $TAG"
[ "$ACTION" = "push" ] && exit 0

REVISION=$(git rev-parse HEAD)
mayhem run --image="$TAG" --revision="$REVISION" "mayhem/$TARGET"
