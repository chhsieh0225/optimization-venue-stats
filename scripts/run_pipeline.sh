#!/usr/bin/env bash
# Rebuild the dataset from OpenAlex (about 220 API calls, no key needed).
# usage: scripts/run_pipeline.sh [DATA_DIR]      (default: ./data, which is git-ignored)
set -euo pipefail
D=${1:-data}
S="$(cd "$(dirname "$0")" && pwd)"
F="python3 $S/fetch_layer.py"
mkdir -p "$D"/{inst,out}
# Publication years 2012-2026 are fetched because a paper can be online years before its volume; the build keeps
# volumes dated 2015-2026.
for j in "mp 0025-5610" "siopt 1052-6234" "mor 0364-765X" "jota 0022-3239" "or 0030-364X" "ms 0025-1909" "ejor 0377-2217" "ijoc 1091-9856" "orl 0167-6377"; do
  set -- $j
  mkdir -p "$D/raw_$1"
  for y in $(seq 2012 2026); do
    $F "$D/raw_$1" "$1$y" "primary_location.source.issn:$2,publication_year:$y"
  done
done
python3 "$S/fetch_inst.py" "$D"/raw_mp "$D"/raw_siopt "$D"/raw_mor "$D"/raw_jota "$D"/raw_or "$D"/raw_ms "$D"/raw_ejor "$D"/raw_ijoc "$D"/raw_orl "$D/inst/ancestors.json"
python3 "$S/build_data.py" "$D" "$D/inst/ancestors.json" "$D/out/all.json"
python3 "$S/export_site.py" "$D/out/all.json" "$S/../docs/data"
