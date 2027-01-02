#!/usr/bin/env python3
"""Exact mirror of simulators/knot_exceptional_divisor.html (fig:knot-in-exceptional-divisor).

The closed braid beta = sigma_0^n in B_2 (n = 2: the electron word, owner ruling 2026-12-13).
Checked here with sympy, by an independent state sum (no Temperley-Lieb recurrence):
  <closure> = sum_k C(n, k) A^(n - 2k) d^(L(k) - 1),  d = -A^2 - A^-2,
where k crossings take the B-smoothing (cup-cap) and L(0) = 2, L(k) = k loops;
  f = (-A^3)^(-n) <closure>,  V(t) = f at A = t^(-1/4).
Known values: the Hopf link (n = 2) has <> = -A^4 - A^-4 and V = -t^(1/2) - t^(5/2);
the trefoil (n = 3) has V = t + t^3 - t^4. Components: 2 if n is even, else 1; linking number n/2.

    python3 computations/figures/knot_exceptional_divisor/knot_exceptional_divisor.py               # witness
    python3 computations/figures/knot_exceptional_divisor/knot_exceptional_divisor.py --page D.json n  # compare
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

HERE = Path(__file__).resolve().parent
A, t = sp.symbols("A t", positive=True)
d = -A**2 - A**-2


def invariants(n):
    br = sum(sp.binomial(n, k) * A ** (n - 2 * k) * d ** ((2 if k == 0 else k) - 1) for k in range(n + 1))
    br = sp.expand(br)
    f = sp.expand((-A**3) ** (-n) * br)
    V = sp.expand(f.subs(A, t ** sp.Rational(-1, 4)))
    comps = 2 if n % 2 == 0 else 1
    return br, f, V, comps


def lpairs(expr, x, scale=1):
    expr = sp.expand(expr)
    out = {}
    for term in sp.Add.make_args(expr):
        c, m = term.as_coeff_Mul()
        e = 0 if m == 1 else sp.Rational(m.as_base_exp()[1]) if m.as_base_exp()[0] == x else None
        assert e is not None, term
        out[int(e * scale)] = out.get(int(e * scale), 0) + int(c)
    return [[e, str(c)] for e, c in sorted(out.items()) if c]


def record(n):
    br, f, V, comps = invariants(n)
    return {"n": n, "components": comps, "writhe": n, "linkingNumber": n // 2 if comps == 2 else None,
            "bracket": lpairs(br, A), "jonesQuarterPowers": lpairs(V, t, 4), "jones": str(V)}


def main():
    br2, _, V2, _ = invariants(2)
    assert sp.expand(br2 - (-A**4 - A**-4)) == 0
    assert sp.expand(V2 - (-t ** sp.Rational(1, 2) - t ** sp.Rational(5, 2))) == 0
    _, _, V3, _ = invariants(3)
    assert sp.expand(V3 - (t + t**3 - t**4)) == 0
    recs = [record(n) for n in range(1, 8)]
    if "--page" in sys.argv:
        i = sys.argv.index("--page")
        page = json.loads(Path(sys.argv[i + 1]).read_text())
        mine = record(int(page["n"]))
        bad = 0
        for k in ("components", "writhe", "linkingNumber", "bracket", "jonesQuarterPowers"):
            if mine[k] != page.get(k):
                print(f"n={page['n']} {k}: {mine[k]} vs {page.get(k)}"); bad += 1
        print("page agrees with the exact mirror" if not bad else f"{bad} differences")
        sys.exit(1 if bad else 0)
    witness = {"$schema": "qou-figure-witness/v1", "q0Anchor": "independent",
         "q0AnchorReason": "exact knot invariants with no q0 value; q0 is not read", "figure": "fig:knot-in-exceptional-divisor",
               "generator": "computations/figures/knot_exceptional_divisor/knot_exceptional_divisor.py",
               "construction": "closure of sigma_0^n in B_2, drawn as the torus link T(2, n) round S_p; base schematic",
               "illustrative": "n = 2 is the electron word (owner ruling 2026-12-13); other n are illustrative",
               "records": recs}
    (HERE / "knot-exceptional-divisor.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(witness, script_path=__file__, engine="sympy", q0_anchor=False), indent=1, ensure_ascii=False) + "\n")
    print("witness written; Hopf link and trefoil values verified")


if __name__ == "__main__":
    main()
