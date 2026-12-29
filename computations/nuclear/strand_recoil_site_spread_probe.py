#!/usr/bin/env python3
# polynomial_q_not_applicable: centre-of-mass mode and zero-point site spread of the strand-network operator m^2 I + L at the proton-pinned q0; scored against AME2020 at the comparison boundary only.
"""strand_recoil_site_spread_probe.py — target 5, step 8 (issue in the PR).

Preregistration: PREREGISTRATION_strand_recoil_site_spread.md (pushed before this file ran).

Recoil: the uniform vector is an exact eigenvector of K = m^2 I + L with eigenvalue m^2 (Lean
QOU.Nuclear.StrandHarmonic.energy_uniform), so the network's centre-of-mass mode has frequency m at
every A. Arms R_full (3/2) m E0 and R_kin (3/4) m E0, subtracted from B at every A.

Site spread: G = K^{-1/2} by Denman-Beavers in 240-bit arb. Per bond, per-component relative variance
sigma^2 = (hbar c)^2/(2 M c^2 E0) (G_aa + G_bb - 2 G_ab). Bond factor f = <exp(-(|d e + u| - d)/lam)>
over the 3-D Rice density, in closed form (erfc), checked once against quadrature. Nucleus factor =
mean over bonds; dB = (f - 1) B_model. Two corpus bond readings (lam = lbar_pi/2, lbar_pi), d = 1.5 lbar_pi.
No parameter is chosen against data.
"""
from __future__ import annotations

import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import _path_bridge  # noqa: E402, F401
from _precision import set_compute_dps  # noqa: E402
import mpmath as mp  # noqa: E402
import flint  # noqa: E402
from tetrahedral_3d_simplicial_binding import build_fcc_shell_ordering  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
import heavy_residual_shape_diagnostic as diag  # noqa: E402

A_MAX = 300
CACHE = Path("/tmp/strand_bondvar_cache.json")


def bond_tables(q: mp.mpf):
    """Per A: list of bond coefficients G_aa + G_bb - 2 G_ab (G = K^{-1/2}), and the R1 check."""
    flint.ctx.prec = 240
    m2 = flint.arb(mp.nstr((q - 1) ** 2 / q, 70))
    pts = build_fcc_shell_ordering(A_MAX, layers=False)
    cache = {}
    if CACHE.exists():
        cache = {int(k): v for k, v in json.loads(CACHE.read_text()).items()}
    out, r1_ok = {}, True
    t0 = time.monotonic()
    for a in range(2, A_MAX + 1):
        bonds = [(i, j) for i in range(a) for j in range(i)
                 if sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3)) == 2]
        lap = [[0] * a for _ in range(a)]
        for i, j in bonds:
            lap[i][j] = lap[j][i] = -1
            lap[i][i] += 1
            lap[j][j] += 1
        r1_ok = r1_ok and all(sum(row) == 0 for row in lap)  # K 1 = m^2 1 exactly
        if a in cache:
            out[a] = [mp.mpf(v) for v in cache[a]]
            continue
        for i in range(a):
            lap[i][i] = flint.arb(lap[i][i]) + m2
        kmat = flint.arb_mat(lap)
        y = kmat
        zm = flint.arb_mat(a, a, [1 if i == j else 0 for i in range(a) for j in range(a)])
        half = flint.arb("0.5")
        prev = None
        for _ in range(40):
            yi, zi = y.inv(), zm.inv()
            y, zm = (y + zi) * half, (zm + yi) * half
            tr = sum((zm[i, i] for i in range(a)), flint.arb(0))
            if prev is not None and abs((tr - prev).mid()) < flint.arb("1e-45"):
                break
            prev = tr
        res = zm * kmat * zm
        if max(abs(res[i, j] - (1 if i == j else 0)).upper() for i in range(a) for j in range(a)) >= flint.arb("1e-35"):
            raise SystemExit(f"Denman-Beavers residual max|G K G - I| not below 1e-35 at A={a}")
        vals = [(zm[i, i] + zm[j, j] - 2 * zm[i, j]).mid().str(30, radius=False) for i, j in bonds]
        cache[a] = vals
        out[a] = [mp.mpf(v) for v in vals]
        if a % 10 == 0:
            CACHE.write_text(json.dumps({str(k): v for k, v in cache.items()}))
            print(f"A={a} bonds={len(bonds)} elapsed={time.monotonic() - t0:.0f}s", flush=True)
    CACHE.write_text(json.dumps({str(k): v for k, v in cache.items()}))
    return out, r1_ok


def bond_factor(d: mp.mpf, lam: mp.mpf, s2: mp.mpf) -> mp.mpf:
    """<exp(-(r - d)/lam)>, r = |d e + u|, u ~ N(0, s2 I_3) (Rice density), closed form."""
    s = mp.sqrt(s2)

    def inner(c):
        mu = c - s2 / lam
        return mp.exp((mu ** 2 - c ** 2) / (2 * s2)) * (
            s2 * mp.exp(-mu ** 2 / (2 * s2)) + mu * s * mp.sqrt(mp.pi / 2) * mp.erfc(-mu / (s * mp.sqrt(2))))
    return mp.exp(d / lam) * (inner(d) - inner(-d)) / (d * s * mp.sqrt(2 * mp.pi))


def bond_factor_quad(d, lam, s2):
    s = mp.sqrt(s2)

    def dens(r):
        return r / (d * s * mp.sqrt(2 * mp.pi)) * (mp.exp(-(r - d) ** 2 / (2 * s2)) - mp.exp(-(r + d) ** 2 / (2 * s2)))
    return mp.quad(lambda r: mp.exp(-(r - d) / lam) * dens(r), [0, d, d + 20 * s, mp.inf])


def main() -> int:
    t0 = time.monotonic_ns()
    set_compute_dps(60)
    q = mp.mpf(q_at())
    m = mp.sqrt((q - 1) ** 2 / q)
    BV, r1_ok = bond_tables(q)

    text = diag.base.SRC.read_text(encoding="utf-8")
    hooks = list(diag.HOOKS)
    hooks[-1] = (
        "            sgn_pct = (bp - b_ame) / b_ame * hundred\n",
        "            sgn_pct = (bp - b_ame) / b_ame * hundred\n"
        "            RESID.setdefault(arm_id, []).append((z, n, a, bp, b_ame, in_2542))\n",
    )
    for old, new in hooks:
        if text.count(old) != 1:
            raise SystemExit(f"hook anchor matched {text.count(old)} times: {old[:60]!r}")
        text = text.replace(old, new)
    ns: dict = {"__name__": "wave2_hooked", "__file__": str(diag.base.SRC), "LH_ARMS": diag.ARMS, "RESID": {}, "DUMP": {}}
    exec(compile(text, str(diag.base.SRC) + " [hooked]", "exec"), ns)
    ns["LH_ARMS"] = diag.ARMS
    ns["main"]()
    rows = [r for r in ns["RESID"]["L1_no_recoil"] if r[5]]
    if max(r[2] for r in rows) > A_MAX:
        raise SystemExit("row A above A_MAX")

    third = mp.mpf(1) / 3
    m_e = mp.mpf("0.51099895069")
    units = {
        "U1": lambda a: mp.mpf("43.22663600872617758580124046066361115") * mp.mpf(a) ** (-third),
        "U2": lambda a: mp.mpf("27.73"),
        "U3": lambda a: m_e / (q - 1) ** 2,
    }
    hbarc = mp.mpf("197.3269804")
    M = mp.mpf("938.918")
    lbar = hbarc / mp.mpf("139.57039")
    d = mp.mpf(3) / 2 * lbar
    lams = {"B1": lbar / 2, "B2": lbar}

    # closed form vs quadrature, one check
    chk = abs(bond_factor(d, lbar, mp.mpf("0.3")) - bond_factor_quad(d, lbar, mp.mpf("0.3")))
    if chk > mp.mpf("1e-25"):
        raise SystemExit(f"closed-form bond factor disagrees with quadrature: {chk}")

    def bands(err_rows):
        out = {}
        for name, lo, hi in [("A_2_16", 2, 16), ("A_17_56", 17, 56), ("A_57_150", 57, 150), ("A_151_270", 151, 270), ("all", 2, 400)]:
            s = sorted(abs(e) for a, e in err_rows if lo <= a <= hi)
            out[name] = mp.nstr(s[len(s) // 2] * 100, 6) if s else None
        return out

    table = {"L1_baseline": bands([(r[2], (r[3] - r[4]) / r[4]) for r in rows])}
    shifts = {}
    for uname, uf in units.items():
        for rname, coef in (("R_full", mp.mpf(3) / 2), ("R_kin", mp.mpf(3) / 4)):
            k = f"{rname}_{uname}"
            table[k] = bands([(r[2], (r[3] - coef * m * uf(r[2]) - r[4]) / r[4]) for r in rows])

    fbar, fmin, fmax = {}, {}, {}
    set_compute_dps(30)
    for bname, lam in lams.items():
        for uname, uf in units.items():
            k = f"S_{bname}_{uname}"
            fbar[k], lo_, hi_ = {}, None, None
            for a in sorted({r[2] for r in rows}):
                pref = hbarc ** 2 / (2 * M * uf(a))
                fs = [bond_factor(d, lam, pref * g) for g in BV[a]]
                fbar[k][a] = mp.fsum(fs) / len(fs)
                lo_ = min(fs) if lo_ is None else min(lo_, min(fs))
                hi_ = max(fs) if hi_ is None else max(hi_, max(fs))
            fmin[k], fmax[k] = lo_, hi_
            table[k] = bands([(r[2], (r[3] + (fbar[k][r[2]] - 1) * r[3] - r[4]) / r[4]) for r in rows])
            shifts[k] = {}
            for lo, hi in [(57, 99), (100, 149), (150, 199), (200, 239), (240, 299)]:
                sel = [r for r in rows if lo <= r[2] <= hi]
                shifts[k][f"{lo}_{hi}"] = mp.nstr(mp.fsum((fbar[k][r[2]] - 1) * r[3] for r in sel) / len(sel), 8)
    set_compute_dps(60)

    base_all = mp.mpf(table["L1_baseline"]["all"])
    base_h = mp.mpf(table["L1_baseline"]["A_151_270"])
    base_l = mp.mpf(table["L1_baseline"]["A_2_16"])

    def meets(k):
        t = table[k]
        return mp.mpf(t["A_2_16"]) <= base_l and mp.mpf(t["A_151_270"]) < base_h and mp.mpf(t["all"]) < base_all
    rkeys = [k for k in table if k.startswith("R_")]
    skeys = [k for k in table if k.startswith("S_")]
    s4 = abs(mp.mpf(shifts["S_B2_U2"]["200_239"])) > mp.mpf("1.5") * abs(mp.mpf(shifts["S_B2_U2"]["57_99"]))
    preds = {
        "R1_uniform_is_eigenvector_all_A": r1_ok,
        "R2_full_U2_U3_heavy_below_baseline": all(mp.mpf(table[f"R_full_{u}"]["A_151_270"]) < base_h for u in ("U2", "U3")),
        "R3_every_recoil_arm_worsens_light": all(mp.mpf(table[k]["A_2_16"]) > base_l for k in rkeys),
        "R4_no_recoil_arm_meets_target5": not any(meets(k) for k in rkeys),
        "S1_B1_every_bond_strengthened": all(fmin[f"S_B1_{u}"] > 1 for u in units),
        "S2_B2_every_bond_weakened": all(fmax[f"S_B2_{u}"] < 1 for u in units),
        "S3_no_spread_arm_meets_target5": not any(meets(k) for k in skeys),
        "S4_B2_U2_shift_volume_like": s4,
    }

    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("strand-recoil-site-spread", engine="python-flint+mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 8: the strand network's centre-of-mass mode (eigenvalue exactly m^2) as a recoil term, and the "
        "anisotropic zero-point site spread of each bond under two corpus bond readings, each under three named energy "
        "units, scored against AME2020 on the recoil-free wave-2 arm. Nothing wired."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("arb_prec_bits", 240)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_strand_recoil_site_spread.md")
    wb.add_data("lean", "QOU.Nuclear.StrandHarmonic.energy_uniform")
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "selected": "none", "q0Anchor": "proton",
                                      "note": "three energy units and two bond readings are named premises; every combination reported"})
    wb.add_data("strand_mass_m", mp.nstr(m, 30))
    wb.add_data("recoil_MeV", {f"{r}_{u}": mp.nstr(c * m * units[u](100), 12) + (" at A=100" if u == "U1" else "")
                               for r, c in (("R_full", mp.mpf(3) / 2), ("R_kin", mp.mpf(3) / 4)) for u in units})
    wb.add_data("bond_geometry_fm", {"lbar_pi": mp.nstr(lbar, 15), "d": mp.nstr(d, 15),
                                     "lam_B1": mp.nstr(lams["B1"], 15), "lam_B2": mp.nstr(lams["B2"], 15)})
    wb.add_data("bond_factor_range", {k: [mp.nstr(fmin[k], 12), mp.nstr(fmax[k], 12)] for k in fmin})
    wb.add_data("spread_mean_shift_MeV_by_band", shifts)
    wb.add_data("median_abs_error_pct", table)
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021); CODATA 2022 nucleon masses; PDG m_pi (CAL-3)"})
    for k, v in preds.items():
        wb.add_assertion(k, "1" if v else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save()
    print(json.dumps(table, indent=1))
    print(json.dumps(shifts, indent=1))
    print({k: (mp.nstr(fmin[k], 8), mp.nstr(fmax[k], 8)) for k in fmin})
    print(preds)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
