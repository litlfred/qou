#!/usr/bin/env python3
"""Part B of PREREGISTRATION.md: the one-density + octahedral row with the octahedral weight given by
each candidate rule. Diagnostic only (scope a); nothing is selected by closeness to AME.

(i) per-vertex b*rho^4 (PR 12776), (ii) per-dimension b*rho^2, (iii) Kenyon ladder b*sqrt([3][5]/[7]).
The octahedral term is linear in its weight, so each rule rescales O.oct_term(..., "OV-any") by
w_rule / (b rho^4); the shell term is recomputed on each pre-shell binding.
"""
import importlib.util, json
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("odr", HERE.parent / "octahedral_cells" / "one_density_octahedral_row.py")
R = importlib.util.module_from_spec(spec); spec.loader.exec_module(R)
O, OD, mp = R.O, R.OD, R.mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import WitnessBuilder
from pauli_ladder_conditional import mean, median

def main():
    ev = O.ev
    q = ev.q0
    qn = lambda k: (q**k - q**-k) / (q - 1 / q)
    rho2 = qn(2) * qn(3) / qn(4)
    ratio = {"per_vertex_rho4": mp.mpf(1), "per_dimension_rho2": 1 / rho2,
             "kenyon_ladder": mp.sqrt(qn(3) * qn(5) / qn(7)) / rho2**2}
    mt = json.loads(OD.MASS_TABLE.read_text())["data"]
    m_p = mp.mpf(mt["summary"]["m_p_pred_MeV"])
    shell = OD.ShellAtCell(m_p, OD.Q0, OD.C_FCC)
    rows = {}
    for r in mt["rows"]:
        if r.get("B_pred_MeV") is None or int(r["A"]) < 2: continue
        rows[(int(r["A"]), int(r["Z"]))] = (mp.mpf(r["B_pred_MeV"]), mp.mpf(r["E_C_corpus_MeV"] or 0), mp.mpf(r["B_shell_MeV"] or 0))
    ame = json.loads(OD.AME.read_text(), parse_float=str)["entries"]
    b_ame = {}
    for e in ame:
        z, a = int(e["Z"]), int(e["A"])
        if a >= 2 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None and (a, z) in rows:
            b_ame[(a, z)] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
    keys = sorted(b_ame)
    tabs = {k: {} for k in ratio}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        oct_ = O.oct_term(Z, A - Z, "OV-any"); set_compute_dps(OD.WORK_DPS)
        for name, f in ratio.items():
            pre = b_strong + f * oct_ - ecv
            tabs[name][(A, Z)] = pre + shell.delta_b(Z, A - Z, pre)
        if i % 400 == 0: print("progress", i, len(keys), flush=True)
    out = {"id": "octahedral-weight-rule-rows", "prereg": "PREREGISTRATION.md", "sets": {"binding": len(keys)},
           "w_oct_over_b": {k: mp.nstr(v * rho2**2, 15) for k, v in ratio.items()}, "variants": {}}
    for name, tab in tabs.items():
        errs = [abs(tab[k] - b_ame[k]) / b_ame[k] for k in keys]
        out["variants"][name] = {
            "mean_abs_pct": mp.nstr(mean(errs) * 100, 6), "median_abs_pct": mp.nstr(median(errs) * 100, 6),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(tab[k] - b_ame[k]) for k in keys) / mp.fsum(b_ame[k] for k in keys), 6),
            "signed_mean_pct_by_band": {n: mp.nstr(mean([(tab[k] - b_ame[k]) / b_ame[k] for k in keys if lo <= k[0] <= hi]) * 100, 5)
                                        for n, lo, hi in OD.BANDS}}
        print(name, json.dumps(out["variants"][name]), flush=True)
    wb = WitnessBuilder("octahedral-weight-rule-rows", engine="mpmath", output_dir=HERE)
    wb.add_assertion("per_vertex_reproduces_pr12776", computed=mp.nstr(mp.mpf(out["variants"]["per_vertex_rho4"]["mean_abs_pct"]), 3),
                     expected="7.9", source="one-density-octahedral-row.witness.json V5_plus_octahedra mean (7.90 %)")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "DIAGNOSTIC (scope a): one-density + octahedral row under three octahedral-weight rules; "
                                  "no rule is selected by score; production unchanged.", **out}))
if __name__ == "__main__":
    main()
