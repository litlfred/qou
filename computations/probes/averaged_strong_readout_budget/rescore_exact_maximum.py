"""Rescore the Addendum-3 ground-state table with the Addendum-4 integer-program values.

Same formula as ground_state_readout.py: B = S - E_C + shell(Z, N, S - E_C), with S replaced by
the best known strong part max(S_swap, S_ip). Where HiGHS hit its time limit that is a lower bound
on the true maximum. Reads ground-state-readout.witness.json and ground-state-exact-maximum.witness.json,
writes ground-state-exact-maximum-rescore.witness.json.

    python3 -u rescore_exact_maximum.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import mp, fmt, set_compute_dps, mtc, coulomb_energy_mev, ShellTerm  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

BANDS = [(17, 56), (57, 150), (151, 300)]


def main():
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)
    m_p = nucleon["m_p_pred_MeV"]
    gs = {(r["Z"], r["N"]): r for r in json.loads((HERE / "ground-state-readout.witness.json").read_text())["rows"]}
    ipw = json.loads((HERE / "ground-state-exact-maximum.witness.json").read_text())
    rows = []
    for r in ipw["rows"]:
        z, n = r["Z"], r["N"]
        s_prod, s_swap, s_ip = (mp.mpf(r[k]) for k in ("S_prod_MeV", "S_swap_MeV", "S_ip_exact_MeV"))
        rows.append({"Z": z, "N": n, "S_prod": s_prod, "S_swap": s_swap, "S_best": max(s_swap, s_ip),
                     "proved": r["highs_status"] == "Optimal", "E_C": mp.mpf(coulomb_energy_mev(z, z + n, shape="derived", cell="q0sq")),
                     "B_AME": mp.mpf(gs[(z, n)]["B_AME_MeV"])})
    st = ShellTerm(m_p, q)
    st.prefetch([(r["Z"], r["N"], r[k] - r["E_C"]) for r in rows for k in ("S_prod", "S_swap", "S_best")])
    for r in rows:
        for k in ("prod", "swap", "best"):
            pre = r["S_" + k] - r["E_C"]
            r["B_" + k] = pre + mp.mpf(st.delta_b(r["Z"], r["N"], pre))
    # Check: the swap arm must reproduce the Addendum-3 witness.
    worst = max(abs(r["B_swap"] - mp.mpf(gs[(r["Z"], r["N"])]["B_gs_MeV"])) for r in rows)
    print(f"check: max |B_swap - Addendum-3 B_gs| = {mp.nstr(worst, 3)} MeV")
    assert worst < mp.mpf("1e-8")
    summary = {}
    for lo, hi in BANDS:
        sel = [r for r in rows if lo <= r["Z"] + r["N"] <= hi]
        band = {"n": len(sel), "n_proved_optimal": sum(r["proved"] for r in sel)}
        for k in ("prod", "swap", "best"):
            rel = [(r["B_" + k] - r["B_AME"]) / r["B_AME"] for r in sel]
            band[k] = {"mean_signed_pct": fmt(100 * sum(rel) / len(rel), 6),
                       "mean_abs_pct": fmt(100 * sum(abs(x) for x in rel) / len(rel), 6)}
        summary[f"{lo}-{hi}"] = band
        print(f"A {lo}-{hi}: n={band['n']} proved={band['n_proved_optimal']} "
              + " ".join(f"{k} {band[k]['mean_abs_pct'][:6]}% ({band[k]['mean_signed_pct'][:6]}%)" for k in ("prod", "swap", "best")))
    out = {"schema": "ground-state-exact-maximum-rescore/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addenda 3-5)",
           "note": "S_best = max(S_swap, S_ip); a lower bound on the true maximum where HiGHS hit its time limit",
           "q0Anchor": "proton", "q0Value": fmt(q, 50), "summary": summary,
           "rows": [{"Z": r["Z"], "N": r["N"], "proved_optimal": r["proved"], "S_best_MeV": fmt(r["S_best"], 15),
                     "B_prod_MeV": fmt(r["B_prod"], 12), "B_swap_MeV": fmt(r["B_swap"], 12),
                     "B_best_MeV": fmt(r["B_best"], 12), "B_AME_MeV": fmt(r["B_AME"], 12)} for r in rows]}
    atomic_write_json(HERE / "ground-state-exact-maximum-rescore.witness.json", out, indent=1)  # fills engine/scriptFile/commitSha (I14)


if __name__ == "__main__":
    main()
