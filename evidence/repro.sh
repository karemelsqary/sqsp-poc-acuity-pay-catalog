#!/bin/bash
# validator H — independent repro, 1 req / 9 s, curl -4, brief header + Chrome UA
D=/tmp/sqsp_s12/wave5/val/H
UA="Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36"
run() {
  id=$1; url=$2
  code=$(curl -4 -sS -o "$D/$id.body" -D "$D/$id.hdr" -A "$UA" -H "X-Bug-Bounty: HackerOne-whocallme" \
    --max-time 40 -w '%{http_code} %{size_download}' "$url")
  echo -e "$(date -u +%H:%M:%S)\t$id\t$code\t$url" | tee -a "$D/reqs.tsv"
  sleep 9
}
run v1 https://styledbydessy.as.me/schedule/5aa9a9a2
run v2 https://styledbydessy.as.me/schedule/5aa9a9a2/pay/1
run v3 https://styledbydessy.as.me/schedule/5aa9a9a2/pay/zzz
run v4 https://helpingyoutoheal.as.me/schedule/c85bab51
run v5 https://helpingyoutoheal.as.me/schedule/c85bab51/pay/1
run v6 https://styledbydessy.as.me/schedule/5aa9a9a2/pay/99999
echo DONE >> "$D/reqs.tsv"
