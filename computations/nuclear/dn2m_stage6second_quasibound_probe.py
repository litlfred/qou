#!/usr/bin/env python3
# float64_declared: finite-difference radial levels (as nuclear_shell_term.py); constants from the 95-dps corpus.
"""dn2m stage 6'' (qou-dn2m): barrier + box-stability bound test on the stage 6' wells.

Preregistered in PREREGISTRATION_dn2m_stage6second_quasibound.md. Reads no AME value.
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


def fermi_energy(r0, frac=None):
    rho = 3 / (4 * mp.pi * r0 ** 3)
    kf = mp.cbrt(3 * mp.pi ** 2 * rho / 2) if frac is None else mp.cbrt(3 * mp.pi ** 2 * rho * frac)
    return float(ce.HBAR_C_MEV_FM ** 2 * kf ** 2 / (2 * m_p))


def hbar_omega(a):
    return float(mp.mpf(5) / 4 * mp.cbrt(mp.mpf(3) / 2) * ce.HBAR_C_MEV_FM ** 2 / (m_p * r0_fcc ** 2) / mp.cbrt(a))


st = nst.ShellTerm(m_p, q)


def radial_levels(a, r0, depth, l, coul=None, box=8, want_pot=False):
    rr = float(r0) * a ** (1 / 3)
    rb = rr + box * float(lam)
    n = int(rb * nst.NGRID_PER_FM)
    h = rb / (n + 1)
    r = h * np.arange(1, n + 1)
    v = -depth * st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    if coul is not None:
        zq, rc = coul
        v = v + np.where(r <= rc, zq * (3 - (r / rc) ** 2) / (2 * rc), zq / r)
    if want_pot:
        return r, v
    return st._radial(v, h, r, l)


def fermi_shell(m):
    cum, n_sh = 0, 0
    while True:
        cum += (n_sh + 1) * (n_sh + 2)
        if m <= cum:
            return n_sh
        n_sh += 1


def barrier(a, r0, depth, l, coul):
    r, v = radial_levels(a, r0, depth, l, coul, box=16, want_pot=True)
    veff = v + hb2m * l * (l + 1) / (2 * r ** 2)
    i_min = int(np.argmin(veff))
    return float(veff[i_min:].max())


def shell_projection(a, r0, depth, n_sh, hw, coul=None):
    ls = list(range(n_sh % 2, n_sh + 1, 2))
    e = np.array([radial_levels(a, r0, depth, l, coul)[(n_sh - l) // 2] for l in ls])
    e16 = np.array([radial_levels(a, r0, depth, l, coul, box=16)[(n_sh - l) // 2] for l in ls])
    bar = np.array([barrier(a, r0, depth, l, coul) for l in ls])
    held = [bool(e[i] < bar[i] and abs(e16[i] - e[i]) < 0.05) for i in range(len(ls))]
    detail = {int(l): {"E": float(e[i]), "E_box16": float(e16[i]), "barrier": float(bar[i]), "held": held[i]} for i, l in enumerate(ls)}
    if len(ls) < 2:
        return None, float(e.max()), all(held), detail
    big_l = np.array([l * (l + 1) for l in ls], dtype=float)
    w = np.array([2 * l + 1 for l in ls], dtype=float)
    lm, em = np.average(big_l, weights=w), np.average(e, weights=w)
    slope = np.sum(w * (big_l - lm) * (e - em)) / np.sum(w * (big_l - lm) ** 2)
    return -slope / hw, float(e.max()), all(held), detail


out = {"r0_fcc_fm": mp.nstr(r0_fcc, 12), "E_F_symmetric_MeV": fermi_energy(r0_fcc), "nuclides": {}}
w1_all = w2_all = True
for z, n in TEST:
    a = z + n
    bpa = float((te.strong_contact_budget_mev(z, n) - ce.coulomb_energy_mev(z, a)) / a)
    hw = hbar_omega(a)
    rc = float(ce.nuclear_radius_fm(a, "q0sq"))
    zq = float((z - 1) * ce.alpha_em_hbar_c_mev_fm())
    vc0 = 1.5 * zq / rc
    row = {"B_pre_over_A_MeV": bpa, "hw_MeV": hw, "R_C_fm": rc, "V_C0_MeV": vc0}
    for sp, m in (("Z", z), ("N", n)):
        nf = fermi_shell(m)
        ef_sym = fermi_energy(r0_fcc)
        d_sym, e_sym, _h, _d = shell_projection(a, r0_fcc, ef_sym + bpa, nf, hw)
        ef_t = fermi_energy(r0_fcc, mp.mpf(m) / a)
        if sp == "N":
            depth, coul = ef_t + bpa, None
        else:
            depth, coul = ef_t + bpa + vc0, (zq, rc)
        shells = {}
        for n_sh in range(max(0, nf - 2), nf + 2):
            d_n, emax, held, det = shell_projection(a, r0_fcc, depth, n_sh, hw, coul)
            shells[n_sh] = {"D_N": d_n, "max_level_MeV": emax, "held": held, "levels": det}
        w1_as_written = shells[nf]["max_level_MeV"] < 0
        w1 = shells[nf]["held"]
        d_f = shells[nf]["D_N"]
        w2 = d_f is not None and CHAMBER[0] < d_f < CHAMBER[1]
        w1_all &= w1
        w2_all &= w2
        row[sp] = {"fermi_shell": nf, "E_F_MeV": ef_t, "V_MeV": depth, "D_F": d_f, "top_MeV": shells[nf]["max_level_MeV"],
                   "W1_as_written": w1_as_written, "W1pp_held": w1, "W2": w2, "stage6_D_F": d_sym, "stage6_top_MeV": e_sym, "shells": shells}
    out["nuclides"][f"{z}_{n}"] = row
    print(z, n, f"V_C0={vc0:.2f}", {sp: (row[sp]["fermi_shell"], f"EF={row[sp]['E_F_MeV']:.2f} V={row[sp]['V_MeV']:.2f}",
          f"D_F={row[sp]['D_F'] or 0:.4f} (s6 {row[sp]['stage6_D_F'] or 0:.4f})", f"top={row[sp]['top_MeV']:.2f}", f"held={row[sp]['W1pp_held']}", {l: (round(v['E'],2), round(v['barrier'],2), round(v['E_box16']-v['E'],3)) for l, v in row[sp]['shells'][row[sp]['fermi_shell']]['levels'].items()}) for sp in ("Z", "N")})
out["W1_all"], out["W2_all"] = w1_all, w2_all
print("W1pp", w1_all, "W2", w2_all)
(HERE / "dn2m-stage6second-quasibound.result.json").write_text(json.dumps(out, indent=1, default=str))
