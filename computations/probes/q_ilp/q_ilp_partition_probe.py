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

    # P6: Markov-trace (convention D, SU(2) hook-content) weight, exact at q0
    def comb(n: int, k: int) -> int:
        if k < 0 or k > n:
            return 0
        k = min(k, n - k)
        num, den = 1, 1
        for i in range(1, k + 1):
            num *= n - k + i
            den *= i
        return num // den
    def qi(m, q):
        return (q ** m - q ** (-m)) / (q - 1 / q)
    def ylam(lam, q):
        v = fmpq(1)
        for i, row in enumerate(lam):
            for j in range(row):
                arm = row - j - 1
                leg = sum(1 for r in lam[i + 1:] if r > j)
                v *= qi(2 + j - i, q) / qi(arm + leg + 1, q)
        return v
    fl = {lam: comb(9, len(lam) > 1 and lam[1] or 0) - (comb(9, lam[1] - 1) if len(lam) > 1 else 0)
          for lam in B.BLOCKS}
    raw = {lam: ylam(lam, Q0) for lam in B.BLOCKS}
    norm = sum(raw[l] * fl[l] for l in B.BLOCKS)
    y = {l: raw[l] / norm for l in B.BLOCKS}
    w = {s: sum(y[l] * polys[s][i].ev(Q0) for i, l in enumerate(B.BLOCKS)) for s in feas}
    w_pos = all(w[s] > 0 for s in feas)
    Zw = sum((w[s] * Q0 ** (-cost[s]) for s in feas), fmpq(0))
    share_w = sum((w[s] * Q0 ** (-cost[s]) for s in feas if cost[s] == cmin), fmpq(0)) / Zw
    lev_w = {}
    for s in feas:
        lev_w[cost[s]] = lev_w.get(cost[s], fmpq(0)) + w[s] * Q0 ** (-cost[s])

    # P7: Z-averages (probe B) of tr_D and cost, weight 1 and trace weight
    def zavg(weight):
        W = {s: weight(s) * Q0 ** (-cost[s]) for s in feas}
        tot = sum(W.values(), fmpq(0))
        res = {}
        for name, O in (("trD", lambda s: w[s]), ("cost", lambda s: fmpq(cost[s]))):
            m1 = sum((W[s] * O(s) for s in feas), fmpq(0)) / tot
            m2 = sum((W[s] * O(s) ** 2 for s in feas), fmpq(0)) / tot
            res[name] = (m1, m2 - m1 ** 2)
        return res
    avg1 = zavg(lambda s: fmpq(1))
    avgw = zavg(lambda s: w[s])
    opt_tr = [w[tuple(s)] for s in ilp_opt]

    def f(x, d=6):
        return arb(x.p) / arb(x.q) if isinstance(x, fmpq) else x
    out = {
        "n_states": len(states), "n_feasible_q0": len(feas), "n_feasible_germ": len(feas_germ),
        "feasible_states": sorted(list(x) for x in feas),
        "N_by_cost": {str(c): N[c] for c in sorted(N)},
        "ilp_cost": cmin, "ilp_optima": ilp_opt,
        "P1_leading_term_is_ilp": P1,
        "P2_share_of_ilp_optimum_at_q0": f(share).mid().str(12), "P2_prediction_share_lt_half": P2_pred,
        "P3_modal_cost_at_q0": cstar, "P3_prediction_modal_gt_ilp": P3_pred,
        "P3_term_shares": {str(c): (f(terms[c] / Z0)).mid().str(6) for c in sorted(terms)},
        "P4_q_dom": q_dom.mid().str(20) if q_dom is not None else None,
        "P4_q_dom_below_q0": P4_qdom_below_q0,
        "P5_feasible_set_same_under_germ": P5,
        "P6_all_weights_positive": w_pos,
        "P6_share_of_ilp_optimum_weighted": f(share_w).mid().str(12),
        "P6_prediction_share_lt_half": share_w < fmpq(1, 2),
        "P6_level_shares_weighted": {str(c): f(lev_w[c] / Zw).mid().str(6) for c in sorted(lev_w)},
        "P6_weights_min_max": [f(min(w.values())).mid().str(8), f(max(w.values())).mid().str(8)],
        "P7_trD_at_ilp_optima": [f(x).mid().str(10) for x in opt_tr],
        "P7_weight1": {k: {"mean": f(v[0]).mid().str(10), "spread": f(v[1]).sqrt().mid().str(10)} for k, v in avg1.items()},
        "P7_traceweight": {k: {"mean": f(v[0]).mid().str(10), "spread": f(v[1]).sqrt().mid().str(10)} for k, v in avgw.items()},
        "P7_prediction_cost_mean_gt_ilp_plus_spread": bool(f(avg1["cost"][0] - cmin) > f(avg1["cost"][1]).sqrt()),
        "Z_times_q^cmax_coeffs_desc_cost": coeffs,
        "seconds": round(time.time() - t0, 1),
    }
    out["q0Anchor"] = "proton"
    out["q0AnchorReason"] = "feasibility and weights at photon_pair_chain_hadic_probe.Q0, built from q_parameter.Q_50_DIGIT_STR (proton pin)"
    out.setdefault("scriptFile", Path(__file__).name)
    for _anc in Path(__file__).resolve().parents:
        if (_anc / "tools" / "qou-substrate" / "python").is_dir():
            if str(_anc / "tools" / "qou-substrate" / "python") not in sys.path:
                sys.path.insert(0, str(_anc / "tools" / "qou-substrate" / "python"))
            break
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(out, script_path=__file__, engine="python-flint", q0_anchor="proton")
    print(json.dumps(out, indent=1))
    (_HERE / "q_ilp_partition_probe.witness.json").write_text(json.dumps(out, indent=1) + "\n")
    assert P1
    return 0


if __name__ == "__main__":
    sys.exit(main())
