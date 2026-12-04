"""q-ILP: the reading-3 ILP as the crystal limit of a q-partition function.

Preregistration: computations/probes/q_ilp/PREREGISTRATION.md (committed before this ran).
Owner (2026-12-04): "should ILP be q-ILPs somehow? using correct metrics".

Same states, constraints and cost as photon_pair_chain_hadic_probe.py. Builds
Z(q) = sum_{feasible s} q^(-cost(s)) exactly in Z[q, q^-1] and checks P1-P5.
No float in any check: exact fmpq, fmpz_poly; arb balls only for root isolation.
Mathematics only; model units.
"""
from __future__ import annotations

import json
import sys
import time
from itertools import product
from pathlib import Path

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE.parent))

import photon_pair_chain_hadic_probe as B  # noqa: E402
from flint import arb, ctx, fmpq, fmpz_poly  # noqa: E402


def build():
    Bp = {}
    for a, b, c in product(range(3), repeat=3):
        for m in product(B.MS, repeat=2):
            w = B.Vw(0) * a + B.Vw(3) * b + B.Vw(6) * c + B.bondw(0) * m[0] + B.bondw(1) * m[1]
            for k in range(5):
                Bp[(B.BLOCKS[k], a, b, c) + m] = B.char(9, k, w)
    X = B.L(fmpz_poly([1, 0, -2, 0, 1]), 2)
    ONE, ZERO = B.ONE, B.ZERO

    def coeffs(k):
        A, Bc, C = ONE, ZERO, ZERO
        for _ in range(k):
            A, Bc, C = C, A + X * C, Bc - X * C
        return A, Bc, C
    CO = {k: coeffs(k) for k in range(7)}

    def cheb2(k):
        A, Bc, C = CO[k]
        return 2 * A + Bc * (-(ONE + X)) + C * ((ONE + X) * (ONE + X) - 2)
    states = [(k0, k1, k2, m0, m1) for k0, k1, k2 in product(B.KS, repeat=3)
              for m0, m1 in product(B.MS, repeat=2)]
    polys = {}
    for s in states:
        a3 = [CO[ki] for ki in s[:3]]
        row = []
        for lam in B.BLOCKS:
            P = ZERO
            for i, j, l in product(range(3), repeat=3):
                P = P + a3[0][i] * a3[1][j] * a3[2][l] * Bp[(lam, i, j, l) + s[3:]]
            row.append(P)
        polys[s] = row + [cheb2(ki) for ki in s[:3]]
    cost = {s: 2 * sum(s[:3]) + 4 * sum(s[3:]) for s in states}
    return states, polys, cost


def sgn(v):
    return (v > 0) - (v < 0)


def main() -> int:
    t0 = time.time()
    ctx.prec = 300
    Q0 = B.Q0
    states, polys, cost = build()
    feas = [s for s in states if all(sgn(P.ev(Q0)) >= 0 for P in polys[s])]
    # germ feasibility (q -> 1+ leading (q-1)-adic sign), the existing probe's third reading
    def germ_sign(P):
        p, _ = P.norm()
        t = fmpz_poly([1, 1]); acc = fmpz_poly([]); pw = fmpz_poly([1])
        for c in p.coeffs():
            acc += int(c) * pw; pw *= t
        cs = [int(c) for c in acc.coeffs()]
        return sgn(next((c for c in cs if c), 0))
    feas_germ = [s for s in states if all(germ_sign(P) >= 0 for P in polys[s])]

    N = {}
    for s in feas:
        N[cost[s]] = N.get(cost[s], 0) + 1
    cmin, cmax = min(N), max(N)
    # Z(q) * q^cmax as an integer polynomial in q: sum N(c) q^(cmax - c)
    Zp = fmpz_poly([0] * (cmax - cmin + 1))
    coeffs = [0] * (cmax - cmin + 1)
    for c, n in N.items():
        coeffs[cmax - c] = n
    Zp = fmpz_poly(coeffs)

    def Zev(q):
        return fmpq(sum(n * q ** (-c) for c, n in N.items()))
    # P1: leading exponent (q -> infinity) is -cmin, coefficient = number of ILP optima
    lead_deg = Zp.degree() - cmax
    ilp_opt = sorted(list(s) for s in feas if cost[s] == cmin)
    P1 = (lead_deg == -cmin and N[cmin] == len(ilp_opt))
    # P2: share of the optimum at q0
    Z0 = Zev(Q0)
    share = fmpq(N[cmin]) * Q0 ** (-cmin) / Z0
    P2_pred = share < fmpq(1, 2)
    # P3: modal level
    terms = {c: fmpq(n) * Q0 ** (-c) for c, n in N.items()}
    cstar = max(terms, key=lambda c: terms[c])
    P3_pred = cstar > cmin
    # P4: least q > 1 with share >= 1/2 : 2 N(cmin) q^(-cmin) - Z(q) >= 0
    # times q^cmax: D(q) = N(cmin) q^(cmax-cmin) - sum_{c != cmin} N(c) q^(cmax-c)
    dco = [-x for x in coeffs]
    dco[cmax - cmin] = N[cmin]
    D = fmpz_poly(dco)
    roots = sorted((r[0].real for r in D.complex_roots()
                    if r[0].imag.contains(0) and r[0].real > 1), key=lambda r: r.mid())
    q_dom = roots[-1] if roots else None   # D -> +inf; last real root > 1 is the threshold
    q0b = arb(Q0.p) / arb(Q0.q)
    P4_qdom_below_q0 = (q_dom is not None and q_dom < q0b)
    # P5: same feasible set under the germ reading
    P5 = sorted(feas) == sorted(feas_germ)

    def f(x, d=6):
        return arb(x.p) / arb(x.q) if isinstance(x, fmpq) else x
    out = {
        "n_states": len(states), "n_feasible_q0": len(feas), "n_feasible_germ": len(feas_germ),
        "N_by_cost": {str(c): N[c] for c in sorted(N)},
        "ilp_cost": cmin, "ilp_optima": ilp_opt,
        "P1_leading_term_is_ilp": P1,
        "P2_share_of_ilp_optimum_at_q0": f(share).mid().str(12), "P2_prediction_share_lt_half": P2_pred,
        "P3_modal_cost_at_q0": cstar, "P3_prediction_modal_gt_ilp": P3_pred,
        "P3_term_shares": {str(c): (f(terms[c] / Z0)).mid().str(6) for c in sorted(terms)},
        "P4_q_dom": q_dom.mid().str(20) if q_dom is not None else None,
        "P4_q_dom_below_q0": P4_qdom_below_q0,
        "P5_feasible_set_same_under_germ": P5,
        "Z_times_q^cmax_coeffs_desc_cost": coeffs,
        "seconds": round(time.time() - t0, 1),
    }
    print(json.dumps(out, indent=1))
    (_HERE / "q_ilp_partition_probe.witness.json").write_text(json.dumps(out, indent=1) + "\n")
    assert P1
    return 0


if __name__ == "__main__":
    sys.exit(main())
