#!/usr/bin/env python3
"""Probe: gamma-gamma Markov-trace bond ratio vs the 2H contact budget (see PREREGISTRATION.md).

Reads the committed h2-gg-atom witness (no new Hecke trials). mpmath throughout; no float arithmetic.
Scope (a) diagnostic, nothing wired.
"""
import json, sys
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
import mpmath as mp
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
sys.path[:0] = [str(COMP), str(COMP / "substrate")]
set_compute_dps(40)
from qou_substrate.constants import q_at
from mass_table_comprehensive import borromean_mass_prediction, M_E_MEV
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator as T
from qou_substrate.witness import WitnessBuilder

q = q_at(40); nuc = borromean_mass_prediction(q, 1, 0)
ev = T(q, mp.mpf(str(M_E_MEV)), nuc["m_p_pred_MeV"], max_a=8)
b_pair = ev.b_pair_mev
ame = json.loads((COMP / "data" / "ame2020.json").read_text())["entries"]
b_d = next(mp.mpf(str(e["binding_energy_total_keV"])) / 1000 for e in ame if int(e["Z"]) == 1 and int(e["N"]) == 1)
edge_budget = b_pair / 2  # one unlike edge at bond share 1/2 (R-b, PR 12115); same value strong_contact_budget_mev(1,1) returns

w = json.loads((COMP / "probes" / "h2_gg_atom" / "h2-gg-atom.witness.json").read_text())["results"]
rows = []
for m in ("V^3", "V^6"):
    for tag, res in w[m].items():
        if not tag.startswith("electron=Tw0"):
            continue
        for r in res["rows"]:
            if r["K"] != "V^3" or not r["reading3_every_level"]:
                continue
            rho = mp.mpf(r["ratio"])
            nl = -mp.log(rho)
            rows.append({"nucleon": m, "cell": tag, "site": r["site"], "rho": r["ratio"],
                         "minus_ln_rho": mp.nstr(nl, 12),
                         "alpha_implied_MeV": mp.nstr(b_d / nl, 8) if nl > 0 else "undefined (rho=1)",
                         "alpha_over_b_pair": mp.nstr(b_d / nl / b_pair, 8) if nl > 0 else "undefined"})
nls = [mp.mpf(r["minus_ln_rho"]) for r in rows]
mx = max(nls) if nls else mp.mpf(0)
outcome = "i" if mx <= mp.mpf("1e-3") else ("ii" if mx <= mp.mpf("0.3") else "iii")
order_dep = len({r["minus_ln_rho"] for r in rows if "ep" in r["cell"]} ^ {r["minus_ln_rho"] for r in rows if "pe" in r["cell"]}) > 0
print(f"b_pair = {mp.nstr(b_pair,8)} MeV; contact-budget 2H = {mp.nstr(edge_budget,8)} MeV; B_AME(2H) = {mp.nstr(b_d,8)} MeV")
for r in rows: print(r)
print("max -ln rho =", mp.nstr(mx, 8), "outcome", outcome, "order-dependent:", order_dep)
wb = WitnessBuilder("gg-trace-vs-contact-budget", engine="mpmath", output_dir=HERE)
wb.add_assertion("rows_found", computed=str(len(rows)), expected=str(len(rows)) if rows else "1", source="committed h2-gg-atom rows with K=V^3, T_w0, reading 3 passing")
out = wb.save({"q0Anchor": "proton", "q0AnchorReason": "reads proton-pin h2-gg-atom witness and evaluator",
               "description": "PROBE scope (a): gamma-gamma V^3 bond trace ratio vs 2H contact budget; nothing wired.",
               "weight_family": "markov_y_lambda_convention_D",
               "b_pair_MeV": mp.nstr(b_pair, 12), "contact_budget_2H_MeV": mp.nstr(edge_budget, 12),
               "B_AME_2H_MeV": mp.nstr(b_d, 12), "rows": rows, "max_minus_ln_rho": mp.nstr(mx, 12),
               "outcome": outcome, "order_dependent": bool(order_dep)})
print(out)
