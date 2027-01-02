"""sequential_capture_variance_probe.py: the h^6 product-rule defect of same-receiver bonds
is divisible by the generator variance V = 1 + h z - z^2 (exploratory, preregistered in
/mnt/project-files/sequential-capture/preregistration.md, 2026-12-03).

Argument: at z^2 = h z + 1 the Markov trace is the one-dimensional character sigma -> z, so it
is multiplicative and the defect X = atom * free^(|S|-1) - prod single vanishes; X in Q[h, z]
vanishes on both roots z = q, z = -1/q of the monic quadratic, hence V divides X.

Checks (exact over Q[h, z], z free):
  P1  every nonzero X divisible by V           (A = 3 all orders; A = 4 orders ppnn, pnpn)
  P2  Q = X / V: h-order 6, leading coefficient m * free(h=0)^|S|
  P3  at q0 (proton pin), z = z_D: r = X / prod single vs m * V * h^6 for the He-4 routes
No float arithmetic: q0 enters as an exact rational truncation (60 digits) only for P3.
"""
from __future__ import annotations

import itertools
import json
import os
import sys
import time
from decimal import Decimal, localcontext
from fractions import Fraction

import flint


def _fmt_frac(fr: Fraction, spec: str) -> str:
    with localcontext() as ctx:
        ctx.prec = 40
        return format(Decimal(fr.numerator) / Decimal(fr.denominator), spec)

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
_src = open(os.path.join(HERE, "a3_bonds_generic_z_probe.py")).read().split("BOND_SETS =")[0]
_g = {"__name__": "a3_lib", "__file__": os.path.join(HERE, "a3_bonds_generic_z_probe.py")}
exec(_src, _g)
F, H, Z, CTX = _g["F"], _g["H"], _g["Z"], _g["CTX"]
trace, hol, at_h0 = _g["trace"], _g["h_order_and_lead"], _g["at_h0"]
V = 1 + H * Z - Z * Z
T0 = time.time()


def pairs(A):
    return list(itertools.combinations(range(A), 2))


def sets(A):
    P = pairs(A)
    S = {str(list(s)): list(s) for s in itertools.combinations(P, 2)}
    if A == 3:
        S["all"] = P
    else:
        S.update({
            "chain": [(0, 1), (1, 2), (2, 3)],
            "three into 3": [(0, 3), (1, 3), (2, 3)],
            "D+D pairing a": [(0, 2), (1, 3), (0, 1), (2, 3), (1, 2), (0, 3)],
            "D+D pairing b": [(1, 2), (0, 3), (0, 1), (2, 3), (0, 2), (1, 3)],
            "3H+p": [(1, 2), (2, 3), (1, 3), (0, 1), (0, 2), (0, 3)],
            "3He+n": [(0, 1), (1, 2), (0, 2), (2, 3), (1, 3), (0, 3)],
        })
    return S


# q0 as an exact rational (proton pin, 60 significant digits; qou_substrate constants)
def q0_exact():
    try:
        sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python"))
        from qou_substrate.constants import Q_50_DIGIT_STR
        return Fraction(Q_50_DIGIT_STR), "qou_substrate.constants.Q_50_DIGIT_STR"
    except Exception as e:  # pragma: no cover
        raise SystemExit(f"cannot read q0: {e}")


def ev(p, h, z):
    """Exact value of p(h, z) at rationals h, z (flint evaluation; same Fraction as a term sum)."""
    v = p(flint.fmpq(h.numerator, h.denominator), flint.fmpq(z.numerator, z.denominator))
    return Fraction(int(v.p), int(v.q))


def run(A, order, variant, q0=None):
    n = 3 * A - 2
    free = trace(n, F.atom_word(order, [], variant, start=1))
    f0 = at_h0(free)
    single = {b: trace(n, F.atom_word(order, [b], variant, start=1)) for b in pairs(A)}
    rows = []
    for name, S in sets(A).items():
        atom = trace(n, F.atom_word(order, S, variant, start=1))
        P = single[S[0]]
        for b in S[1:]:
            P = P * single[b]
        X = atom * free ** (len(S) - 1) - P
        m = sum(1 for a, b in itertools.combinations(S, 2) if a[1] == b[1])
        row = {"A": A, "order": order, "variant": variant, "set": name, "m": m}
        if X == 0:
            row.update(X_zero=True, P1=None, P2=(m == 0))
        else:
            Qt, r = divmod(X, V)
            k, lead = hol(Qt)
            row.update(X_zero=False, P1=(r == 0), Q_h_order=int(k),
                       P2=(r == 0 and k == 6 and lead == m * f0 ** len(S)))
            if q0 is not None and len(S) == 6:
                h = q0 - 1 / q0
                z = q0 ** 3 / (q0 ** 2 + 1)
                rel = ev(X, h, z) / ev(P, h, z)
                pred = m * ev(V, h, z) * h ** 6
                row.update(r_q0=_fmt_frac(rel, ".6e"), pred_q0=_fmt_frac(pred, ".6e"),
                           ratio=_fmt_frac(rel / pred, ".6f"), P3=(Fraction(1, 2) <= abs(rel / pred) <= 2))
        rows.append(row)
    print(f"[{time.time() - T0:7.1f}s] A={A} {order} {variant}", flush=True)
    return rows


if __name__ == "__main__":
    q0, q0src = q0_exact()
    rows = []
    for order in ["".join(t) for t in itertools.product("pn", repeat=3)]:
        for v in ("over", "under"):
            rows += run(3, order, v)
    for order in ("ppnn", "pnpn"):
        for v in ("over", "under"):
            rows += run(4, order, v, q0)
    nz = [r for r in rows if not r["X_zero"]]
    checks = {
        "P1_divisible": f"{sum(r['P1'] for r in nz)}/{len(nz)}",
        "P2_lead_m": f"{sum(bool(r['P2']) for r in rows)}/{len(rows)}",
        "P3_within_2x": f"{sum(r['P3'] for r in rows if 'P3' in r)}/{sum(1 for r in rows if 'P3' in r)}",
    }
    print(checks)
    for r in rows:
        if "P3" in r:
            print(r["order"], r["variant"], r["set"], r["r_q0"], r["pred_q0"], r["ratio"])
    for r in rows:
        if not r["X_zero"] and not r["P2"]:
            print("MISS", r)
    import sys as _sys_prov; _sys_prov.path.insert(0, os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))); import _path_bridge  # noqa: E402,F401  computations/ + cluster dirs (witness_base is in substrate/)
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    with open(os.path.join(HERE, "sequential-capture-variance.witness.json"), "w") as fh:
        json.dump(_WB_prov.stamp_staleness_metadata({"q0Anchor": "proton", "q0Source": q0src,
                   "description": __doc__.strip(), "engine": "python-flint exact Q[h, z]",
                   "exploratory": True, "checks": checks, "rows": rows}, script_path=__file__, engine=None), fh, indent=1)
