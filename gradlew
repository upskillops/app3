#!/bin/sh
set -eu
VERSION=$(python3 -c 'import json; print(json.load(open("config.json"))["appVersion"])')
echo "==== APP3 MOCK GRADLE ===="
echo "Version received: $VERSION"
mkdir -p build/libs
echo "app3 artifact version $VERSION" > "build/libs/app3-$VERSION.txt"
echo "app3 Gradle build SUCCESS"
