"""Cells' own isovector stiffness vs the corpus Wigner-exchange Lane term (PREREGISTRATION.md Addendum 10).

    python3 -u virial_half_probe.py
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
from isobar_coulomb_probe import ols3  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402


def ols(y, xs):
    cols = [list(c) for c in xs]
    k = len(cols)
    m, v = mp.matrix(k, k), mp.matrix(k, 1)
    for i in range(k):
        v[i] = mp.fsum(a * b for a, b in zip(cols[i], y))
        for j in range(k):
            m[i, j] = mp.fsum(a * b for a, b in zip(cols[i], cols[j]))
    return list(mp.lu_solve(m, v))


def main():
    t0 = time.time()
    q = mtc.q_at(base.COMPUTE_DPS)
    m_p = mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
    set_compute_dps(base.COMPUTE_DPS)
    ev = TetrahedralSimplicialEvaluator(q, mp.mpf(str(mtc.M_E_MEV)), m_p, max_a=430)
    iso = json.loads((HERE / "isobar-coulomb.witness.json").read_text())
    pauli = json.loads((HERE / "pauli-ladder-readout.witness.json").read_text())
    a_kin = mp.mpf(pauli["a_kin_MeV"])
    resid = -mp.mpf(pauli["isobar"]["G"]["after"]["mean_asym_coeff_MeV"])  # 8.143, sign as in Addendum 9
    rows = [dict(r) for r in iso["rows"]]
    by_a = {}
    for r in rows:
        by_a.setdefault(r["Z"] + r["N"], []).append(r)
    for a, g in sorted(by_a.items()):
        C = Cells(ev, a)
        for r in g:
            is_p = C.production_isp(min(r["Z"], r["N"]))
            s_p = C.total(is_p)
            gain, _s, _c = ascend(C, is_p)
            r["S_G"] = s_p + gain
        print(f"A={a} {time.time()-t0:.0f}s", flush=True)
    st = ShellTerm(m_p, q)
    st.prefetch([(r["Z"], r["N"], r["S_G"] - mp.mpf(r["E_C_MeV"])) for r in rows])
    maxdev = mp.mpf(0)
    for r in rows:
        pre = r["S_G"] - mp.mpf(r["E_C_MeV"])
        b = pre + mp.mpf(st.delta_b(r["Z"], r["N"], pre))
        maxdev = max(maxdev, abs(b - mp.mpf(r["B_G_MeV"])))
    print("reproduction max |dB_G|", mp.nstr(maxdev, 5), flush=True)
    if maxdev > mp.mpf("1e-6"):
        raise SystemExit("reproduction failed; stop (Addendum 10)")
    A = [mp.mpf(r["Z"] + r["N"]) for r in rows]
    x = [mp.mpf((r["N"] - r["Z"]) ** 2) / (r["Z"] + r["N"]) for r in rows]
    S = [r["S_G"] for r in rows]
    a_vol, a_surf, cx = ols(S, [A, [aa ** (mp.mpf(2) / 3) for aa in A], x])
    c_cells = -cx
    per = {}
    for a, g in sorted(by_a.items()):
        c0, c1 = ols([r["S_G"] for r in g], [[mp.mpf(1)] * len(g), [mp.mpf((r["N"] - r["Z"]) ** 2) / a for r in g]])
        per[str(a)] = fmt(-c1, 6)
    c_pot = (a_vol + mp.mpf(9) / 5 * a_kin) / 3
    c_need = c_cells + resid
    diff = c_pot - c_need
    verdict = "DERIVED-CONSISTENT" if abs(diff) <= 2 else ("TOO STIFF" if diff > 0 else "TOO SOFT")
    res = {"a_vol_MeV": fmt(a_vol, 8), "a_surf_MeV": fmt(a_surf, 8), "c_cells_MeV": fmt(c_cells, 8),
           "c_cells_by_isobar_MeV": per, "residual_after_kinetic_MeV": fmt(resid, 8),
           "c_need_MeV": fmt(c_need, 8), "c_pot_MeV": fmt(c_pot, 8), "c_pot_minus_c_need_MeV": fmt(diff, 8),
           "verdict": verdict, "reproduction_max_abs_MeV": mp.nstr(maxdev, 5)}
    print(json.dumps(res, indent=1), flush=True)
    out = {"schema": "virial-half-probe/v1",
           "preregistration": "computations/probes/averaged_strong_readout_budget/PREREGISTRATION.md (Addendum 10)",
           "source_term": "computations/probes/bulk_terms_site_geometry RESULTS.md section 18, arm L1 (x0 = 0)",
           "q0Anchor": iso["q0Anchor"], "q0Value": iso["q0Value"], "a_kin_MeV": pauli["a_kin_MeV"],
           "results": res,
           "rows": [{"Z": r["Z"], "N": r["N"], "S_G_MeV": fmt(r["S_G"], 12)} for r in rows],
           "wall_seconds": int(time.time() - t0)}
    atomic_write_json(HERE / "virial-half.witness.json", out, indent=1)  # fills engine/scriptFile/commitSha (I14)


if __name__ == "__main__":
    main()
