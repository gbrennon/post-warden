#!/usr/bin/env bash
set -euo pipefail

npm run test:types
npm run test:unit
npm run build
