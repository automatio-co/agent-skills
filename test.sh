#!/usr/bin/env bash
# Runs every bash block of the skill as written, against the live API. TASK_KEY and DATA_KEY: files that hold a key.
set -uo pipefail
f=skills/automatio-web-research/SKILL.md; dir=$(mktemp -d)
awk -v d="$dir" '/^```bash$/{n++;on=1;next} /^```$/{on=0} on{print > (d "/" n ".sh")}' "$f"
sed -i "s/^{\"goal\".*/{\"goal\": \"Reply with the word ok. Use no tools.\", \"idempotencyKey\": \"skill-test-$(date +%s)\"}/" "$dir/1.sh"
export AUTOMATIO_API_KEY JOB_ID; AUTOMATIO_API_KEY=$(cat "$TASK_KEY")
start=$(bash "$dir/1.sh"); echo "$start"; JOB_ID=$(sed -E 's/.*"jobId":"([^"]+)".*/\1/' <<<"$start")
for _ in 1 2 3 4 5 6 7 8; do out=$(bash "$dir/2.sh"); [[ "$out" == *'"status":"running"'* ]] || break; sleep 4; done; echo "$out"
AUTOMATIO_API_KEY=$(cat "$DATA_KEY"); for n in 3 4 5; do bash "$dir/$n.sh" | head -c 260; echo; done
