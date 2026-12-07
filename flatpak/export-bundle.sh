#!/usr/bin/env bash
# =============================================================================
# Fred TV Plus - Export Flatpak Bundle
# =============================================================================
# Run this AFTER a successful flatpak-builder build to create a shareable
# .flatpak file.
#
# New builds are TESTING builds first (branch "testing"). A testing bundle
# installs NEXT TO the current Fred TV Plus instead of replacing it, and both
# share the same playlists and settings.
#
# Usage (from ~/DevTest/github/open-tv/buildfiles):
#   bash flatpak/export-bundle.sh            # testing build (default)
#   bash flatpak/export-bundle.sh stable     # only after testing is approved
#
# Testing build expects:  build-flatpak-testing/  ->  fred-tv-plus-testing.flatpak
# Stable build expects:   build-flatpak/          ->  fred-tv-plus.flatpak
#
# The bundle records the Flathub address, so installing it on a computer that
# lacks the GNOME runtime fetches the runtime from Flathub automatically, and
# normal Flatpak updates keep that runtime patched.
# =============================================================================

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_ID="io.github.oldgranola.open-tv"
FLATHUB_REPO="https://dl.flathub.org/repo/flathub.flatpakrepo"
MODE="${1:-testing}"

if [ "$MODE" = "testing" ]; then
    BRANCH="testing"
    BUILD_DIR="$PROJECT_DIR/build-flatpak-testing"
    REPO_DIR="$PROJECT_DIR/flatpak-repo-testing"
    BUNDLE="$PROJECT_DIR/fred-tv-plus-testing.flatpak"
elif [ "$MODE" = "stable" ]; then
    BRANCH="master"
    BUILD_DIR="$PROJECT_DIR/build-flatpak"
    REPO_DIR="$PROJECT_DIR/flatpak-repo"
    BUNDLE="$PROJECT_DIR/fred-tv-plus.flatpak"
else
    echo "ERROR: unknown mode '$MODE' (use 'testing' or 'stable')"
    exit 1
fi

echo ""
echo "============================================"
echo " Fred TV Plus - Exporting Flatpak Bundle ($MODE, branch $BRANCH)"
echo "============================================"
echo ""

if [ ! -d "$BUILD_DIR" ]; then
    echo "ERROR: Build directory not found at $BUILD_DIR"
    echo "       Build it first (from buildfiles), for example:"
    echo "       flatpak-builder --user $(basename "$BUILD_DIR") io.github.oldgranola.open-tv.yml"
    exit 1
fi

echo "[1/3] Exporting build to repo..."
flatpak build-export "$REPO_DIR" "$BUILD_DIR" "$BRANCH"

echo "[2/3] Creating bundle file..."
flatpak build-bundle --runtime-repo="$FLATHUB_REPO" "$REPO_DIR" "$BUNDLE" "$APP_ID" "$BRANCH"

echo "[3/3] Done!"
echo ""
echo "Bundle created: $BUNDLE"
echo ""
echo "To install on this or another machine:"
echo "  flatpak install --user $(basename "$BUNDLE")"
echo ""
echo "To run this branch:"
echo "  flatpak run $APP_ID//$BRANCH"
echo ""
