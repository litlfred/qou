#!/usr/bin/env python3
# Copy of computations/probes/octahedral_cells/one_density_octahedral_row.py on branch claude/octahedral-row-tf-edges-1796627664 with the TF-C and TF-CG shifts added (PREREGISTRATION-count.md addendum). Run it from that branch: copy into computations/probes/octahedral_cells/ there.
"""Conditional row: one-density (V5) binding plus the octahedral cell term OV-any (PREREGISTRATION-row.md).

Owner card 2026-12-07 06:46:55Z ("Both, as Conditional rows"). Conditional on OctahedralCellTerm
(QOU/Nuclear/OctahedralCellTerm.lean, no instance) and on the one-density row's classes. Production unchanged.
"""
import importlib.util, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("octp", HERE / "octahedral_cells_probe.py")
O = importlib.util.module_from_spec(spec); spec.loader.exec_module(O)
P, mp = O.P, O.mp
OD = O.OD
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import WitnessBuilder
from pauli_ladder_conditional import mean, median
_orig = P.share
def _kf(te, oe): return mp.mpf(te + oe) / 4
_G = 1 / (P.q + 1 / P.q)
def _share(var, te, oe):
    if var == "TF-C": return P.ZD ** (1 - _kf(te, oe)) * P.half ** _kf(te, oe)
    if var == "TF-CG": return P.q ** (2 - 2 * _kf(te, oe)) * _G
    return _orig(var, te, oe)
P.share = _share

def main():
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
    B5, B5o, B5t, B5c, B5cg = {}, {}, {}, {}, {}
    for i, (A, Z) in enumerate(sorted(keys, key=lambda k: -k[0])):
        bp, ec, bs = rows[(A, Z)]
        b_strong = bp - bs + ec
        ecv = OD.coulomb_site_sum(Z, A); set_compute_dps(OD.WORK_DPS)
        oct_ = O.oct_term(Z, A - Z, "OV-any"); set_compute_dps(OD.WORK_DPS)
        s0 = P.strong(Z, A - Z, "S0"); tf_shift = P.strong(Z, A - Z, "TF") - s0; c_shift = P.strong(Z, A - Z, "TF-C") - s0; cg_shift = P.strong(Z, A - Z, "TF-CG") - s0; set_compute_dps(OD.WORK_DPS)  # PREREGISTRATION-row-tf.md
        for tab, extra in ((B5, mp.mpf(0)), (B5o, oct_), (B5t, oct_ + tf_shift), (B5c, oct_ + c_shift), (B5cg, oct_ + cg_shift)):
            pre = b_strong + extra - ecv
            tab[(A, Z)] = pre + shell.delta_b(Z, A - Z, pre)
        if i % 400 == 0: print("progress", i, len(keys), flush=True)
    out = {"id": "one-density-octahedral-row", "prereg": ["PREREGISTRATION-row.md", "PREREGISTRATION-row-tf.md"], "sets": {"binding": len(keys)},
           "w_oct_MeV": mp.nstr(O.W_OCT["OV-any"], 12), "variants": {}}
    for name, tab in (("V5_one_density", B5), ("V5_plus_octahedra", B5o), ("V5_TF_edges_plus_octahedra", B5t), ("V5_TFC_edges_plus_octahedra", B5c), ("V5_TFCG_edges_plus_octahedra", B5cg)):
        errs = [abs(tab[k] - b_ame[k]) / b_ame[k] for k in keys]
        out["variants"][name] = {
            "mean_abs_pct": mp.nstr(mean(errs) * 100, 6), "median_abs_pct": mp.nstr(median(errs) * 100, 6),
            "weighted_abs_pct": mp.nstr(100 * mp.fsum(abs(tab[k] - b_ame[k]) for k in keys) / mp.fsum(b_ame[k] for k in keys), 6),
            "signed_mean_pct_by_band": {n: mp.nstr(mean([(tab[k] - b_ame[k]) / b_ame[k] for k in keys if lo <= k[0] <= hi]) * 100, 5)
                                        for n, lo, hi in OD.BANDS}}
        print(name, json.dumps(out["variants"][name]), flush=True)
    return
    wb = WitnessBuilder("one-density-octahedral-row", engine="mpmath", output_dir=HERE)
    wb.add_assertion("v5_reproduced", computed=mp.nstr(mp.mpf(out["variants"]["V5_one_density"]["mean_abs_pct"]), 4), expected="16.16",
                     source="one-density-three-radii.witness.json V5 production-row mean (16.16 %)")
    print(wb.save({"q0Anchor": "proton", "q0AnchorReason": "evaluator proton pin", "weight_family": "markov_y_lambda_convention_D",
                   "description": "CONDITIONAL ROWS: one-density (V5) binding + octahedral cell term b rho^4 on every complete octahedron, "
                                  "with production edges (V5_plus_octahedra) and with TF edges (V5_TF_edges_plus_octahedra, "
                                  "PREREGISTRATION-row-tf.md); conditional on OctahedralCellTerm, EdgeShareLogAffineInClosure (TF row) "
                                  "and OneDensity, no instance; production unchanged.",
                   **out}))
if __name__ == "__main__":
    main()
