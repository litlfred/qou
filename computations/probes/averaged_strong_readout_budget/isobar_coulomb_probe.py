"""Isobar test (PREREGISTRATION.md Addendum 8): at fixed A, does the missing energy follow E_C?

Per isobar A in {160, ..., 280} (>= 5 scored members), OLS of dB = B_AME - B on [1, E_C, (N-Z)^2/A],
for production placement (P) and swap-ascent ground state (G).

    python3 -u isobar_coulomb_probe.py
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import averaged_strong_readout_probe as base  # noqa: E402
from averaged_strong_readout_probe import (  # noqa: E402
    mp, fmt, set_compute_dps, mtc, TetrahedralSimplicialEvaluator, coulomb_energy_mev, ShellTerm)
from ground_state_check import Cells  # noqa: E402
from ground_state_readout import ascend  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

ISOBARS = [160, 180, 200, 220, 240, 260, 280]


def ols3(y, x1, x2):
    """Exact-arithmetic (mpmath) least squares of y on [1, x1, x2]; returns (c0, c1, c2)."""
    cols = [[mp.mpf(1)] * len(y), x1, x2]
    m = mp.matrix(3, 3)
    v = mp.matrix(3, 1)
    for i in range(3):
        v[i] = mp.fsum(a * b for a, b in zip(cols[i], y))
        for j in range(3):
            m[i, j] = mp.fsum(a * b for a, b in zip(cols[i], cols[j]))
    sol = mp.lu_solve(m, v)
    return sol[0], sol[1], sol[2]


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    nucleon = mtc.borromean_mass_prediction(q, 1, 0)
    set_compute_dps(base.COMPUTE_DPS)
    m_p = nucleon["m_p_pred_MeV"]
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    ame = json.loads((base.ROOT / "computations" / "data" / "ame2020.json").read_text(), parse_float=str)
    b_ame = {(int(e["Z"]), int(e["N"])): mp.mpf(e["binding_energy_total_keV"]) / 1000
             for e in ame["entries"] if e.get("binding_energy_total_keV") is not None}
    scored = sorted({(z, n) for _nm, z, n in mtc.ISOTOPES if b_ame.get((z, n), mp.mpf(0)) > 0 and z + n in ISOBARS})
    groups = {a: [(z, n) for z, n in scored if z + n == a] for a in ISOBARS}
    groups = {a: g for a, g in groups.items() if len(g) >= 5}
    print({a: len(g) for a, g in groups.items()}, flush=True)
    rows = []
    for a, g in groups.items():
        C = Cells(ev, a)
        for z, n in g:
            is_p = C.production_isp(min(z, n))
            s_p = C.total(is_p)
            gain, _steps, _cap = ascend(C, is_p)
            rows.append({"Z": z, "N": n, "A": a, "S_P": s_p, "S_G": s_p + gain,
                         "E_C": mp.mpf(coulomb_energy_mev(z, a)), "B_AME": b_ame[(z, n)]})
        print(f"A={a} done {time.time()-t0:.0f}s", flush=True)
    st = ShellTerm(m_p, q)
    st.prefetch([(r["Z"], r["N"], r[k] - r["E_C"]) for r in rows for k in ("S_P", "S_G")])
    for r in rows:
        for arm in ("P", "G"):
            pre = r["S_" + arm] - r["E_C"]
            r["B_" + arm] = pre + mp.mpf(st.delta_b(r["Z"], r["N"], pre))
    results = {}
    for arm in ("P", "G"):
        kap = {}
        for a in groups:
            sel = [r for r in rows if r["A"] == a]
            y = [r["B_AME"] - r["B_" + arm] for r in sel]
            _c0, k, ka = ols3(y, [r["E_C"] for r in sel], [mp.mpf((r["N"] - r["Z"]) ** 2) / a for r in sel])
            kap[a] = (k, ka)
        ks = [v[0] for v in kap.values()]
        mean = mp.fsum(ks) / len(ks)
        cvk = mp.sqrt(mp.fsum((x - mean) ** 2 for x in ks) / len(ks)) / abs(mean)
        if all(x < 0 for x in ks) and abs(mean) >= mp.mpf("0.08") and cvk < mp.mpf("0.5"):
            verdict = "COULOMB SUPPORTED"
        elif abs(mean) < mp.mpf("0.05"):
            verdict = "VOLUME-LIKE (not Coulomb)"
        else:
            verdict = "UNDECIDED"
        results[arm] = {"verdict": verdict, "mean_kappa": fmt(mean, 6), "cv_kappa": fmt(cvk, 6),
                        "kappa_by_A": {str(a): fmt(v[0], 6) for a, v in kap.items()},
                        "asym_coeff_by_A": {str(a): fmt(v[1], 6) for a, v in kap.items()}}
        print(arm, json.dumps(results[arm]), flush=True)
    out = {"schema": "isobar-coulomb-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 8)",
           "q0Anchor": "proton", "q0Value": fmt(q, 50), "results": results,
           "rows": [{"Z": r["Z"], "N": r["N"], "E_C_MeV": fmt(r["E_C"], 12), "B_AME_MeV": fmt(r["B_AME"], 12),
                     "B_P_MeV": fmt(r["B_P"], 12), "B_G_MeV": fmt(r["B_G"], 12)} for r in rows],
           "wall_seconds": int(time.time() - t0)}
    atomic_write_json(HERE / "isobar-coulomb.witness.json", out, indent=1)  # fills engine/scriptFile/commitSha (I14)


if __name__ == "__main__":
    main()
