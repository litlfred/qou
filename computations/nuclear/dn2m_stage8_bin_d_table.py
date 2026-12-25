#!/usr/bin/env python3
# float64_declared: finite-difference radial levels (as nuclear_shell_term.py); constants from the 95-dps corpus.
"""dn2m stage 8 step 1 (qou-dn2m): bin D table (D_p, D_n) from the stage 6''' well.

Preregistered in PREREGISTRATION_dn2m_stage8_species_d_scored.md. Missing levels are left out of the projection. Reads no AME value.
Run from computations/: python3 nuclear/dn2m_stage8_bin_d_table.py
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
        zq, rc = coul
        v = v + np.where(r <= rc, zq * (3 - (r / rc) ** 2) / (2 * rc), zq / r)
    return v


def phase_shifts(a, r0, depth, l, coul, energies, extra=0.0):
    """delta_l(E) by Numerov outward integration matched to Coulomb F_l, G_l (eta = 0 for neutrons)."""
    rr = float(r0) * a ** (1 / 3)
    rc = coul[1] if coul is not None else 0.0
    zq = coul[0] if coul is not None else 0.0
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


def resonances(a, r0, depth, l, coul, extra=0.0, ps=None):
    """Phase-shift resonances. `ps` is the phase-shift routine (default: this module's well), so the stage-6 fourth
    and fifth probes reuse this one scan instead of carrying copies."""
    ps = phase_shifts if ps is None else ps
    es = np.arange(0.005, 30.0, 0.005)
    d = ps(a, r0, depth, l, coul, es, extra)
    dd = np.gradient(d, es)
    res = []
    for i in range(1, len(es) - 1):
        if dd[i] > dd[i - 1] and dd[i] >= dd[i + 1] and dd[i] > 0:
            lo, hi = es[i - 1], es[i + 1]
            fine = np.linspace(lo, hi, 201)
            dfn = ps(a, r0, depth, l, coul, fine, extra)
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
    ls = [l for l in ls if det[l]["E"] is not None]
    if len(ls) < 2:
        return None, ok, det
    e = np.array(e)
    big_l = np.array([l * (l + 1) for l in ls], dtype=float)
    w = np.array([2 * l + 1 for l in ls], dtype=float)
    lm, em = np.average(big_l, weights=w), np.average(e, weights=w)
    slope = np.sum(w * (big_l - lm) * (e - em)) / np.sum(w * (big_l - lm) ** 2)
    return -slope / hw, ok, det


import multiprocessing as mpr


def run(t):
    bin_, z, n, sp, a, depth, nf, hw, coul = t
    d_f, ok, det = shell_projection(a, r0_fcc, depth, nf, hw, coul)
    return {"bin": list(bin_), "Z": z, "N": n, "species": sp, "fermi_shell": nf, "D_F": d_f, "all_levels_exist": ok, "levels": det}


def main():
    BINS = [(100, 130), (130, 160), (160, 190), (190, 220), (220, 250), (250, 271)]
    w4 = json.loads((HERE / "dn2m-stage4-deformed-pairing.witness.json").read_text())["data"]["per_nuclide_minimum"]
    s_full = [(r["Z"], r["N"]) for r in w4]
    reps = []
    for lo, hi in BINS:
        inb = sorted([zn for zn in s_full if lo <= sum(zn) < hi], key=lambda zn: (sum(zn), zn[0]))
        a_list = sorted(sum(zn) for zn in inb)
        a_med = a_list[(len(a_list) - 1) // 2]
        at_a = sorted(zn for zn in inb if sum(zn) == a_med)
        reps.append(at_a[(len(at_a) - 1) // 2])
    tasks = []
    for (lo, hi), (z, n) in zip(BINS, reps):
        a = z + n
        bpa = float((te.strong_contact_budget_mev(z, n) - ce.coulomb_energy_mev(z, a)) / a)
        hw = hbar_omega(a)
        rc = float(ce.nuclear_radius_fm(a, "q0sq"))
        zq = float((z - 1) * ce.alpha_em_hbar_c_mev_fm())
        vc0 = 1.5 * zq / rc
        for sp, m in (("Z", z), ("N", n)):
            ef_t = fermi_energy(r0_fcc, mp.mpf(m) / a)
            depth, coul = (ef_t + bpa, None) if sp == "N" else (ef_t + bpa + vc0, (zq, rc))
            tasks.append(((lo, hi), z, n, sp, a, depth, fermi_shell(m), hw, coul))
    with mpr.Pool(4) as pool:
        res = pool.map(run, tasks)
    for r_ in res:
        print(r_["bin"], r_["Z"], r_["N"], r_["species"], r_["fermi_shell"], r_["D_F"], {l: (v["kind"][0], None if v["E"] is None else round(v["E"], 3)) for l, v in r_["levels"].items()}, flush=True)
    (HERE / "dn2m-stage8-bin-d-table.result.json").write_text(json.dumps({"bins": BINS, "representatives": reps, "rows": res}, indent=1, default=str))


if __name__ == "__main__":
    main()
