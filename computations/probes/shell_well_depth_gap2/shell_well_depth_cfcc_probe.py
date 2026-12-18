#!/usr/bin/env python3
"""Gap 2, addendum H (PREREGISTRATION.md, committed 424cedff4 before this file existed):
the closure test and the heavy RMS with the well at the FCC packing density c_fcc.

Closure arms reuse shell_well_depth_probe.build in units hbar^2/(m c^2 lambda_bar_pi^2), where
the radius is A^(1/3), E_F has its c = 1 value, hbar*omega its c = 1 formula, and the Yukawa
range lambda_bar_pi/2 becomes mu = 2c. The RMS arm reuses the production ShellTerm with its
lengths scaled by c (float64-intentional, as production). B_pre(c) = B_pre + E_C (1 - q0^2/c).
"""
from __future__ import annotations

import json
import math  # float64-ok: float64-intentional shell term, as computations/nuclear_shell_term.py
import sys
from pathlib import Path

import numpy as np  # float64-ok: float64-intentional shell term, as computations/nuclear_shell_term.py
from mpmath import mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import shell_well_depth_probe as S  # noqa: E402
import nuclear_shell_term as NST  # noqa: E402
import shell_coulomb_attribution_probe as P  # noqa: E402

COMP = S.COMP
C_FCC = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2
Q0SQ = S.Q0 ** 2


class ShellTermC(NST.ShellTerm):
    """Production shell term with radius, E_F and hbar*omega at cell coefficient c."""

    def __init__(self, m, q0, c):
        super().__init__(m, q0)
        self.c = float(c)  # float64-ok: float64-intentional
        self.e_fermi = self.e_fermi / self.c ** 2

    def hbar_omega(self, A):
        if A not in self._hw:
            super().hbar_omega(A)
            self._hw[A] = self._hw[A] / self.c ** 2
        return self._hw[A]

    def _grid(self, A, k=1):
        R = self.c * NST.LAM * A ** (1.0 / 3.0)
        Rb = R + 8 * NST.LAM
        n = int(Rb * NST.NGRID_PER_FM * k)
        h = Rb / (n + 1)
        return R, h, h * np.arange(1, n + 1)


def main():
    w = json.loads((COMP / "mass-table-comprehensive.witness.json").read_text())
    rows = w["data"]["rows"]
    m_p = mp.mpf(w["data"]["summary"]["m_p_pred_MeV"])
    c = C_FCC
    unit_c = S.ce.HBAR_C_MEV_FM ** 2 / (m_p * (c * S.ce.LAMBDA_BAR_PI_FM) ** 2)
    EF = S.HALF * (9 * mp.pi / 8) ** (mp.mpf(2) / 3)
    mu = 2 * c
    pre, pre_c = {}, {}
    for r in rows:
        if r.get("B_shell_MeV") is None:
            continue
        b = mp.mpf(r["B_pred_MeV"]) - mp.mpf(r["B_shell_MeV"])
        pre[(r["Z"], r["N"])] = b
        pre_c[(r["Z"], r["N"])] = b + mp.mpf(r["E_C_corpus_MeV"]) * (1 - Q0SQ / c)

    def depth(bp, Z, N):
        return EF + bp[(Z, N)] / (Z + N) / unit_c

    out = dict(c_fcc=mp.nstr(c, 12), E_F_MeV=mp.nstr(EF * unit_c, 8))
    h2a, h2b = {}, {}
    for A, (Z, N) in S.REF.items():
        V0 = depth(pre_c, Z, N)
        h2a[A] = dict(B_pre_c_per_A_MeV=mp.nstr(pre_c[(Z, N)] / A, 8), V0_over_EF=mp.nstr(V0 / EF, 6),
                      h10=S.score(S.build(A, S.C_CORPUS, V0, mp.mpf(1) / 10, mu)))
        if A != 208:
            h2a[A]["h20"] = S.score(S.build(A, S.C_CORPUS, V0, mp.mpf(1) / 20, mu))
        V0b = depth(pre, Z, N)
        h2b[A] = dict(V0_over_EF=mp.nstr(V0b / EF, 6), h10=S.score(S.build(A, S.C_CORPUS, V0b, mp.mpf(1) / 10, mu)))
        print("H2a", A, h2a[A], "\nH2b", A, h2b[A], flush=True)
    out.update(H2a=h2a, H2b=h2b)

    # H2e first (cheap with workers), then the isobar sweep.
    st = ShellTermC(m_p, S.Q0, c)
    data = [r for r in P.load_rows() if r["A"] >= 16 and (r["Z"], r["N"]) in pre_c]
    st.prefetch([(r["Z"], r["N"], pre_c[(r["Z"], r["N"])]) for r in data])
    dB = {(r["Z"], r["N"]): st.delta_b(r["Z"], r["N"], pre_c[(r["Z"], r["N"])]) for r in data}

    def detrend(y):
        X = [P.smooth_basis(r) for r in data]
        cf = P.lstsq(X, y)
        return [a - mp.fsum(ci * xi for ci, xi in zip(cf, xr)) for a, xr in zip(y, X)]

    base = [pre_c[(r["Z"], r["N"])] - r["Ba"] for r in data]
    wo = detrend(base)
    wi = detrend([b + dB[(r["Z"], r["N"])] for b, r in zip(base, data)])
    hv = [i for i, r in enumerate(data) if r["A"] > 40]
    lt = [i for i, r in enumerate(data) if r["A"] <= 40]
    pb = [i for i, r in enumerate(data) if (r["Z"], r["N"]) == (82, 126)][0]
    h2e = dict(n=len(data), rms_heavy_without_shell=mp.nstr(P.rms([wo[i] for i in hv]), 6),
               rms_heavy_with_shell=mp.nstr(P.rms([wi[i] for i in hv]), 6),
               rms_light_without_shell=mp.nstr(P.rms([wo[i] for i in lt]), 6),
               rms_light_with_shell=mp.nstr(P.rms([wi[i] for i in lt]), 6),
               dB_208Pb_cfcc=mp.nstr(dB[(82, 126)], 6),
               dB_208Pb_c1=[r["B_shell_MeV"][:8] for r in rows if (r["Z"], r["N"]) == (82, 126)][0],
               resid_208Pb_with=mp.nstr(wi[pb], 6), resid_208Pb_without=mp.nstr(wo[pb], 6))
    print("H2e", h2e, flush=True)
    out["H2e"] = h2e

    per = {}
    for (z, n) in sorted(pre_c):
        if z + n == 208:
            per[f"Z={z}"] = dict(V0_over_EF=mp.nstr(depth(pre_c, z, n) / EF, 6),
                                 hits=S.score(S.build(208, S.C_CORPUS, depth(pre_c, z, n), mp.mpf(1) / 10, mu))["hits"])
    hits = [v["hits"] for v in per.values()]
    fs = [mp.mpf(v["V0_over_EF"]) for v in per.values()]
    out["H2c"] = dict(n=len(per), V0_over_EF_min=mp.nstr(min(fs), 6), V0_over_EF_max=mp.nstr(max(fs), 6),
                      hits_min=min(hits), hits_max=max(hits), per_isobar=per)
    print("H2c", {k: v for k, v in out["H2c"].items() if k != "per_isobar"}, flush=True)
    g2e = json.loads((HERE / "result.json").read_text())["G2e"]
    drop_c1 = float(g2e["rms_heavy_without_shell"]) - float(g2e["rms_heavy_with_shell"])  # float64-ok: comparison of printed values
    drop = float(h2e["rms_heavy_without_shell"]) - float(h2e["rms_heavy_with_shell"])  # float64-ok: comparison of printed values
    out["predictions"] = dict(Q1=h2a[208]["h10"]["hits"] <= 6, Q2=h2b[208]["h10"]["hits"] == 7,
                              Q3=0 < drop < drop_c1)
    print("predictions", out["predictions"], flush=True)
    (HERE / "result-cfcc.json").write_text(json.dumps(out, indent=2, default=str))


if __name__ == "__main__":
    main()
