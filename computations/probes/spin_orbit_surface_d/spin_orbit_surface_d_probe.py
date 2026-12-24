#!/usr/bin/env python3
"""Hard-wall (Dirichlet) ball levels plus corpus spin-orbit C, closure test. Preregistered
in PREREGISTRATION.md. mpmath mpf only; zeros by mpmath besseljzero."""
from __future__ import annotations
from qou_substrate.witness import _mpf_strict_json_default
import json, sys
from pathlib import Path
from mpmath import mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))
from q_parameter import Q_MP as Q0  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
MAGIC = [2, 8, 20, 28, 50, 82, 126]
H = Q0 - 1


def levels(A, C, lmax=14, nmax=9):
    scale = 2 * mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * mp.cbrt(mp.mpf(A))
    out = []
    for l in range(lmax + 1):
        chans = [(mp.mpf(1) / 2, 2)] if l == 0 else [(l + mp.mpf(1) / 2, 2 * l + 2), (l - mp.mpf(1) / 2, 2 * l)]
        for n in range(1, nmax + 1):
            x = mp.besseljzero(l + mp.mpf(1) / 2, n)
            e0 = x ** 2 / scale
            for j, d in chans:
                ls = (j * (j + 1) - l * (l + 1) - mp.mpf(3) / 4) / 2
                out.append((e0 + C * ls, d))
    out.sort(key=lambda t: t[0])
    return out


def score(lv, cmax=184):
    cum, gaps = 0, []
    for i, (e, d) in enumerate(lv[:-1]):
        cum += d
        if cum > cmax:
            break
        gaps.append((lv[i + 1][0] - e, cum))
    top = sorted(gaps, key=lambda g: -g[0])[:7]
    cl = sorted(c for _, c in top)
    return len(set(cl) & set(MAGIC)), cl


def main():
    res = {}
    for A in (40, 100, 208):
        for name, C in (("0", mp.mpf(0)), ("-(q-1)", -H), ("-(q-1)/2", -H / 2)):
            h, cl = score(levels(A, C))
            res[f"A={A}, C={name}"] = dict(hits=h, closures=cl)
    print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
    (HERE / "result.json").write_text(json.dumps(res, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
