#!/usr/bin/env python3
"""Hunt round 2: orbit-orbit fixed by the u_q(3) oscillator at q0, spin-orbit C scanned exactly.

Preregistered in PREREGISTRATION.md (same folder) before the first run.

    exact:  e = [N] q0^(N+1) - q0 (q0 - 1/q0)/[2] [l][l+1] + C ls
    linear: e = N + tau (N(N+1) - l(l+1)) + C ls,   tau = ln q0

Each level is a0 + ls*C with a0 a 55-digit rational fixed from q0, so the order and the gaps
are piecewise linear in C with rational breakpoints. Every open interval between breakpoints
and every breakpoint in [-1, 0) is tested with the 7-largest-gaps criterion at cut-offs 140,
168, 184. auditOnly; nothing wired; no measured value.
"""
from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import sys
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp

HERE = Path(__file__).resolve().parent
_root = next(p for p in HERE.parents if (p / "computations").is_dir())
sys.path.insert(0, str(_root / "tools/qou-substrate/python"))
sys.path.insert(0, str(_root / "computations" / "substrate"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

NMAX = 8
LADDER = [2, 8, 20, 28, 50, 82, 126]
CUTOFFS = (140, 168, 184)
CMIN = F(-1)


def qint(n, q):
    return (q ** n - q ** (-n)) / (q - 1 / q)


def level_list(q, form):
    tau = mp.log(q)
    out = []
    for N in range(NMAX + 1):
        for l in range(N, -1, -2):
            if form == "exact":
                a0 = qint(N, q) * q ** (N + 1) - q * (q - 1 / q) / qint(2, q) * qint(l, q) * qint(l + 1, q)
            else:
                a0 = N + tau * (N * (N + 1) - l * (l + 1))
            a0 = F(mp.nstr(a0, 55))
            for twoj in ((2 * l + 1, 2 * l - 1) if l > 0 else (1,)):
                ls = F(l, 2) if twoj == 2 * l + 1 else F(-(l + 1), 2)
                out.append((a0, ls, twoj + 1))
    return out


def gap_test(lv, C, cap):
    es = {}
    for a0, ls, deg in lv:
        e = a0 + ls * C
        es[e] = es.get(e, 0) + deg
    order = sorted(es)
    cum, gaps = 0, []
    for i in range(len(order) - 1):
        cum += es[order[i]]
        if cum > cap:
            break
        gaps.append((order[i + 1] - order[i], cum))
    gaps.sort(key=lambda g: -g[0])
    top = sorted(c for _, c in gaps[:7])
    ok = top == LADDER and len(gaps) > 7 and gaps[6][0] > gaps[7][0]
    return ok, len(set(top) & set(LADDER)), top


def scan(lv, cap):
    lines = [(a0, ls) for a0, ls, _ in lv]
    bps = set()
    for i in range(len(lines)):
        for j in range(i + 1, len(lines)):
            (a, s), (b, t) = lines[i], lines[j]
            if s != t:
                c = (b - a) / (s - t)
                if CMIN <= c < 0:
                    bps.add(c)
    diffs = list({(lines[j][0] - lines[i][0], lines[j][1] - lines[i][1])
                  for i in range(len(lines)) for j in range(len(lines)) if i != j})
    for u in range(len(diffs)):
        p0, p1 = diffs[u]
        for v in range(u + 1, len(diffs)):
            q0_, q1 = diffs[v]
            if p1 != q1:
                c = (q0_ - p0) / (p1 - q1)
                if CMIN <= c < 0:
                    bps.add(c)
    pts = sorted(bps)
    tests, prev = [], CMIN
    for b in pts + [F(0)]:
        tests.append((prev + b) / 2)
        if b < 0:
            tests.append(b)
        prev = b
    tests = [CMIN] + tests
    runs, run, best = [], None, (-1, None, None)
    for c in tests:
        ok, hits, top = gap_test(lv, c, cap)
        if hits > best[0]:
            best = (hits, c, top)
        if ok:
            run = [c, c] if run is None else [run[0], c]
        elif run is not None:
            runs.append(run)
            run = None
    if run is not None:
        runs.append(run)
    return {"n_breakpoints": len(pts), "runs": [[str(a), str(b)] for a, b in runs],
            "best_hits": best[0], "best_C": str(best[1]), "best_top7": best[2]}


def main():
    set_compute_dps()
    q = mp.mpf(Q_50_DIGIT_STR)
    wb = WitnessBuilder("so-source-hunt-r2", engine="python", output_dir=HERE)
    wb.set_description(
        "Hunt round 2: orbit-orbit term from the u_q(3) > so_q(3) oscillator at q0 (exact and "
        "first-order forms), spin-orbit C scanned exactly over [-1, 0) with rational "
        "breakpoints; 7-largest-gaps criterion at cut-offs 140, 168, 184. Preregistered. "
        "auditOnly; nothing wired; no measured value.")
    wb.set_content_block("conj:magic-numbers-from-q")
    wb.add_parameter("q0", Q_50_DIGIT_STR)
    res = {}
    for form in ("exact", "linear"):
        lv = level_list(q, form)
        for cap in CUTOFFS:
            r = scan(lv, cap)
            res[f"{form}_{cap}"] = r
            print(f"{form:6s} cap {cap}: breakpoints {r['n_breakpoints']}, 7/7 runs "
                  f"{[[f'{float(F(a)):.6f}', f'{float(F(b)):.6f}'] for a, b in r['runs']]}, "
                  f"best {r['best_hits']} at C={float(F(r['best_C'])):.6f} {r['best_top7']}")
    wb.add_data("scans", res)
    p13 = all(not v["runs"] for v in res.values())
    p14 = all(res[f"exact_{c}"]["best_hits"] <= 5 for c in CUTOFFS)
    preds = {"P13_no_C_gives_7_of_7": p13, "P14_exact_best_at_most_5": p14}
    wb.add_data("preregistered_predictions", preds)
    print("predictions:", preds)
    wb.add_assertion("scans_completed", computed=str(len(res)), expected="6", tolerance=0,
                     source="2 forms x 3 cut-offs")
    wb.save()


if __name__ == "__main__":
    main()
