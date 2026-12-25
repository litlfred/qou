#!/usr/bin/env python3
"""On-shell BCS gap with the model's like-nucleon contact (PREREGISTRATION.md). mpmath; no AME; no fit; nothing wired.

Delta(A) = hbar_omega(A) * delta(k_F) / pi, with a = M |C| / (4 pi hbar^2), C = -b_like v0, v0 = d^3/sqrt2,
d = (3/2) lambdabar_pi, k_F from eps_F,K2, hbar_omega = eps_F,K2 (2/(3A))^(1/3). Usage: onshell_gap.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
BD = HERE.parent / "bulk_coefficients_derived"
_src = (BD / "derive.py").read_text(encoding="utf-8")
_cut = '\nout = {"weights_MeV"'
ns = {"__file__": str(BD / "derive.py"), "__name__": "derive_prelude"}
exec(compile(_src.split(_cut)[0], str(BD / "derive.py"), "exec"), ns)
mp, H = ns["mp"], ns["H"]

hbar_c = mp.mpf(H["hbar_c_mev_fm"])
m_pi, M = mp.mpf(H["m_pi"]), mp.mpf(H["m_n_avg"])
b_like, w_tet = mp.mpf(H["b_like"]), mp.mpf(H["w_tet"])
lam = hbar_c / m_pi
d = mp.mpf(3) / 2 * lam
v0 = d ** 3 / mp.sqrt(2)
C = b_like * v0
a = M * C / (4 * mp.pi * hbar_c ** 2)
eps_f = ((9 * mp.pi / 8) ** (mp.mpf(2) / 3)) * m_pi ** 2 / (2 * M)
k_f = mp.sqrt(2 * M * eps_f) / hbar_c
dB, dK = k_f * a, mp.atan(k_f * a)
rows = {}
for A in (4, 16, 40, 100, 150, 200, 250):
    hw = eps_f * (mp.mpf(2) / (3 * A)) ** (mp.mpf(1) / 3)
    gB, gK = hw * dB / mp.pi, hw * dK / mp.pi
    pu = 3 * w_tet / mp.sqrt(A)
    rows[A] = {"hbar_omega": hw, "gap_born": gB, "gap_K": gK, "production_pu": pu, "ratio_pu_over_K": pu / gK,
               "label_4A^-1/3": 4 * mp.mpf(A) ** (-mp.mpf(1) / 3)}
out = {"d_fm": d, "v0_fm3": v0, "C_MeV_fm3": C, "a_fm": a, "eps_F": eps_f, "k_F_fm-1": k_f, "delta_born": dB,
       "delta_K": dK, "rows": rows,
       "P1_holds": bool(mp.mpf("0.02") <= rows[100]["gap_K"] <= mp.mpf("0.06")),
       "P2_holds": bool(all(rows[A]["ratio_pu_over_K"] <= 2 and rows[A]["ratio_pu_over_K"] >= mp.mpf(1) / 2 for A in (100, 200)))}
print(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 8)))
(HERE / "onshell_gap.json").write_text(json.dumps(out, indent=1, default=lambda x: mp.nstr(x, 20)) + "\n")
