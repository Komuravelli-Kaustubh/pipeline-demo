#!/bin/bash

set -e

LATEST=$(git describe --tags --abbrev=0 2>/dev/null || echo "0.0.0")

MAJOR=$(echo $LATEST | cut -d. -f1)
MINOR=$(echo $LATEST | cut -d. -f2)
PATCH=$(echo $LATEST | cut -d. -f3)

MINOR=$(($MINOR + 1))

NEW_TAG="$MAJOR.$MINOR.$PATCH"

echo "Latest tag: $LATEST"
echo "New tag: $NEW_TAG"

git tag $NEW_TAG
git push origin $NEW_TAG

echo "Tag $NEW_TAG pushed to origin"

