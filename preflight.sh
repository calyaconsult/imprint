#!/usr/bin/env bash
# Optional checks on a built interior PDF. Needs poppler (pdfinfo, pdffonts).
# Usage: ./preflight.sh books/<book>/output/interior.pdf [width_mm] [height_mm]
set -u
PDF="${1:?Usage: ./preflight.sh file.pdf [width_mm height_mm]}"
W="${2:-148}"; H="${3:-210}"
fail=0
size=$(pdfinfo "$PDF" 2>/dev/null | awk '/Page size/ {print $3, $5}')
read pw ph <<<"$size"
mmw=$(awk -v p="$pw" 'BEGIN{printf "%.1f", p*25.4/72}'); mmh=$(awk -v p="$ph" 'BEGIN{printf "%.1f", p*25.4/72}')
ok=$(awk -v a="$mmw" -v b="$mmh" -v w="$W" -v h="$H" 'BEGIN{d1=a-w; d2=b-h; print ((d1<0.5&&d1>-0.5&&d2<0.5&&d2>-0.5)?1:0)}')
[ "$ok" = 1 ] && echo "OK    trim size ${mmw} x ${mmh} mm" || { echo "FAIL  trim size ${mmw} x ${mmh} mm (expected ${W} x ${H})"; fail=1; }
pages=$(pdfinfo "$PDF" 2>/dev/null | awk '/^Pages/ {print $2}')
[ $((pages % 2)) -eq 0 ] && echo "OK    page count $pages (even)" || { echo "WARN  page count $pages is odd; many printers need an even count"; }
unemb=$(pdffonts "$PDF" 2>/dev/null | awk 'NR>2 && $(NF-4)!="yes"' | wc -l)
[ "$unemb" -eq 0 ] && echo "OK    all fonts embedded" || { echo "FAIL  $unemb font(s) not embedded"; fail=1; }
echo "INFO  PDF $(pdfinfo "$PDF" 2>/dev/null | awk '/PDF version/ {print $3}'); check the printer's required standard (e.g. PDF/X) separately"
exit $fail
