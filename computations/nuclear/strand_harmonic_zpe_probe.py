#!/usr/bin/env python3
# polynomial_q_not_applicable: zero-point sum of the strand-network operator m^2 I + L on FCC contact graphs, evaluated at the proton-pinned q0; scored against AME2020 at the comparison boundary only.
"""strand_harmonic_zpe_probe.py — target 5, step 7 (issue #21591).

Preregistration: PREREGISTRATION_strand_harmonic_zpe.md (committed before this file ran).

1. For A = 2..340 sites (producer FCC shell ordering), the contact graph (squared distance 2) and the
   strand-network operator K = m^2 I + L, m^2 = (q-1)^2/q (massive Kenyon chain mass; Lean
   QOU.Nuclear.StrandHarmonic). Z(A) = (1/2) sum sqrt(eig K), tr sqrt(K) by the Denman-Beavers
   matrix square-root iteration in 240-bit arb (python-flint), stopped when the trace settles
   (change < 1e-45), then checked: max|Y^2 - K| < 1e-40.
2. z_v from a leptodermous least-squares fit of the model's own Z(A), A = 100..340; dZ = Z - z_v A.
3. Scores readings F (full) and S (finite-size) under three named size premises against the
   recoil-free arm L1 of the wave-2 model. No parameter is chosen against data.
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

A_MAX = 340
CACHE = Path("/tmp/strand_harmonic_Z_cache.json")


def zpe_table(q: mp.mpf) -> dict[int, mp.mpf]:
    flint.ctx.prec = 240
    m2 = flint.arb(mp.nstr((q - 1) ** 2 / q, 70))
    pts = build_fcc_shell_ordering(A_MAX, layers=False)
    cache = {}
    if CACHE.exists():
        cache = {int(k): v for k, v in json.loads(CACHE.read_text()).items()}
    out = {}
    t0 = time.monotonic()
    for a in range(2, A_MAX + 1):
        if a in cache:
            out[a] = mp.mpf(cache[a])
            continue
        lap = [[0] * a for _ in range(a)]
        for i in range(a):
            for j in range(i):
                if sum((pts[i][k] - pts[j][k]) ** 2 for k in range(3)) == 2:
                    lap[i][j] = lap[j][i] = -1
                    lap[i][i] += 1
                    lap[j][j] += 1
        for i in range(a):
            lap[i][i] = flint.arb(lap[i][i]) + m2
        kmat = flint.arb_mat(lap)
        # tr sqrt(K) by the Denman-Beavers iteration (K >= m^2 > 0, so it converges); stop once
        # max |Y^2 - K| < 1e-40 (the iteration is quadratically convergent, then numerically unstable).
        y = kmat
        zm = flint.arb_mat(a, a, [1 if i == j else 0 for i in range(a) for j in range(a)])
        half = flint.arb("0.5")
        prev = None
        for _ in range(40):
            yi, zi = y.inv(), zm.inv()
            y, zm = (y + zi) * half, (zm + yi) * half
            tr = sum((y[i, i] for i in range(a)), flint.arb(0))
            if prev is not None and abs((tr - prev).mid()) < flint.arb("1e-45"):
                break
            prev = tr
        r = y * y - kmat
        if max(abs(r[i, j]).upper() for i in range(a) for j in range(a)) >= flint.arb("1e-40"):
            raise SystemExit(f"Denman-Beavers residual max|Y^2 - K| not below 1e-40 at A={a}")
        s = flint.arb(0)
        for i in range(a):
            s += y[i, i]
        val = (s / 2).str(30, radius=False)
        cache[a] = val
        out[a] = mp.mpf(val)
        if a % 10 == 0:
            CACHE.write_text(json.dumps({str(k): v for k, v in cache.items()}))
            print(f"A={a} Z={mp.nstr(out[a], 12)} elapsed={time.monotonic() - t0:.0f}s", flush=True)
    CACHE.write_text(json.dumps({str(k): v for k, v in cache.items()}))
    return out


def bulk_zpe_per_site(m2: mp.mpf, n: int) -> mp.mpf:
    """(1/2) <sqrt(m^2 + mu(k))> over the Brillouin zone of the FCC lattice with nearest neighbours
    (+-1, +-1, 0) and permutations: mu(k) = 12 - 4(c_x c_y + c_y c_z + c_z c_x). Periodic midpoint rule
    on [0, 2 pi)^3 with n points per axis (each BZ point counted equally)."""
    c = [mp.cos(2 * mp.pi * (j + mp.mpf(1) / 2) / n) for j in range(n)]
    acc = mp.mpf(0)
    for i in range(n):
        for j in range(n):
            cij = c[i] * c[j]
            for k in range(n):
                acc += mp.sqrt(m2 + 12 - 4 * (cij + c[j] * c[k] + c[k] * c[i]))
    return acc / n ** 3 / 2


def main() -> int:
    t0 = time.monotonic_ns()
    set_compute_dps(60)
    q = mp.mpf(q_at())
    Z = zpe_table(q)
    third = mp.mpf(1) / 3
    # leptodermous fit of the model's own Z(A), A = 100..A_MAX, basis A, A^(2/3), A^(1/3), 1
    span = list(range(100, A_MAX + 1))
    order = 4
    mat = mp.matrix(order, order)
    rhs = mp.matrix(order, 1)
    for a in span:
        bas = [mp.mpf(a) ** (1 - k * third) for k in range(order)]
        for i in range(order):
            rhs[i] += bas[i] * Z[a]
            for j in range(order):
                mat[i, j] += bas[i] * bas[j]
    coef = mp.lu_solve(mat, rhs)
    z_v = coef[0]
    dZ = {a: Z[a] - z_v * a for a in Z}

    # POST-HOC (not preregistered): the 4-term leptodermous fit of Z over A = 100..340 is ill-conditioned
    # (z_v = 4.10 against Z/A = 1.52 at A = 340), so the preregistered split overstates |dZ|. The bulk
    # per-site zero-point sum is derivable directly from the infinite FCC lattice; use it as a labelled
    # post-hoc split. Nothing here enters the preregistered verdicts.
    m2_mp = (q - 1) ** 2 / q
    zb_48 = bulk_zpe_per_site(m2_mp, 48)
    zb_96 = bulk_zpe_per_site(m2_mp, 96)
    dZb = {a: Z[a] - zb_96 * a for a in Z}

    # wave-2 recoil-free rows (z, n, a, B_model - B_AME, in_2542) and B_AME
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

    m_e = mp.mpf("0.51099895069")
    units = {
        "U1_oscillator_hw_BM": lambda a: mp.mpf("43.22663600872617758580124046066361115") * mp.mpf(a) ** (-third),
        "U2_bond_curvature_hbar_c_over_d": lambda a: mp.mpf("27.73"),
        "U3_E_osc_m_e_over_q_minus_1_sq": lambda a: m_e / (q - 1) ** 2,
    }

    def bands(err_rows):
        out = {}
        for name, lo, hi in [("A_2_16", 2, 16), ("A_17_56", 17, 56), ("A_57_150", 57, 150), ("A_151_270", 151, 270), ("all", 2, 400)]:
            s = sorted(abs(e) for a, e in err_rows if lo <= a <= hi)
            out[name] = mp.nstr(s[len(s) // 2] * 100, 6) if s else None
        return out

    table = {"L1_baseline": bands([(r[2], (r[3] - r[4]) / r[4]) for r in rows])}
    for uname, uf in units.items():
        table[f"F_{uname}"] = bands([(r[2], (r[3] - uf(r[2]) * Z[r[2]] - r[4]) / r[4]) for r in rows])
        table[f"S_{uname}"] = bands([(r[2], (r[3] - uf(r[2]) * dZ[r[2]] - r[4]) / r[4]) for r in rows])

    post_hoc = {}
    for uname, uf in units.items():
        post_hoc[f"Sbulk_{uname}"] = bands([(r[2], (r[3] - uf(r[2]) * dZb[r[2]] - r[4]) / r[4]) for r in rows])

    # Z3 shape test over heavy bands
    hb = [(57, 99), (100, 149), (150, 199), (200, 239), (240, 299)]
    xs, ys = [], []
    for lo, hi in hb:
        sel = [r for r in rows if lo <= r[2] <= hi]
        ys.append(mp.fsum(r[3] - r[4] for r in sel) / len(sel))
        xs.append(mp.fsum(abs(dZ[r[2]]) for r in sel) / len(sel))
    xb = []
    for lo, hi in hb:
        sel = [r for r in rows if lo <= r[2] <= hi]
        xb.append(mp.fsum(abs(dZb[r[2]]) for r in sel) / len(sel))

    def pearson(u, v):
        mu_, mv_ = mp.fsum(u) / len(u), mp.fsum(v) / len(v)
        return mp.fsum((x - mu_) * (y - mv_) for x, y in zip(u, v)) / mp.sqrt(
            mp.fsum((x - mu_) ** 2 for x in u) * mp.fsum((y - mv_) ** 2 for y in v))
    corr_b = pearson(xb, ys)
    mx, my = mp.fsum(xs) / 5, mp.fsum(ys) / 5
    corr = mp.fsum((x - mx) * (y - my) for x, y in zip(xs, ys)) / mp.sqrt(
        mp.fsum((x - mx) ** 2 for x in xs) * mp.fsum((y - my) ** 2 for y in ys))

    base_all = mp.mpf(table["L1_baseline"]["all"])
    base_h = mp.mpf(table["L1_baseline"]["A_151_270"])
    base_l = mp.mpf(table["L1_baseline"]["A_2_16"])
    preds = {
        "Z1_dZ_negative_all_A_ge_57": all(dZ[a] < 0 for a in range(57, A_MAX + 1)),
        "Z2_full_worse_all_units": all(mp.mpf(table[f"F_{u}"]["all"]) > base_all for u in units),
        "Z3_shape_corr_ge_0p8": corr >= mp.mpf("0.8"),
        "Z4_no_combo_beats_heavy_keeping_light": not any(
            mp.mpf(table[k]["A_151_270"]) < base_h and mp.mpf(table[k]["A_2_16"]) <= base_l
            for k in table if k != "L1_baseline"),
    }

    from witness_base import WitnessBuilder  # noqa: E402

    wb = WitnessBuilder("strand-harmonic-zpe", engine="python-flint+mpmath", output_dir=HERE)
    wb.set_description(
        "Target 5 step 7: zero-point sum of the strand-network operator m^2 I + L (m^2 = (q-1)^2/q) on the "
        "FCC contact graph of every A, its bulk/finite split, and the full and finite-size readings under three "
        "named size premises, scored against AME2020. Nothing wired."
    )
    wb.set_content_block("prop:colour-ladder-massive-kenyon-chain")
    wb.add_parameter("work_dps", 60)
    wb.add_parameter("arb_prec_bits", 240)
    wb.add_parameter("duration_ms", int((time.monotonic_ns() - t0) // 1_000_000))
    wb.add_data("preregistration", "computations/nuclear/PREREGISTRATION_strand_harmonic_zpe.md")
    wb.add_data("lean", "QOU.Nuclear.StrandHarmonic.energy_pos")
    wb.add_data("anti_fit_protocol", {"fitted_parameters_to_data": 0, "selected": "none", "q0Anchor": "proton",
                                      "note": "z_v is a least-squares fit of the model's own Z(A), never of AME; the three size premises are named, not chosen"})
    wb.add_data("strand_mass_sq", mp.nstr((q - 1) ** 2 / q, 30))
    wb.add_data("Z_by_A", {str(a): mp.nstr(Z[a], 20) for a in sorted(Z)})
    wb.add_data("leptodermous_Z_coefficients", [mp.nstr(c, 15) for c in coef])
    wb.add_data("dZ_by_A", {str(a): mp.nstr(dZ[a], 12) for a in sorted(dZ)})
    wb.add_data("heavy_band_shape", {"mean_abs_dZ": [mp.nstr(x, 10) for x in xs], "mean_signed_residual_MeV": [mp.nstr(y, 10) for y in ys],
                                     "pearson": mp.nstr(corr, 10)})
    wb.add_data("median_abs_error_pct", table)
    wb.add_data("post_hoc_derived_bulk_split", {
        "label": "POST-HOC, not preregistered; does not enter the verdicts",
        "reason": "4-term leptodermous fit of Z(A) over A=100..340 is ill-conditioned (z_v far above Z/A)",
        "z_bulk_per_site_N48": mp.nstr(zb_48, 15), "z_bulk_per_site_N96": mp.nstr(zb_96, 15),
        "dZ_bulk_by_A": {str(a): mp.nstr(dZb[a], 12) for a in sorted(dZb)},
        "heavy_band_mean_abs_dZ_bulk": [mp.nstr(x, 10) for x in xb], "pearson_vs_residual": mp.nstr(corr_b, 10),
        "median_abs_error_pct": post_hoc})
    wb.add_data("predictions", {k: bool(v) for k, v in preds.items()})
    wb.add_data("comparison_boundary_experimental", {"role": "experimental_comparison_target_only",
                                                     "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 030003, 2021)"})
    for k, v in preds.items():
        wb.add_assertion(k, "1" if v else "0", "1", "0", source="preregistered prediction (expected 1 = holds); computed = measured outcome, so a failed prediction shows passed=false")
    wb.save()
    print(json.dumps(table, indent=1))
    print(preds, "pearson", mp.nstr(corr, 6), "z_v", mp.nstr(z_v, 10))
    print("post-hoc z_bulk", mp.nstr(zb_48, 12), mp.nstr(zb_96, 12), "pearson", mp.nstr(corr_b, 6))
    print(json.dumps(post_hoc, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
