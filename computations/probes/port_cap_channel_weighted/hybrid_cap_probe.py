"""Addendum F: hybrid 'cap only where coordination is low' (preregistered in PREREGISTRATION.md).

Replaces production's pair term s*sum(w_e), s = 1/2, by sum(x_e w_e):
  F1 (primary):   x_e = 1 if deg(u) <= 3 and deg(v) <= 3, else 1/2.
  F2 (secondary): x_e = max(1/2, x_e^LP), x^LP the certified half-integral LP b-matching optimum (cap 3).
Cells, Coulomb and shell are production's. Evaluator built exactly as mass_table_comprehensive does
(predicted proton mass, max_a=430). Exact (mpmath) arithmetic; HiGHS float only proposes the LP
optimum, which is then certified exactly by classical_arms_probe.certify_lp.
"""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from fractions import Fraction
from pathlib import Path

import mpmath as mp
import numpy as np
from scipy.optimize import linprog

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[1]))
sys.path.insert(0, str(HERE.parents[1] / "substrate"))  # q_parameter, codata_constants moved here
sys.path.insert(0, str(HERE))
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from nuclear_shell_term import ShellTerm  # noqa: E402
from ame_2020_binding_energies import _binding_mev_exact  # noqa: E402
from mass_table_comprehensive import borromean_mass_prediction  # noqa: E402
from classical_arms_probe import NUCLIDES, CAP, certify_lp, halves  # noqa: E402

from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps()
HALF = mp.mpf(1) / 2


def main():
    q = q_at(60)
    m_p = borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    set_compute_dps()
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), m_p, max_a=430)
    shell = ShellTerm(m_p, q)
    a = ev.b_pair_mev
    b = a * ev.w_like_ratio
    rows = []
    for name, Z, N in NUCLIDES:
        A = Z + N
        comp = ev.complex_for_a(A)
        pp, npf = comp["p_pref"], comp["n_pref"]
        zl = min(Z, N)
        is_p = [False] * A
        for idx in (pp[:zl] if zl <= len(pp) else pp + npf[: zl - len(pp)]):
            is_p[idx] = True
        edges = [(u, v) for u, v, _c in comp["edge_caps"]]
        kinds = [is_p[u] != is_p[v] for u, v in edges]
        wts = [a if k else b for k in kinds]
        deg = [0] * A
        for u, v in edges:
            deg[u] += 1
            deg[v] += 1
        pair_prod = HALF * mp.fsum(wts)
        x1 = [mp.mpf(1) if deg[u] <= CAP and deg[v] <= CAP else HALF for u, v in edges]
        pair_f1 = mp.fsum(w * x for w, x in zip(wts, x1))
        Amat = np.zeros((A, len(edges)))
        for i, (u, v) in enumerate(edges):
            Amat[u, i] = 1
            Amat[v, i] = 1
        res = linprog(-np.array([float(w) for w in wts]), A_ub=Amat, b_ub=np.full(A, CAP),
                      bounds=[(0, 1)] * len(edges), method="highs")
        cert = certify_lp(edges, kinds, A, a, b, res)
        if cert is None:
            raise SystemExit(f"{name}: LP optimum not certified")
        xlp = [halves(v) for v in res.x]
        x2 = [max(HALF, mp.mpf(xe.numerator) / xe.denominator) for xe in xlp]
        pair_f2 = mp.fsum(w * x for w, x in zip(wts, x2))
        budget = ev.strong_contact_budget_mev(Z, N)
        E_C = mp.mpf(coulomb_energy_mev(Z, A))
        ame = mp.mpf(str(_binding_mev_exact(Z, A)))
        row = {"nuclide": name, "Z": Z, "N": N, "edges": len(edges),
               "edges_full_F1": sum(1 for x in x1 if x == 1), "AME_B": mp.nstr(ame, 12)}
        for arm, pair in (("prod", pair_prod), ("F1", pair_f1), ("F2", pair_f2)):
            pre = budget - pair_prod + pair - E_C
            post = pre + mp.mpf(shell.delta_b(Z, N, pre))
            row[f"B_{arm}_preshell"] = mp.nstr(pre, 12)
            row[f"B_{arm}"] = mp.nstr(post, 12)
            row[f"err_{arm}_preshell_pct"] = mp.nstr(100 * (pre / ame - 1), 6)
            row[f"err_{arm}_pct"] = mp.nstr(100 * (post / ame - 1), 6)
        rows.append(row)
        print(name, "F1 full edges", row["edges_full_F1"], "| with shell: prod", row["err_prod_pct"],
              "F1", row["err_F1_pct"], "F2", row["err_F2_pct"], "| preshell prod", row["err_prod_preshell_pct"],
              "F1", row["err_F1_preshell_pct"], "F2", row["err_F2_preshell_pct"], flush=True)

    def mean_abs(arm, grp, key):
        vals = [abs(mp.mpf(r[f"err_{arm}{key}_pct"])) for r in rows if grp(r["Z"] + r["N"])]
        return mp.nstr(mp.fsum(vals) / len(vals), 6)
    summary = {}
    for key, label in (("", "with_shell"), ("_preshell", "preshell")):
        for arm in ("prod", "F1", "F2"):
            summary[f"{arm}_{label}"] = {"light_A_le_16": mean_abs(arm, lambda A: A <= 16, key),
                                         "heavy_A_ge_40": mean_abs(arm, lambda A: A >= 40, key)}
    print(json.dumps(summary, indent=1, default=_mpf_strict_json_default))
    out = {"prereg": "PREREGISTRATION.md Addendum F", "b_pair_MeV": mp.nstr(a, 20),
           "w_like_ratio": mp.nstr(ev.w_like_ratio, 20), "m_p_pred_MeV": mp.nstr(m_p, 20),
           "note_F2": "x^LP is the HiGHS-proposed, exactly certified optimum; LP optima need not be unique",
           "rows": rows, "mean_abs_err_pct": summary}
    from qou_substrate.constants import Q_50_DIGIT_STR as _Q0_STAMP  # noqa: E402
    out.update({"q0Anchor": "proton", "q0Value": _Q0_STAMP,
                 "q0AnchorReason": "evaluates at q_at, the proton default"})
    (HERE / "hybrid-cap.witness.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")


if __name__ == "__main__":
    main()
