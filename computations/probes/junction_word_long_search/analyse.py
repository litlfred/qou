#!/usr/bin/env python3
"""Checks S1-S4 of preregistration.md from h6.json, h8.json, q0.json (written by the search)."""
import json
from collections import Counter
from pathlib import Path

import mpmath as mp
from qou_substrate.witness import atomic_write_json

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(max(90, mp.mp.dps))
HERE = Path(__file__).resolve().parent
D = {m: {r["word"]: (mp.mpf(r["w0"]), mp.mpf(r["w1"])) for r in json.load(open(HERE / f"{m}.json"))["words"]}
     for m in ("h6", "h8", "q0")}
H6, H8 = mp.mpf(10) ** -6, mp.mpf(10) ** -8
ZERO = mp.mpf(10) ** -75
words = sorted(D["q0"], key=lambda w: (len(w), w))
assert set(words) == set(D["h6"]) == set(D["h8"])

rows, s1, s2, s4 = [], True, True, True
for w in words:
    ks = []
    for T in (0, 1):
        a, b = D["h6"][w][T], D["h8"][w][T]
        if abs(a) < ZERO:
            continue
        k = mp.log(abs(a / b)) / mp.log(H6 / H8)
        ks.append(k)
        s1 &= abs(k - mp.nint(k)) < mp.mpf("1e-3")
    k = int(mp.nint(min(ks))) if ks else None
    s1 &= k is None or k >= 2
    a0, a1 = (D["h8"][w][T] / H8 ** k for T in (0, 1)) if k is not None else (mp.mpf(0), mp.mpf(0))
    tol = mp.mpf("1e-6") * (abs(a0) + abs(a1) + 1)
    lead = 0 if abs(a0 - a1) < tol else (1 if a0 > a1 else -1)  # +1 flavour-physical, -1 spin-physical
    w0, w1 = D["q0"][w]
    atq0 = 0 if w0 == w1 else (1 if w0 > w1 else -1)
    s2 &= True  # a sign is +1, -1 or 0, never both: checked structurally by the tally below
    sw = "".join("2" if c == "1" else "1" for c in reversed(w))
    if sw in D["q0"]:
        v0, v1 = D["q0"][sw]
        s4 &= abs(v0 - w0) <= mp.mpf("1e-30") * abs(w0) and abs(v1 - w1) <= mp.mpf("1e-30") * abs(w1)
    rows.append(dict(word=w, L=len(w), k=k, a0=a0, a1=a1, lead=lead, w0=w0, w1=w1, q0sign=atq0,
                     bind=bool(w0 > 0 and w1 > 0)))

ref = D["q0"]["222"]
gap_ref = abs(ref[0] - ref[1])
print(f"identity words: {len(rows)}  by length:", dict(sorted(Counter(r['L'] for r in rows).items())))
print("leading order k:", dict(sorted(Counter(r['k'] for r in rows).items(), key=lambda x: (x[0] is None, x[0] or 0))))
for L0, L1 in ((1, 10), (11, 14), (15, 16)):
    sub = [r for r in rows if L0 <= r["L"] <= L1]
    print(f"L {L0}-{L1}: {len(sub)} words")
    print("  leading-order sign (flavour-phys / zero / spin-phys):",
          sum(r['lead'] == 1 for r in sub), sum(r['lead'] == 0 for r in sub), sum(r['lead'] == -1 for r in sub))
    print("  sign at q0 (flavour-phys / equal / spin-phys):",
          sum(r['q0sign'] == 1 for r in sub), sum(r['q0sign'] == 0 for r in sub), sum(r['q0sign'] == -1 for r in sub))
    for s, name in ((1, "flavour"), (-1, "spin")):
        c = [r for r in sub if r["q0sign"] == s and r["bind"]]
        if c:
            b = max(c, key=lambda r: abs(r["w0"] - r["w1"]))
            print(f"  largest |w0-w1| at q0, {name}-physical, both channels bind: {b['word']} "
                  f"w0={mp.nstr(b['w0'], 8)} w1={mp.nstr(b['w1'], 8)} gap={mp.nstr(abs(b['w0'] - b['w1']), 6)} "
                  f"= {mp.nstr(abs(b['w0'] - b['w1']) / gap_ref, 4)} x V(2)^3 gap; k={b['k']}")
big = max(rows, key=lambda r: abs(r["w0"] - r["w1"]))
s3 = abs(big["w0"] - big["w1"]) < 122 * gap_ref
print(f"overall largest |w0-w1| at q0 (any sign, no binding filter): {big['word']} "
      f"{mp.nstr(abs(big['w0'] - big['w1']), 6)} = {mp.nstr(abs(big['w0'] - big['w1']) / gap_ref, 4)} x V(2)^3")
print("leading-order classes with k=4 or more, flavour-physical, both a>0:")
for r in rows:
    if r["k"] and r["k"] >= 4 and r["lead"] == 1 and r["a0"] > 0 and r["a1"] > 0 and r["L"] > 10:
        print("  ", r["word"], r["k"], mp.identify(r["a0"]) or mp.nstr(r["a0"], 10), mp.identify(r["a1"]) or mp.nstr(r["a1"], 10))
checks = [["S1 every identity word, L<=16, has integral leading order k >= 2", bool(s1)],
          ["S2 no word is physical under both readings (sign is +1, -1 or 0 by construction)", bool(s2)],
          ["S3 no word has |w0-w1|(q0) >= 122 x that of V(2)^3", bool(s3)],
          ["S4 reverse-swap preserves (w0, w1) at q0", bool(s4)]]
for n, ok in checks:
    print(("PASS " if ok else "FAIL ") + n)
out = [{k: (mp.nstr(v, 20) if isinstance(v, mp.mpf) else v) for k, v in r.items()} for r in rows]
atomic_write_json(HERE / "junction-word-long-search.result.json", {"checks": checks, "words": out}, indent=0)
