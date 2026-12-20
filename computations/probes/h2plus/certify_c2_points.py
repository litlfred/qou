#!/usr/bin/env python3
"""C2 (points) of the certified H2+ chain (issue 14736): proved intervals for U(R) on a rational grid.

Exact rational arithmetic (certified_separated.py). Resumable: appends one JSON line per point to
c2-points.jsonl and skips points already there. Run with --budget SECONDS to stop cleanly.

Grid (a0): [2/5, 1] step 1/200; [1, 4] step 1/1000; [4, 8] step 1/100; [8, 40] step 1/2.
Starting bracket: p* in (R/2, R) because -2 < E_el < -1/2 (E_el >= -2: each half-kinetic
-(1/4)Lap - 1/r_i is a hydrogen problem with ground energy -1; E_el < -1/2 is the variational
1s-atom trial); continuation from the previous point is tried first and verified like any bracket.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from fractions import Fraction as F
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from certified_separated import f_sign  # noqa: E402

OUT = HERE / "c2-points.jsonl"
TARGET = F(1, 10 ** 12)          # width of the p bracket at which a point is final
DYAD = 2 ** 46                   # trial points are kept short: any rational trial point is a valid test


def short(x):
    """A nearby rational with denominator 2^46 (keeps the exact LDL^T cheap; validity is unaffected)."""
    return F(round(x * DYAD), DYAD)


def grid():
    pts = []
    for lo, hi, den in ((F(2, 5), F(1), 200), (F(1), F(4), 1000), (F(4), F(8), 100), (F(8), F(40), 2)):
        k0, k1 = int(lo * den), int(hi * den)
        pts += [F(k, den) for k in range(k0, k1)]
    pts.append(F(40))
    # refinement (C4): halve the spacing where the bound states live, and tighten [4, 6]
    for lo, hi, den in ((F(6, 5), F(4), 2000), (F(4), F(6), 400)):
        k0, k1 = int(lo * den), int(hi * den)
        pts += [F(k, den) for k in range(k0, k1)]
    return sorted(set(pts))


def n_ang(p):
    return 10 + int(p)


def sign(R, p):
    """Try a few valid radial exponents b and sizes; any one proof suffices."""
    for b in (max(F(1), F(round(F(4, 3) * p * 8), 8)), F(round(2 * p * 8), 8) or F(1), F(3, 2)):
        for n in (11, 13):
            s = f_sign(R, p, b, n, n_ang(p))
            if s:
                return s
    return 0


def certify_point(R, guess):
    lo = hi = None
    if guess is not None:
        a, b = guess
        if sign(R, a) == +1 and sign(R, b) == -1:
            lo, hi = a, b
    if lo is None:
        lo = R / 2
        assert sign(R, lo) == +1, R
        for k in (F(6, 10), F(7, 10), F(8, 10), F(9, 10), F(1)):   # any certified upper end will do
            if sign(R, k * R) == -1:
                hi = k * R
                break
        assert hi is not None, R
    while hi - lo > TARGET:
        m = short((lo + hi) / 2)
        if not lo < m < hi:
            break
        s = sign(R, m)
        if s == +1:
            lo = m
        elif s == -1:
            hi = m
        else:
            break
    return lo, hi


def run_chunk(args):
    pts, budget, t0 = args
    out, hist = [], []
    for R in pts:
        if time.time() - t0 > budget:
            break
        guess = None
        if len(hist) >= 2:
            (R1, m1), (R2, m2) = hist[-2], hist[-1]
            pred = m2 + (m2 - m1) * (R - R2) / (R2 - R1)   # linear extrapolation, then verified
            w = abs(m2 - m1) * (R - R2) / (R2 - R1) / 50 + F(1, 10 ** 9)
            guess = (short(pred - w), short(pred + w))
        try:
            lo, hi = certify_point(R, guess)
        except AssertionError:
            print(f"no certificate at R={R}", flush=True)
            continue
        hist.append((R, (lo + hi) / 2))
        Ulo = -2 * hi * hi / (R * R) + 1 / R
        Uhi = -2 * lo * lo / (R * R) + 1 / R
        row = {"R": f"{R.numerator}/{R.denominator}", "p_lo": f"{lo.numerator}/{lo.denominator}",
               "p_hi": f"{hi.numerator}/{hi.denominator}",
               "U_lo": f"{Ulo.numerator}/{Ulo.denominator}", "U_hi": f"{Uhi.numerator}/{Uhi.denominator}"}
        with OUT.open("a") as fh:          # one line per point, appended at once (resumable)
            fh.write(json.dumps(row) + "\n")
        out.append(row)
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--budget", type=int, default=540)
    ap.add_argument("--workers", type=int, default=4)
    a = ap.parse_args()
    done = set()
    if OUT.exists():
        done = {json.loads(l)["R"] for l in OUT.read_text().splitlines() if l.strip()}
    todo = [R for R in grid() if f"{R.numerator}/{R.denominator}" not in done]
    print(f"{len(done)} done, {len(todo)} to do", flush=True)
    if not todo:
        return
    k = a.workers * 2
    size = -(-len(todo) // k)
    chunks = [todo[i:i + size] for i in range(0, len(todo), size)]   # contiguous, for continuation
    t0 = time.time()
    with Pool(a.workers) as pool:
        for _ in pool.imap_unordered(run_chunk, [(c, a.budget, t0) for c in chunks]):
            pass
    n = len(OUT.read_text().splitlines())
    print(f"now {n} points", flush=True)


if __name__ == "__main__":
    main()
