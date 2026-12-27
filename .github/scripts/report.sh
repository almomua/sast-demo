#!/usr/bin/env bash
# Usage: report.sh <tool> <sarif file>
# Lists the findings on the run page. On a pull request, any finding fails the job.
set -euo pipefail

tool=$1
sarif=$2
findings=$(jq -r '
  .runs[].results[]?
  | select((.suppressions // []) | length == 0)
  | .locations[0].physicalLocation as $at
  | "| `\(.ruleId | split(".") | last)` | `\($at.artifactLocation.uri)` | \($at.region.startLine) |"
' "$sarif")
count=$(grep -c . <<< "$findings" || true)

{
  printf '## %s: %s finding(s)\n\n' "$tool" "$count"
  if (( count > 0 )); then
    printf '| Rule | File | Line |\n| --- | --- | --- |\n%s\n' "$findings"
  fi
} | tee -a "$GITHUB_STEP_SUMMARY"

if (( count > 0 )) && [[ "$GITHUB_EVENT_NAME" == pull_request ]]; then
  echo "::error::$tool found $count problem(s). See the run summary."
  exit 1
fi
