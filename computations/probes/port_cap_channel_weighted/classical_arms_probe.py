"""Classical port-cap arms (preregistered in PREREGISTRATION.md, top section): G, LP, ILP, M.

Edge term only, mirror placement (min(Z, N) protons on p_pref), production weights b_pair (unlike) and
b_pair * w_like_ratio (like). HiGHS (scipy) proposes the LP / ILP primals and the LP duals in float; every
reported value is certified exactly: primals must be half-integral and feasible as rationals, and the LP
duals are snapped to half-integer combinations (m a + n b)/2 of the two weights a = b_pair, b = b_like and
checked dual-feasible at 50 dps with the duality gap equal to zero. A row that fails is reported uncertified.
"""
from __future__ import annotations

import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp
import numpy as np
from scipy.optimize import linprog, milp, LinearConstraint, Bounds

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
sys.path.insert(0, str(HERE.parents[1] / "substrate"))  # q_parameter, codata_constants moved here
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV, M_P_MEV_VALIDATION as M_P_MEV  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from ame_2020_binding_energies import _binding_mev_exact  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
NUCLIDES = [("He4", 2, 2), ("C12", 6, 6), ("O16", 8, 8), ("Ca40", 20, 20), ("Fe56", 26, 30),
            ("Sn120", 50, 70), ("Pb208", 82, 126), ("U238", 92, 146), ("C13", 6, 7), ("N13", 7, 6)]
CAP = 3


def halves(x):
    return Fraction(round(float(x) * 2), 2)


def certify_lp(edges, kinds, A, a, b, res):
    """kinds[e] True = unlike (weight a). Return certified (value_mpf, X_unlike, X_like) or None."""
    x = [halves(v) for v in res.x]
    if any(v < 0 or v > 1 for v in x):
        return None
    load = [Fraction(0)] * A
    for (u, v), xe in zip(edges, x):
        load[u] += xe
        load[v] += xe
    if any(l > CAP for l in load):
        return None
    xu = sum(xe for xe, k in zip(x, kinds) if k)
    xl = sum(xe for xe, k in zip(x, kinds) if not k)
    primal = a * mp.mpf(xu.numerator) / xu.denominator + b * mp.mpf(xl.numerator) / xl.denominator
    # duals: linprog minimises -w.x; ineqlin marginals are <= 0 for the vertex rows
    y_f = -res.ineqlin.marginals          # vertex prices
    z_f = -res.upper.marginals            # edge upper-bound prices
    cands = {}
    for m in range(-4, 5):
        for n in range(-4, 5):
            cands[(m, n)] = (m * a + n * b) / 2
    def snap(val):
        best = min(cands, key=lambda k: abs(cands[k] - mp.mpf(float(val))))
        return best
    ys = [snap(v) for v in y_f]
    zs = [snap(v) for v in z_f]
    tol = mp.mpf(10) ** -40
    for i, (u, v) in enumerate(edges):
        w = a if kinds[i] else b
        if cands[ys[u]] + cands[ys[v]] + cands[zs[i]] < w - tol:
            return None
    if any(cands[k] < -tol for k in ys + zs):
        return None
    dual = CAP * mp.fsum(cands[k] for k in ys) + mp.fsum(cands[k] for k in zs)
    if abs(dual - primal) > tol:
        return None
    active = [i for i, k in enumerate(ys) if cands[k] > tol]
    return primal, xu, xl, len(active)


def main():
    q = q_at(60)
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), mp.mpf(str(M_P_MEV)), max_a=240)
    a = ev.b_pair_mev
    b = a * ev.w_like_ratio
    print("b_pair", mp.nstr(a, 12), "w_like_ratio", mp.nstr(ev.w_like_ratio, 12))
    rows = []
    for name, Z, N in NUCLIDES:
        A = Z + N
        comp = ev.complex_for_a(A)
        pp, npf = comp["p_pref"], comp["n_pref"]
        zl = min(Z, N)
        is_p = [False] * A
        for idx in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]):
            is_p[idx] = True
        ecaps = comp["edge_caps"]
        edges = [(u, v) for u, v, _c in ecaps]
        kinds = [is_p[u] != is_p[v] for u, v in edges]
        wts = [a if k else b for k in kinds]
        deg = [0] * A
        for u, v in edges:
            deg[u] += 1; deg[v] += 1
        capv = [min(mp.mpf(1), mp.mpf(CAP) / max(1, deg[i])) for i in range(A)]
        G = mp.fsum(w * c for w, (_u, _v, c) in zip(wts, ecaps))
        M = mp.fsum(w * min(capv[u], capv[v]) for w, (u, v) in zip(wts, edges))
        Amat = np.zeros((A, len(edges)))
        for i, (u, v) in enumerate(edges):
            Amat[u, i] = 1; Amat[v, i] = 1
        c = -np.array([float(w) for w in wts])   # float only to propose candidates
        res = linprog(c, A_ub=Amat, b_ub=np.full(A, CAP), bounds=[(0, 1)] * len(edges), method="highs")
        cert = certify_lp(edges, kinds, A, a, b, res)
        ilp = milp(c, constraints=LinearConstraint(Amat, -np.inf, CAP), integrality=np.ones(len(edges)),
                   bounds=Bounds(0, 1))
        xi = [Fraction(round(v)) for v in ilp.x]
        load = [0] * A
        for (u, v), xe in zip(edges, xi):
            load[u] += xe; load[v] += xe
        ilp_ok = all(l <= CAP for l in load)
        ILP = mp.fsum(w for w, xe in zip(wts, xi) if xe == 1) if ilp_ok else None
        LP = cert[0] if cert else None
        base = ev.evaluate(Z, N)["b_pred_belt_occ_MeV"]
        ame = mp.mpf(str(_binding_mev_exact(Z, A)))
        row = {"nuclide": name, "Z": Z, "N": N, "edges": len(edges),
               "G": mp.nstr(G, 15), "M": mp.nstr(M, 15),
               "LP": mp.nstr(LP, 15) if LP is not None else "uncertified",
               "ILP": mp.nstr(ILP, 15) if ILP is not None else "infeasible-candidate",
               "LP_active_vertices": cert[3] if cert else None,
               "production_B": mp.nstr(base, 12), "AME_B": mp.nstr(ame, 12)}
        for arm, val in (("LP", LP), ("ILP", ILP), ("M", M)):
            if val is not None:
                nb = base + val - G
                row[f"B_with_{arm}"] = mp.nstr(nb, 12)
                row[f"err_{arm}_pct"] = mp.nstr(100 * (nb / ame - 1), 6)
        row["err_production_pct"] = mp.nstr(100 * (base / ame - 1), 6)
        rows.append(row)
        print(name, "G", mp.nstr(G, 8), "LP", row["LP"][:10], "ILP", row["ILP"][:10], "M", mp.nstr(M, 8),
              "| err prod", row["err_production_pct"], "LP", row.get("err_LP_pct"), "ILP", row.get("err_ILP_pct"),
              "M", row.get("err_M_pct"), flush=True)
    out = {"prereg": "PREREGISTRATION.md (top: arms G/LP/ILP/M)", "b_pair_MeV": mp.nstr(a, 20),
           "w_like_ratio": mp.nstr(ev.w_like_ratio, 20), "placement": "mirror min(Z,N) on p_pref",
           "rows": rows}
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at q_at(60), the proton default"})
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(out, script_path=__file__, engine=out.get("engine") or "python")
    (HERE / "classical-arms.witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
