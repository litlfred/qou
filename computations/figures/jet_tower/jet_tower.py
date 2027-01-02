#!/usr/bin/env python3
"""Exact mirror of simulators/jet_tower.html (fig:jet-tower).

prop:q-exponential-taylor: [n]_q = 1 + q + ... + q^{n-1}, exp_q(t) = sum t^n / [n]_q!, D_q t^n = [n]_q t^{n-1}.
Checked with sympy Rationals at the illustrative q = 3/2 (owner card 2026-12-15):
  * the N-jet j^N = sum_{n<=N} t^n/[n]_q! in R_N = Q[t]/(t^{N+1});
  * pi_N(j^{N+1}) = j^N (each level is a prefix of the next);
  * D_q j^N = j^{N-1} exactly (the flow equation D_q exp_q = exp_q, level by level).

    python3 computations/figures/jet_tower/jet_tower.py              # witness
    python3 computations/figures/jet_tower/jet_tower.py --page D.json # compare
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import sys
from pathlib import Path

import sympy as sp

Q = sp.Rational(3, 2)
TOP = 4
HERE = Path(__file__).resolve().parent
t = sp.symbols("t")


def qint(q, n):
    return sum(q**k for k in range(n))


def coeffs(q, N):
    out, f = [sp.Integer(1)], sp.Integer(1)
    for n in range(1, N + 1):
        f *= qint(q, n)
        out.append(1 / f)
    return out


def jackson(poly, q):
    p = sp.Poly(poly, t)
    return sum(c * qint(q, m[0]) * t ** (m[0] - 1) for m, c in zip(p.monoms(), p.coeffs()) if m[0] > 0)


def main():
    cf = coeffs(Q, TOP)
    jets = [sum(cf[n] * t**n for n in range(N + 1)) for N in range(TOP + 1)]
    for N in range(TOP):
        assert sp.expand(sp.rem(jets[N + 1], t ** (N + 1), t) - jets[N]) == 0
    for N in range(1, TOP + 1):
        assert sp.expand(jackson(jets[N], Q) - jets[N - 1]) == 0
    levels = [{"N": N, "coefficients": [str(c) for c in cf[: N + 1]]} for N in range(TOP, -1, -1)]
    if "--page" in sys.argv:
        page = json.loads(Path(sys.argv[sys.argv.index("--page") + 1]).read_text())
        ok = page["q"] == str(Q) and page["levels"] == levels
        print("page agrees with the exact mirror" if ok else f"differs: {page['levels']} vs {levels}")
        sys.exit(0 if ok else 1)
    w = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "illustrative q = 3/2 only; q0 is not read", "figure": "fig:jet-tower", "generator": "computations/figures/jet_tower/jet_tower.py",
         "q": str(Q), "illustrative": "q = 3/2 is illustrative (owner card 2026-12-15); q0 is not used",
         "checks": {"truncation_prefix": True, "jackson_flow_levelwise": True}, "levels": levels}
    (HERE / "jet-tower.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(w, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; coefficients", [str(c) for c in cf])


if __name__ == "__main__":
    main()
