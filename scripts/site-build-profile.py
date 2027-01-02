#!/usr/bin/env python3
"""site-build-profile — turn build-site.sh's stage stamps into a profile.

    python3 scripts/site-build-profile.py <timings.tsv.raw> [--out timings.tsv]
        [--pdf-timings build/site-pdf/prebuild-timings.tsv]

Input: one line per stage start, "<epoch seconds>\\t<label>", as build-site.sh's
`stamp` filter writes them (the platform runner's "▶ <label>" and qou's
"== site-step ..." notes), closed by "<epoch>\\tend". A stage's time is the gap
to the next stamp. Writes the stages in run order as TSV (start offset, seconds,
label) and prints them longest first, with the concurrent PDF jobs beside them,
so the next run says where the time goes rather than leaving it to a guess.
"""
import argparse
import sys
from pathlib import Path


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("raw")
    ap.add_argument("--out")
    ap.add_argument("--pdf-timings")
    ap.add_argument("--top", type=int, default=15)
    a = ap.parse_args()
    rows = []
    for line in Path(a.raw).read_text(encoding="utf-8").splitlines():
        t, _, label = line.partition("\t")
        if t.isdigit():
            rows.append((int(t), label))
    if len(rows) < 2:
        print("site-build-profile: fewer than two stamps; no profile", file=sys.stderr)
        return 1
    t0 = rows[0][0]
    stages = [(s - t0, rows[i + 1][0] - s, label) for i, (s, label) in enumerate(rows[:-1])]
    total = rows[-1][0] - t0
    if a.out:
        Path(a.out).write_text(
            "start_s\tseconds\tstage\n" + "".join(f"{o}\t{d}\t{l}\n" for o, d, l in stages), encoding="utf-8")

    def fmt(s: int) -> str:
        return f"{s // 60}m{s % 60:02d}s"

    print(f"== build-site profile: {fmt(total)} in {len(stages)} stage(s); longest first")
    for o, d, l in sorted(stages, key=lambda r: -r[1])[: a.top]:
        print(f"   {fmt(d):>8}  {100 * d / max(total, 1):5.1f}%  {l}")
    pdf = Path(a.pdf_timings) if a.pdf_timings else None
    if pdf and pdf.is_file() and pdf.stat().st_size:
        print("== concurrent exports (site-pdf-prebuild.sh), beside the stages above:")
        for line in pdf.read_text(encoding="utf-8").splitlines():
            slug, kind, secs, ok = (line.split("\t") + ["", "", "", ""])[:4]
            if secs.isdigit():
                print(f"   {fmt(int(secs)):>8}  {kind:4}  {slug}  {ok}")
    if a.out:
        print(f"   (all stages: {a.out})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
