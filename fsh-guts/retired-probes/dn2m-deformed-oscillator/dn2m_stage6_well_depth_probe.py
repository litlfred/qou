#!/usr/bin/env python3
# float64_declared: finite-difference radial levels (as nuclear_shell_term.py); constants from the 95-dps corpus.
"""dn2m stage 6 (qou-dn2m): the folded-Yukawa well at the oscillator's own radius r0_fcc.

Preregistered in PREREGISTRATION_dn2m_stage6_well_depth.md (W1-W4). Reads no AME value.
Run from computations/: python3 nuclear/dn2m_stage6_well_depth_probe.py
"""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import _path_bridge  # noqa: F401,E402
import mpmath as mp  # noqa: E402
import numpy as np  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()
import coulomb_energy as ce  # noqa: E402
import mass_table_comprehensive as mtc  # noqa: E402
import nuclear_shell_term as nst  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import TetrahedralSimplicialEvaluator  # noqa: E402

TEST = [(20, 28), (28, 32), (50, 70), (70, 100), (82, 126), (92, 146)]
CHAMBER = (0.020137, 0.025560)

q = q_at(mtc.COMPUTE_DPS)
m_p = mtc.borromean_mass_prediction(q, 1, 0)["m_p_pred_MeV"]
te = TetrahedralSimplicialEvaluator(q, mp.mpf(str(M_E_MEV)), m_p, max_a=260)
lam = ce.LAMBDA_BAR_PI_FM
r0_fcc = mp.cbrt(3 / (4 * mp.pi * mp.sqrt(2))) * mp.mpf(3) / 2 * lam
hb2m = float(ce.HBAR_C_MEV_FM ** 2 / m_p)


def fermi_energy(r0):
    rho = 3 / (4 * mp.pi * r0 ** 3)
    kf = mp.cbrt(3 * mp.pi ** 2 * rho / 2)
    return float(ce.HBAR_C_MEV_FM ** 2 * kf ** 2 / (2 * m_p))


def hbar_omega(a):
    return float(mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * ce.HBAR_C_MEV_FM ** 2 / (m_p * r0_fcc ** 2) / mp.cbrt(a))


st = nst.ShellTerm(m_p, q)


def radial_levels(a, r0, depth, l):
    rr = float(r0) * a ** (1 / 3)
    rb = rr + 8 * float(lam)
    n = int(rb * nst.NGRID_PER_FM)
    h = rb / (n + 1)
    r = h * np.arange(1, n + 1)
    v = -depth * st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    return st._radial(v, h, r, l)


def fermi_shell(m):
    cum, n_sh = 0, 0
    while True:
        cum += (n_sh + 1) * (n_sh + 2)
        if m <= cum:
            return n_sh
        n_sh += 1


def shell_projection(a, r0, depth, n_sh, hw):
    ls = list(range(n_sh % 2, n_sh + 1, 2))
    e = np.array([radial_levels(a, r0, depth, l)[(n_sh - l) // 2] for l in ls])
    if len(ls) < 2:
        return None, float(e.max())
    big_l = np.array([l * (l + 1) for l in ls], dtype=float)
    w = np.array([2 * l + 1 for l in ls], dtype=float)
    lm, em = np.average(big_l, weights=w), np.average(e, weights=w)
    slope = np.sum(w * (big_l - lm) * (e - em)) / np.sum(w * (big_l - lm) ** 2)
    return -slope / hw, float(e.max())


out = {"r0_fcc_fm": mp.nstr(r0_fcc, 12), "lambda_bar_pi_fm": mp.nstr(lam, 12),
       "E_F_r0fcc_MeV": fermi_energy(r0_fcc), "E_F_lambda_MeV": fermi_energy(lam), "nuclides": {}}
w1_all = w2_all = True
for z, n in TEST:
    a = z + n
    bpa = float((te.strong_contact_budget_mev(z, n) - ce.coulomb_energy_mev(z, a)) / a)
    hw = hbar_omega(a)
    row = {"B_pre_over_A_MeV": bpa, "hw_MeV": hw}
    for tag, r0 in (("r0_fcc", r0_fcc), ("lambda_bar_pi", lam)):
        depth = fermi_energy(r0) + bpa
        shells = {}
        for n_sh in range(0, 9):
            d_n, emax = shell_projection(a, r0, depth, n_sh, hw)
            shells[n_sh] = {"D_N": d_n, "max_level_MeV": emax}
        fs = {sp: fermi_shell(m) for sp, m in (("Z", z), ("N", n))}
        row[tag] = {"V0_MeV": depth, "shells": shells, "fermi_shell": fs}
        if tag == "r0_fcc":
            for sp, nf in fs.items():
                w1 = shells[nf]["max_level_MeV"] < 0
                d_f = shells[nf]["D_N"]
                w2 = d_f is not None and CHAMBER[0] < d_f < CHAMBER[1]
                row[f"W1_{sp}"], row[f"W2_{sp}"], row[f"D_F_{sp}"] = w1, w2, d_f
                w1_all &= w1
                w2_all &= w2
    out["nuclides"][f"{z}_{n}"] = row
    print(z, n, f"B/A={bpa:.3f} hw={hw:.3f} V0={row['r0_fcc']['V0_MeV']:.2f}",
          {sp: (row['r0_fcc']['fermi_shell'][sp], round(row[f'D_F_{sp}'] or 0, 5),
                round(row['r0_fcc']['shells'][row['r0_fcc']['fermi_shell'][sp]]['max_level_MeV'], 2)) for sp in ('Z', 'N')},
          "bound D_N:", {k: round(v['D_N'], 4) for k, v in row['r0_fcc']['shells'].items() if v['D_N'] is not None and v['max_level_MeV'] < 0})
out["W1_all"], out["W2_all"] = w1_all, w2_all
print("E_F r0_fcc", out["E_F_r0fcc_MeV"], "E_F lambda", out["E_F_lambda_MeV"], "W1", w1_all, "W2", w2_all)
(HERE / "dn2m-stage6-well-depth.result.json").write_text(json.dumps(out, indent=1, default=str))
