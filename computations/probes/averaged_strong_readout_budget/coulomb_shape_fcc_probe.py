"""Coulomb-shape probe, FCC site-sum Coulomb rerun (PREREGISTRATION.md, "Preregistration 2026-12-25").

Addendum 7 test unchanged, made consistent with the production Coulomb of PR #12890: the strong parts S
are taken as committed (arm G: S_gs_MeV of ground-state-readout.witness.json; arm IP: max(S_swap_MeV,
S_ip_exact_MeV) of ground-state-exact-maximum.witness.json, HiGHS not re-run), and B is recomputed with the
current code, B = S - E_C + ShellTerm.delta_b(Z, N, S - E_C), E_C = coulomb_energy_mev(Z, A).
Writes coulomb-shape-fcc.witness.json; coulomb_shape_probe.py and coulomb-shape.witness.json are untouched.

    PYTHONPATH=tools/qou-substrate/python python3 -u coulomb_shape_fcc_probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import mp, fmt, set_compute_dps, mtc, coulomb_energy_mev, ShellTerm  # noqa: E402
from coulomb_shape_probe import pearson, slope  # noqa: E402


def main():
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)
    m_p = nucleon["m_p_pred_MeV"]
    gs = {(r["Z"], r["N"]): r for r in json.loads((HERE / "ground-state-readout.witness.json").read_text())["rows"]}
    ipw = {(r["Z"], r["N"]): r for r in json.loads((HERE / "ground-state-exact-maximum.witness.json").read_text())["rows"]}
    rsw = {(r["Z"], r["N"]): r for r in
           json.loads((HERE / "ground-state-exact-maximum-rescore.witness.json").read_text())["rows"]}
    mt = json.loads((base.ROOT / "computations" / "mass-table-comprehensive.witness.json").read_text(), parse_float=str)
    mt_ec = {(r["Z"], r["N"]): r.get("E_C_corpus_MeV") for r in mt["data"]["rows"]}
    keys = sorted(k for k in gs if 151 <= sum(k) <= 300)
    assert len(keys) == 14 and all(k in ipw and k in rsw for k in keys)
    rows, r1_bad, r2_bad = [], [], []
    for z, n in keys:
        a = z + n
        ec = mp.mpf(coulomb_energy_mev(z, a))
        # R1: E_C equals the mass table's FCC column at its 6 printed decimals.
        if mt_ec.get((z, n)) is None or mp.nint(ec * 10**6) != mp.nint(mp.mpf(mt_ec[(z, n)]) * 10**6):
            r1_bad.append([z, n])
        ip = ipw[(z, n)]
        s_best = max(mp.mpf(ip["S_swap_MeV"]), mp.mpf(ip["S_ip_exact_MeV"]))
        # R2: the IP input is the committed one (equals the rescore witness's S_best_MeV string value).
        if mp.mpf(rsw[(z, n)]["S_best_MeV"]) != s_best:
            r2_bad.append([z, n])
        rows.append({"Z": z, "N": n, "A": a, "E_C": ec, "B_AME": mp.mpf(gs[(z, n)]["B_AME_MeV"]),
                     "S": {"G": mp.mpf(gs[(z, n)]["S_gs_MeV"]), "IP": s_best}})
    st = ShellTerm(m_p, q)
    st.prefetch([(r["Z"], r["N"], r["S"][arm] - r["E_C"]) for r in rows for arm in ("G", "IP")])
    for r in rows:
        for arm in ("G", "IP"):
            pre = r["S"][arm] - r["E_C"]
            b = pre + mp.mpf(st.delta_b(r["Z"], r["N"], pre))
            r[arm] = {"B": b, "dB": r["B_AME"] - b, "shell": b - pre}
    R1, R2 = not r1_bad, not r2_bad
    print(f"R1 (E_C = mass-table FCC column, 14 nuclides): {R1} {r1_bad}; R2 (IP input committed): {R2} {r2_bad}")
    results = {}
    for arm in ("G", "IP"):
        db = [r[arm]["dB"] for r in rows]
        r_c = pearson(db, [r["E_C"] for r in rows])
        ctl = {"A": pearson(db, [mp.mpf(r["A"]) for r in rows]),
               "A^(2/3)": pearson(db, [mp.mpf(r["A"]) ** (mp.mpf(2) / 3) for r in rows]),
               "shell": pearson(db, [r[arm]["shell"] for r in rows])}
        cond = {"r_C_le_-0.9": bool(r_c <= mp.mpf("-0.9")),
                **{f"|r_C|_exceeds_|r_{k}|_by_0.02": bool(abs(r_c) >= abs(v) + mp.mpf("0.02")) for k, v in ctl.items()}}
        results[arm] = {"verdict": "SUPPORTED" if all(cond.values()) else "NOT SUPPORTED", "conditions": cond,
                        "failing": [k for k, v in cond.items() if not v],
                        "r_C": fmt(r_c, 6), "r_controls": {k: fmt(v, 6) for k, v in ctl.items()},
                        "diagnostic_slope_dB_on_E_C": fmt(slope([r["E_C"] for r in rows], db), 6)}
        print(arm, json.dumps(results[arm]), flush=True)
    for r in rows:
        print(r["Z"], r["N"], mp.nstr(r["E_C"], 6), mp.nstr(r["G"]["dB"], 5), mp.nstr(r["IP"]["dB"], 5),
              mp.nstr(r["G"]["shell"], 5), mp.nstr(r["IP"]["shell"], 5))
    out = {"schema": "coulomb-shape-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md "
                              "(Preregistration 2026-12-25, FCC site-sum Coulomb rerun of Addendum 7)",
           "ground_state_input": "S as committed: G = S_gs_MeV (ground-state-readout.witness.json); IP = max(S_swap_MeV, "
                                 "S_ip_exact_MeV) (ground-state-exact-maximum.witness.json, HiGHS 300 s, not re-solved)",
           "allPassed": bool(R1 and R2),
           "checks": {"R1_E_C_equals_mass_table_fcc_column": R1, "R1_mismatches": r1_bad,
                      "R2_ip_input_equals_committed_rescore_S_best": R2, "R2_mismatches": r2_bad},
           "mass_table_provenance": {k: mt.get(k) for k in ("scriptHash", "commitSha", "computedAt")},
           "results": results,
           "rows": [{"Z": r["Z"], "N": r["N"], "E_C_MeV": fmt(r["E_C"], 12),
                     **{arm: {k: fmt(r[arm][k], 12) for k in ("B", "dB", "shell")} for arm in ("G", "IP")}}
                    for r in rows]}
    from qou_substrate.witness import q0_stamped  # noqa: E402
    out = q0_stamped(out, "proton")
    out["q0AnchorReason"] = ("takes committed strong parts S (computed at the proton pin) from ground-state-readout and "
                             "ground-state-exact-maximum, and evaluates coulomb_energy_mev and the shell term at the proton q_0")
    (HERE / "coulomb-shape-fcc.witness.json").write_text(json.dumps(out, indent=1) + "\n")


if __name__ == "__main__":
    main()
