#!/usr/bin/env bash
set -euo pipefail

mkdir -p data/recipes content/recipes

while IFS= read -r -d '' file; do
  # Strip leading "cook-recipes/" and trailing ".cook"
  rel="${file#cooklang-recipes/}"
  rel="${rel%.cook}"

  # Flatten path into single string i.e. "dinner/garlic-pasta" -> "dinner-garlic-pasta" for safe filenames & data keys
  slug="${rel//\//-}"

  mkdir -p "$(dirname "data/recipes/${slug}.json")"
  mkdir -p "$(dirname "content/recipes/${rel}.md")"

  cook recipe "$file" --format json --pretty > "data/recipes/${slug}.json"

  cat > "content/recipes/${rel}.md" <<EOF
---
title: "${slug}"
recipe_slug: "${slug}"
---
EOF
done < <(find cooklang-recipes -type f -name '*.cook' -print0)