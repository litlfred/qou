#!/usr/bin/env python3
# float64_declared: finite-difference radial levels (as nuclear_shell_term.py); constants from the 95-dps corpus.
"""dn2m stage 6'''' (qou-dn2m): proton l^2 decomposition P0/P1/P2.

Preregistered in PREREGISTRATION_dn2m_stage6fifth_finite_size_proton_coulomb.md. Reads no AME value.
Run from computations/: python3 nuclear/dn2m_stage6_well_depth_probe.py
"""
import json
import os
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

TEST = [(50, 70), (70, 100), (82, 126), (92, 146)]
CHAMBER = (float(mp.mpf("0.020137")), float(mp.mpf("0.025560")))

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



_PC = {}


DR = float(os.environ.get('S6_DR', '0.01'))
XI = {'S1': 1.5, 'S2': 2.0}


def diffuse_coulomb(zq, rd, dr=None):
    dr = DR if dr is None else dr
    """Exact Poisson potential of rho ~ fold_shape(r, rd, RANGE), total charge zq; returns (r, V) on a grid."""
    key = (round(zq, 9), round(rd, 9), dr)
    if key in _PC:
        return _PC[key]
    rmax = rd + 14 * float(lam)
    r = np.arange(dr / 2, rmax, dr)
    rho = st.fold_shape(r, rd, nst.RANGE)
    q_in = np.cumsum(rho * r ** 2) * dr
    tot = q_in[-1]
    outer = (np.cumsum((rho * r)[::-1])[::-1]) * dr
    v = zq * (q_in / r + outer) / tot
    _PC[key] = (r, v, rmax)
    return _PC[key]


def coul_term(coul, r):
    zq, rc, kind = coul[:3]
    if kind == "screened":
        return np.where(r <= rc, zq * (3 - (r / rc) ** 2) / (2 * rc), zq / r) * np.exp(-r / (coul[3] * float(lam)))
    if kind == "ball":
        return np.where(r <= rc, zq * (3 - (r / rc) ** 2) / (2 * rc), zq / r)
    rg, vg, rmax = diffuse_coulomb(zq, rc)
    return np.where(r >= rmax, zq / r, np.interp(r, rg, vg))


def well_potential(a, r0, depth, coul, r):
    rr = float(r0) * a ** (1 / 3)
    v = -depth * st.fold_shape(r, rr, nst.RANGE) / st.fold_shape(np.array([0.0]), rr, nst.RANGE)[0]
    if coul is not None:
        v = v + coul_term(coul, r)
    return v


def phase_shifts(a, r0, depth, l, coul, energies, extra=0.0):
    """delta_l(E) by Numerov outward integration matched to Coulomb F_l, G_l (eta = 0 for neutrons)."""
    rr = float(r0) * a ** (1 / 3)
    rc = (coul[1] + (14 * float(lam) if coul[2] == 'diffuse' else 12 * coul[3] * float(lam) if coul[2] == 'screened' else 0.0)) if coul is not None else 0.0
    zq = coul[0] if (coul is not None and coul[2] != 'screened') else 0.0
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
            fine = lo + (hi - lo) * np.arange(201, dtype=float) / 200
            dfn = phase_shifts(a, r0, depth, l, coul, fine, extra)
            dfd = np.gradient(dfn, fine)
            j = max(range(len(dfd)), key=lambda idx: dfd[idx])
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
        v = v + coul_term(coul, r)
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


CK = HERE / ("dn2m-stage6fifth.checkpoint.json" if os.environ.get("S6_IDX") is None else f"dn2m-stage6fifth.checkpoint.{os.environ['S6_IDX']}{('' if os.environ.get('S6_MODE','main')=='main' else '.S')}{('' if float(os.environ.get('S6_DR','0.01'))==0.01 else '.dr'+os.environ['S6_DR'])}.json")
ck = json.loads(CK.read_text()) if CK.exists() else {}
out = {"r0_fcc_fm": mp.nstr(r0_fcc, 12), "nuclides": {}}
import os
IDX = os.environ.get('S6_IDX')
MODE = os.environ.get('S6_MODE', 'main')
TAG = ('' if MODE == 'main' else '.S') + ('' if DR == 0.01 else f'.dr{DR}')
for z, n in (TEST if IDX is None else [TEST[int(IDX)]]):
    a = z + n
    bpa = float((te.strong_contact_budget_mev(z, n) - ce.coulomb_energy_mev(z, a)) / a)
    hw = hbar_omega(a)
    rc = float(ce.nuclear_radius_fm(a, "q0sq"))
    rw = float(r0_fcc) * a ** (1 / 3)
    zq = float((z - 1) * ce.alpha_em_hbar_c_mev_fm())
    row = {"B_pre_over_A_MeV": bpa, "hw_MeV": hw, "R_C_fm": rc, "R_well_fm": rw}
    for sp, m in (("N", n), ("Z", z)):
        if sp == 'N' and (MODE == 'S' or DR != 0.01):
            continue
        nf = fermi_shell(m)
        ef_t = fermi_energy(r0_fcc, mp.mpf(m) / a)
        if sp == "N":
            variants = {"ref": (ef_t + bpa, None)}
        else:
            variants = {}
            if MODE == "S":
                for vn in ("S1", "S2"):
                    variants[vn] = (ef_t + bpa + 1.5 * zq / rc, (zq, rc, "screened", XI[vn]))
            else:
              for vn, rd in (("F0", rc), ("F2", rw)):
                rg, vg, _ = diffuse_coulomb(zq, rd)
                rg2, vg2, _ = diffuse_coulomb(zq, rd, DR / 2)
                v0, v02 = float(np.interp(0.0, rg, vg)), float(np.interp(0.0, rg2, vg2))
                row[f"V0_{vn}"] = [v0, v02, abs(v0 - v02) / v0]
                variants[vn] = (ef_t + bpa + v0, (zq, rd, "diffuse"))
        for vn, (depth, coul) in variants.items():
            key = f"{z}_{n}_{sp}_{vn}"
            if key not in ck:
                d_f, ok, det = shell_projection(a, r0_fcc, depth, nf, hw, coul)
                ck[key] = {"fermi_shell": nf, "V_MeV": depth, "D_F": d_f, "ok": ok, "levels": det}
                CK.write_text(json.dumps(ck, default=str))
            r = ck[key]
            row[f"{sp}_{vn}"] = r
            print(key, "D_F=", r["D_F"], {l: (v["kind"][0], None if v["E"] is None else round(v["E"], 3)) for l, v in r["levels"].items()}, flush=True)
    out["nuclides"][f"{z}_{n}"] = row
(HERE / ("dn2m-stage6fifth-finite-size-coulomb.result.json" if IDX is None else f"dn2m-stage6fifth.part{IDX}{TAG}.json")).write_text(json.dumps(out, indent=1, default=str))
