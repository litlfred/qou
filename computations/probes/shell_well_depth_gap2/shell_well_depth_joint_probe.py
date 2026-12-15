#!/usr/bin/env python3
"""Gap 2 addendum J (PREREGISTRATION.md, committed d8b2cbb81 before this file existed): closure test
and heavy RMS on the re-derived bulk of branch claude/bulk-terms-rederive-2026-12-14 (arms O1, C0).
Inputs in bulk-inputs-O1-C0.json (B_model and arm_4's own sh_d, db_def, dpair per nucleus, from
bulk_arms_terms.py = that branch's bulk_arms.py plus one recording line). Depth from the
macroscopic part B_mac = B_model - sh_d - db_def - dpair. AME2020 enters only the RMS arm.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

from mpmath import mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import shell_well_depth_probe as S  # noqa: E402
import shell_well_depth_cfcc_probe as H  # noqa: E402
import shell_coulomb_attribution_probe as P  # noqa: E402


def main():
    w = json.loads((S.COMP / "mass-table-comprehensive.witness.json").read_text())
    m_p = mp.mpf(w["data"]["summary"]["m_p_pred_MeV"])
    inp = json.loads((HERE / "bulk-inputs-O1-C0.json").read_text())
    EF = S.HALF * (9 * mp.pi / 8) ** (mp.mpf(2) / 3)
    out = {}
    for arm, c in (("O1", H.C_FCC), ("C0", mp.mpf(1))):
        bm = {tuple(map(int, k.split(","))): mp.mpf(v) for k, v in inp[arm]["B_model_MeV_by_Z_N"].items()}
        mic = {tuple(map(int, k.split(","))): mp.fsum(map(mp.mpf, v)) for k, v in inp[arm]["sh_d_db_def_dpair_by_Z_N"].items()}
        mac = {k: bm[k] - mic[k] for k in bm if k in mic}
        unit = S.ce.HBAR_C_MEV_FM ** 2 / (m_p * (c * S.ce.LAMBDA_BAR_PI_FM) ** 2)
        mu = 2 * c

        def depth(Z, N):
            return EF + mac[(Z, N)] / (Z + N) / unit

        cl = {}
        for A, (Z, N) in S.REF.items():
            V0 = depth(Z, N)
            cl[A] = dict(B_mac_per_A_MeV=mp.nstr(mac[(Z, N)] / A, 8), V0_over_EF=mp.nstr(V0 / EF, 6),
                         h10=S.score(S.build(A, S.C_CORPUS, V0, mp.mpf(1) / 10, mu)))
            print(arm, A, cl[A], flush=True)
        res = dict(c=mp.nstr(c, 8), E_F_MeV=mp.nstr(EF * unit, 8), closure=cl)

        st = H.ShellTermC(m_p, S.Q0, c)
        data = [r for r in P.load_rows() if r["A"] >= 16 and (r["Z"], r["N"]) in mac]
        st.prefetch([(r["Z"], r["N"], mac[(r["Z"], r["N"])]) for r in data])
        dB = {(r["Z"], r["N"]): st.delta_b(r["Z"], r["N"], mac[(r["Z"], r["N"])]) for r in data}

        def detrend(y):
            X = [P.smooth_basis(r) for r in data]
            cf = P.lstsq(X, y)
            return [a - mp.fsum(ci * xi for ci, xi in zip(cf, xr)) for a, xr in zip(y, X)]

        hv = [i for i, r in enumerate(data) if r["A"] > 40]
        lt = [i for i, r in enumerate(data) if r["A"] <= 40]
        rms = {}
        for name, f in (("B_mac", lambda k: mac[k]), ("B_mac+foldedYukawa", lambda k: mac[k] + dB[k]),
                        ("B_model(arm_4 own micro)", lambda k: bm[k])):
            rt = detrend([f((r["Z"], r["N"])) - r["Ba"] for r in data])
            rms[name] = dict(heavy=mp.nstr(P.rms([rt[i] for i in hv]), 6), light=mp.nstr(P.rms([rt[i] for i in lt]), 6))
        res.update(n=len(data), rms=rms)
        print(arm, rms, flush=True)
        if arm == "O1":
            per = {}
            for (z, n) in sorted(mac):
                if z + n == 208:
                    per[f"Z={z}"] = S.score(S.build(208, S.C_CORPUS, depth(z, n), mp.mpf(1) / 10, mu))["hits"]
            res["isobars_208"] = dict(n=len(per), hits_min=min(per.values()), hits_max=max(per.values()), per=per)
            print("O1 isobars", res["isobars_208"]["hits_min"], res["isobars_208"]["hits_max"], flush=True)
        out[arm] = res
    f = lambda a, k: float(out[a]["rms"][k]["heavy"])  # noqa: E731  float64-ok: comparison of printed values
    out["predictions"] = dict(R1=out["O1"]["closure"][208]["h10"]["hits"] == 6,
                              R2=out["C0"]["closure"][208]["h10"]["hits"] == 7,
                              R3=f("O1", "B_mac+foldedYukawa") < f("O1", "B_model(arm_4 own micro)"))
    print("predictions", out["predictions"], flush=True)
    (HERE / "result-joint.json").write_text(json.dumps(out, indent=2, default=str))


if __name__ == "__main__":
    main()
