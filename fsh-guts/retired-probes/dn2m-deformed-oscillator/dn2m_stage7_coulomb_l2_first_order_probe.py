#!/usr/bin/env python3
# float64_declared: finite-difference radial levels (as nuclear_shell_term.py); constants from the 95-dps corpus.
"""dn2m stage 7 (qou-dn2m): first-order Coulomb l^2 correction dD_C = (kappa_C/hw) S_N[<r^2>] on the P1 wells.

Preregistered in PREREGISTRATION_dn2m_stage7_coulomb_l2_first_order.md and (stage 7') PREREGISTRATION_dn2m_stage7prime_coulomb_depth_first_order.md. Reads no AME value.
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


def well_potential(a, r0, depth, coul, r):
    rr = float(r0) * a ** (1 / 3)
    v = -depth * st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    if coul is not None:
        zq, rc = coul[0], coul[1]
        if len(coul) > 2 and coul[2] == "const":
            v = v + 1.5 * zq / rc
        else:
            v = v + np.where(r <= rc, zq * (3 - (r / rc) ** 2) / (2 * rc), zq / r)
    return v


def phase_shifts(a, r0, depth, l, coul, energies, extra=0.0):
    """delta_l(E) by Numerov outward integration matched to Coulomb F_l, G_l (eta = 0 for neutrons)."""
    rr = float(r0) * a ** (1 / 3)
    const_mode = coul is not None and len(coul) > 2 and coul[2] == "const"
    rc = coul[1] if (coul is not None and not const_mode) else 0.0
    zq = coul[0] if (coul is not None and not const_mode) else 0.0
    r_m = max(rr + 12 * float(lam), rc) + 2.0 + extra
    h = 1.0 / nst.NGRID_PER_FM
    r = h * np.arange(1, int(r_m / h) + 3)
    v = well_potential(a, r0, depth, coul, r)
    cent = l * (l + 1) / r ** 2
    out = []
    for e in energies:
        f = 2.0 * (v - e) / hb2m + cent
        u = np.zeros(len(r))
        u[0], u[1] = r[0] ** (l + 1), r[1] ** (l + 1)
        c = h * h / 12.0
        for i in range(1, len(r) - 1):
            u[i + 1] = (2 * u[i] * (1 + 5 * c * f[i]) - u[i - 1] * (1 - c * f[i - 1])) / (1 - c * f[i + 1])
            if abs(u[i + 1]) > 1e200:
                u[: i + 2] *= 1e-200
        k = np.sqrt(2.0 * e / hb2m)
        eta = zq / (hb2m * k)
        i1, i2 = len(r) - 3, len(r) - 1
        with mp.workdps(20):  # float64 matching (declared); 20 digits is ample for binary64
            f1, f2 = float(mp.coulombf(l, eta, k * r[i1])), float(mp.coulombf(l, eta, k * r[i2]))
            g1, g2 = float(mp.coulombg(l, eta, k * r[i1])), float(mp.coulombg(l, eta, k * r[i2]))
        rat = u[i1] / u[i2]
        out.append(np.arctan2(rat * f2 - f1, g1 - rat * g2))
    d = np.unwrap(2 * np.array(out)) / 2
    return d


def resonances(a, r0, depth, l, coul, extra=0.0):
    es = np.arange(0.005, 30.0, 0.005)
    d = phase_shifts(a, r0, depth, l, coul, es, extra)
    dd = np.gradient(d, es)
    res = []
    for i in range(1, len(es) - 1):
        if dd[i] > dd[i - 1] and dd[i] >= dd[i + 1] and dd[i] > 0:
            lo, hi = es[i - 1], es[i + 1]
            fine = np.linspace(lo, hi, 201)
            dfn = phase_shifts(a, r0, depth, l, coul, fine, extra)
            dfd = np.gradient(dfn, fine)
            j = int(np.argmax(dfd))
            res.append((float(fine[j]), float(2.0 / dfd[j])))
    return res


def radial_levels(a, r0, depth, l, coul=None):
    rr = float(r0) * a ** (1 / 3)
    rb = rr + 8 * float(lam)
    n = int(rb * nst.NGRID_PER_FM)
    h = rb / (n + 1)
    r = h * np.arange(1, n + 1)
    v = -depth * st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    if coul is not None:
        zq, rc = coul
        v = v + np.where(r <= rc, zq * (3 - (r / rc) ** 2) / (2 * rc), zq / r)
    return st._radial(v, h, r, l)


def fermi_shell(m):
    cum, n_sh = 0, 0
    while True:
        cum += (n_sh + 1) * (n_sh + 2)
        if m <= cum:
            return n_sh
        n_sh += 1


def shell_projection(a, r0, depth, n_sh, hw, coul=None):
    ls = list(range(n_sh % 2, n_sh + 1, 2))
    e, det, ok = [], {}, True
    for l in ls:
        nr = (n_sh - l) // 2
        ev = radial_levels(a, r0, depth, l, coul)
        bound = [x for x in ev if x < 0]
        if nr < len(bound):
            e.append(float(bound[nr]))
            det[l] = {"E": float(bound[nr]), "kind": "bound"}
            continue
        res = resonances(a, r0, depth, l, coul)
        k = nr - len(bound)
        if k < len(res):
            res2 = resonances(a, r0, depth, l, coul, extra=4 * float(lam))
            shift = abs(res2[k][0] - res[k][0]) if k < len(res2) else None
            e.append(res[k][0])
            det[l] = {"E": res[k][0], "kind": "resonance", "Gamma_MeV": res[k][1], "rm_shift_MeV": shift}
        else:
            ok = False
            det[l] = {"E": None, "kind": "missing"}
    if not ok or len(ls) < 2:
        return None, ok, det
    e = np.array(e)
    big_l = np.array([l * (l + 1) for l in ls], dtype=float)
    w = np.array([2 * l + 1 for l in ls], dtype=float)
    lm, em = np.average(big_l, weights=w), np.average(e, weights=w)
    slope = np.sum(w * (big_l - lm) * (e - em)) / np.sum(w * (big_l - lm) ** 2)
    return -slope / hw, ok, det


STAGE6 = {(50, 70): (0.030941454473659768, 0.017798922501950917), (70, 100): (0.039183243762380325, 0.02965779036278988),
          (82, 126): (0.03576482862452686, 0.020600435425827058), (92, 146): (0.03798285238959418, 0.025566579211442637)}


def bound_r2(a, depth, l, nr):
    rr = float(r0_fcc) * a ** (1 / 3)
    rb = rr + 8 * float(lam)
    n = int(rb * nst.NGRID_PER_FM)
    h = rb / (n + 1)
    r = h * np.arange(1, n + 1)
    v = -depth * st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    diag = hb2m / h ** 2 + v + hb2m * l * (l + 1) / (2.0 * r ** 2)
    off = np.full(n - 1, -hb2m / (2.0 * h ** 2))
    ev, vec = np.linalg.eigh(np.diag(diag) + np.diag(off, 1) + np.diag(off, -1))
    if ev[nr] >= 0:
        return None, float(ev[nr])
    u = vec[:, nr]
    p = u * u / np.sum(u * u)
    fsh = st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    return {"r2": float(np.sum(p * r * r)), "f": float(np.sum(p * fsh)), "p": p, "r": r}, float(ev[nr])


out = {}
for (z, n), (d_p0, d_p1) in STAGE6.items():
    a = z + n
    bpa = float((te.strong_contact_budget_mev(z, n) - ce.coulomb_energy_mev(z, a)) / a)
    hw = hbar_omega(a)
    zq = float((z - 1) * ce.alpha_em_hbar_c_mev_fm())
    r_c = float(ce.nuclear_radius_fm(a, "q0sq"))
    kappa = zq / (2 * r_c ** 3)
    nf = fermi_shell(z)
    depth = fermi_energy(r0_fcc, mp.mpf(z) / a) + bpa  # P1 well
    ls = list(range(nf % 2, nf + 1, 2))
    r2, es, ok = [], [], True
    for l in ls:
        x, e = bound_r2(a, depth, l, (nf - l) // 2)
        r2.append(x)
        es.append(e)
        ok &= x is not None
    row = {"kappa_C_MeV_fm2": kappa, "hw_MeV": hw, "l": ls, "E_MeV": es, "D_P0": d_p0, "D_P1": d_p1}
    if ok:
        vc0 = 1.5 * zq / r_c
        exp_f = []
        exp_vc = []
        for x in r2:
            rr_ = x["r"]
            vc = np.where(rr_ <= r_c, zq * (3 - (rr_ / r_c) ** 2) / (2 * r_c), zq / rr_)
            exp_f.append(x["f"])
            exp_vc.append(float(np.sum(x["p"] * (vc - vc0))))
        r2 = [x["r2"] for x in r2]
        big_l = np.array([l * (l + 1) for l in ls], float)
        w = np.array([2 * l + 1 for l in ls], float)
        y = np.array(r2)
        lm, ym = np.average(big_l, weights=w), np.average(y, weights=w)
        slope = np.sum(w * (big_l - lm) * (y - ym)) / np.sum(w * (big_l - lm) ** 2)
        d_c = kappa * slope / hw
        exc = d_p0 - d_p1
        def sl(vals):
            yv = np.array(vals)
            ymv = np.average(yv, weights=w)
            return float(np.sum(w * (big_l - lm) * (yv - ymv)) / np.sum(w * (big_l - lm) ** 2))
        d_depth = vc0 * sl(exp_f) / hw
        d_coul = -sl(exp_vc) / hw
        d_full = d_depth + d_coul
        row["r2_fm2"] = r2
        row.update({"S_N_r2_fm2": slope, "dD_C": d_c, "excess": exc, "rel_miss": (d_c - exc) / exc,
                    "stage7prime": {"V_C0_MeV": vc0, "dD_depth": d_depth, "dD_coulomb": d_coul, "dD_full": d_full,
                                    "rel_miss": (d_full - exc) / exc}})
        print("   7':", f"dD_depth={d_depth:.5f} dD_coul={d_coul:.5f} full={d_full:.5f} excess={exc:.5f} miss={(d_full-exc)/exc:+.1%}")
        print(z, n, f"kappa={kappa:.4f} S_N={slope:.4f} dD_C={d_c:.5f} excess={exc:.5f} miss={(d_c-exc)/exc:+.2%}", [round(v, 2) for v in r2])
    else:
        row["note"] = "a P1 Fermi-shell level is unbound: first order undefined"
        print(z, n, "unbound level", es)
        r2 = [None if x is None else x["r2"] for x in r2]
        row["r2_fm2"] = r2
    out[f"{z}_{n}"] = row
(HERE / "dn2m-stage7-coulomb-l2-first-order.result.json").write_text(json.dumps(out, indent=1, default=str))
