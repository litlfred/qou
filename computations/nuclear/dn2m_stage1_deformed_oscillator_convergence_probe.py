#!/usr/bin/env python3
# polynomial_q_not_applicable: dn2m stage-1 model diagnostic (qou-dn2m): boundedness, N_max convergence and Strutinsky plateau of the full deformed-oscillator spectrum on arm_4's spin-orbit and l^2 strengths; q0 enters only through C_K.
# float64_declared: model-only diagnostic, binary64 eigenvalues with the a-posteriori bound of PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md section 1.
"""
dn2m_stage1_deformed_oscillator_convergence_probe.py: bean qou-dn2m, stage 1.

Preregistered before its first run in
`computations/nuclear/PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md` (commit c9f1fd8a8).
No AME quantity is read: the model is compared with itself.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
import numpy as np  # noqa: E402
from multiprocessing import Pool  # noqa: E402
from scipy.linalg import eigh as _eigh  # noqa: E402

import deformed_oscillator_dn2 as dho  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

N_START = 13
N_CAP = int(os.environ.get("QOU_DN2M_NCAP", "32"))  # preregistered 32; env only for smoke tests (witness records it)
TOL_KEV = 1.0
HW0_AMIN_MEV = 7.7134242078  # C1 witness hw0 at A = 176 (prereg section 3); converts the tolerance only
PARTICLE_NUMBERS = list(range(70, 91)) + list(range(96, 128))  # C1 witness grid.particle_numbers (53)
PLATEAU_WIDTHS = [0.80 + 0.05 * k for k in range(17)]
PLATEAU_LEN = 0.30
PLATEAU_TOL_KEV = 100.0
CORNERS = [(0.35, g, b4) for g in (0.0, 20.0, 40.0, 60.0) for b4 in (-0.08, 0.12)]


def _strs(x: Any) -> Any:
    """Serialise binary64 diagnostics as 17-significant-digit strings (no raw float64 in the witness)."""
    if isinstance(x, float):
        return mp.nstr(mp.mpf(x), 17)
    if isinstance(x, dict):
        return {k: _strs(v) for k, v in x.items()}
    if isinstance(x, (list, tuple)):
        return [_strs(v) for v in x]
    return x


def lowest(h: np.ndarray) -> float:
    return float(_eigh(h, eigvals_only=True, subset_by_index=[0, 0], driver="evr")[0])


def _plateau_worker(args: tuple) -> tuple[int, int]:
    lv, order_c, cand = args
    curves = {m: [] for m in PARTICLE_NUMBERS}
    for gs in PLATEAU_WIDTHS:
        row_gs = dho.shell_corrections(lv, PARTICLE_NUMBERS, gs, order_c)
        for m in PARTICLE_NUMBERS:
            curves[m].append(row_gs[m] * HW0_AMIN_MEV * 1000)
    hits = 0
    for cv in curves.values():
        found = False
        for i0 in range(len(PLATEAU_WIDTHS)):
            for i1 in range(i0, len(PLATEAU_WIDTHS)):
                w0, w1 = PLATEAU_WIDTHS[i0], PLATEAU_WIDTHS[i1]
                if w1 - w0 < PLATEAU_LEN - 1e-9 or not (w0 - 1e-9 <= cand <= w1 + 1e-9):
                    continue
                seg = cv[i0:i1 + 1]
                if max(seg) - min(seg) <= PLATEAU_TOL_KEV:
                    found = True
                    break
            if found:
                break
        hits += found
    return hits, len(curves)


def grid_points() -> list[tuple[float, float, float]]:
    b2s = [k / 20 for k in range(8)]
    gs = [0.0, 20.0, 40.0, 60.0]
    b4s = [k / 100 for k in (-8, -4, 0, 4, 8, 12)]
    out = []
    for b2 in b2s:
        for g in (gs if b2 > 0 else [0.0]):
            for b4 in b4s:
                out.append((b2, g, b4))
    assert len(out) == 174
    return out


def main() -> int:
    t0 = time.monotonic_ns()
    q0 = q_at(40)
    with mp.workdps(40):
        hs = q0 - 1 / q0
        qn = lambda m: (q0 ** m - q0 ** (-m)) / hs  # noqa: E731
        c_k = float(mp.sqrt(qn(2) * qn(3) / qn(4)) * (q0 - 1) / 2)
    d_l2 = 11 / 500
    tol = TOL_KEV / 1000 / HW0_AMIN_MEV  # in hbar*omega_0 units
    grid = grid_points()
    order = sorted(range(len(grid)), key=lambda i: (-grid[i][0], -abs(grid[i][2]), -grid[i][1], i))

    print(f"building operators to N_cap = {N_CAP} ...", flush=True)
    ops = {par: dho.operators(N_CAP, par) for par in (1, -1)}
    offs = {par: dho.shell_offsets(ops[par]["states"], N_CAP) for par in (1, -1)}
    print(f"  dims {[len(ops[p]['states']) for p in (1, -1)]} ({(time.monotonic_ns() - t0) // 10**9} s)", flush=True)

    # ---- S1a: potential positivity, both kappa
    th = np.linspace(0, np.pi, 361)
    ph = np.linspace(0, 2 * np.pi, 721)
    T, P = np.meshgrid(th, ph, indexing="ij")
    s1a: dict[str, Any] = {}
    s_of: dict[int, float] = {}
    for kappa, name in ((1.0, "kappa1_primary"), (4.0, "kappa4_c1_reference")):
        mins = [float(np.min(dho.f_on_sphere(*g, kappa, T, P))) for g in grid]
        bad = [i for i, m in enumerate(mins) if m <= 1e-3]
        s1a[name] = {
            "min_f_over_grid": min(mins),
            "points_failing": len(bad),
            "first_failing": [list(grid[i]) for i in bad[:6]],
            "passed": not bad,
        }
    for i, g in enumerate(grid):
        s_of[i] = dho.volume_scale(*g, 1.0)

    # ---- spectra with caching of the full-N_cap matrices per point
    h_cache: dict[int, dict[int, np.ndarray]] = {}
    bound_max = 0.0

    def hmat(gi: int) -> dict[int, np.ndarray]:
        if gi not in h_cache:
            if len(h_cache) > 6:
                h_cache.pop(next(iter(h_cache)))
            h_cache[gi] = {par: dho.hamiltonian(ops[par], *grid[gi], 1.0, c_k, d_l2, s_scale=s_of[gi]) for par in (1, -1)}
        return h_cache[gi]

    spec_cache: dict[tuple[int, int, int], np.ndarray] = {}

    def block_eigs(gi: int, n_max: int, par: int) -> np.ndarray:
        nonlocal bound_max
        last = n_max if (-1) ** n_max == par else n_max - 1
        key = (gi, last, par)
        if key not in spec_cache:
            k = offs[par][last + 1]
            sub = hmat(gi)[par][:k, :k]
            ev = np.linalg.eigvalsh(sub)
            bound_max = max(bound_max, dho.eig_bound(sub, ev))
            spec_cache[key] = ev
        return spec_cache[key]

    def levels(gi: int, n_max: int) -> np.ndarray:
        return np.sort(np.concatenate([block_eigs(gi, n_max, 1), block_eigs(gi, n_max, -1)]))

    de_cache: dict[tuple[int, int], dict[int, float]] = {}

    def de_row(gi: int, n_max: int, gs: float = 1.0, order_c: int = 2) -> dict[int, float]:
        key = (gi, n_max)
        if gs == 1.0 and order_c == 2 and key in de_cache:
            return de_cache[key]
        lv = levels(gi, n_max)
        row = dho.shell_corrections(lv, PARTICLE_NUMBERS, gs, order_c)
        if gs == 1.0 and order_c == 2:
            de_cache[key] = row
        return row

    # ---- S1b / S1c at the corners
    corner_idx = [grid.index(c) for c in CORNERS]
    s1b: list[dict[str, Any]] = []
    s1c: list[dict[str, Any]] = []
    for ci in corner_idx:
        emin = []
        for nn in range(N_CAP + 1):
            par = (-1) ** nn
            a, b = offs[par][nn], offs[par][nn + 1]
            emin.append(float(np.linalg.eigvalsh(hmat(ci)[par][a:b, a:b])[0]))
        mono = all(emin[k] > emin[k - 1] for k in range(1, len(emin)))
        s1b.append({"corner": list(grid[ci]), "e_min_by_shell": emin, "increasing": mono})
        e0 = {}
        for nm in range(12, N_CAP + 1):
            vals = []
            for par in (1, -1):
                last = nm if (-1) ** nm == par else nm - 1
                k = offs[par][last + 1]
                vals.append(lowest(hmat(ci)[par][:k, :k]))
            e0[nm] = min(vals)
        drift_kev = abs(e0[N_CAP] - e0[N_CAP - 2]) * HW0_AMIN_MEV * 1000
        s1c.append({"corner": list(grid[ci]), "e0_by_Nmax": e0, "drift_last_two_keV": drift_kev, "passed": drift_kev < TOL_KEV})
    print(f"S1a {[(k, v['passed']) for k, v in s1a.items()]}; S1b {[r['increasing'] for r in s1b]}; "
          f"S1c {[round(r['drift_last_two_keV'], 4) for r in s1c]}", flush=True)

    # ---- S2 convergence scan
    scan: list[dict[str, Any]] = []
    ok_prev = False
    n_star = None
    for n_max in range(N_START, N_CAP + 1):
        t_n = time.monotonic_ns()
        dmax, viol, pairs = 0.0, None, 0
        for gi in order:
            lo, hi = de_row(gi, n_max - 1), de_row(gi, n_max)
            for m in PARTICLE_NUMBERS:
                pairs += 1
                dd = abs(hi[m] - lo[m])
                dmax = max(dmax, dd)
                if dd >= tol:
                    viol = {"grid_point": list(grid[gi]), "M": m, "diff_keV": dd * HW0_AMIN_MEV * 1000}
                    break
            if viol is not None:
                break
        # free spectra no longer needed
        for key in [k for k in spec_cache if k[1] < n_max - 2]:
            spec_cache.pop(key)
        scan.append({"N_max": n_max, "below_1_keV": viol is None, "max_diff_keV_evaluated": dmax * HW0_AMIN_MEV * 1000,
                     "first_violation": viol, "pairs_evaluated": pairs,
                     "seconds": (time.monotonic_ns() - t_n) // 10**9})
        print(f"  N_max={n_max}: {'below 1 keV' if viol is None else 'violation %.3f keV at %s M=%d' % (viol['diff_keV'], viol['grid_point'], viol['M'])}"
              f" ({scan[-1]['seconds']} s)", flush=True)
        if viol is None and ok_prev:
            n_star = n_max - 1
            break
        ok_prev = viol is None

    # ---- S3 plateau at N* (or N_cap, report only)
    n_pl = n_star if n_star is not None else N_CAP
    s3: dict[str, Any] = {"N_max_used": n_pl}
    lv_all = [levels(gi, n_pl) for gi in range(len(grid))]
    with Pool(4) as pool:
        for order_c in (2, 4, 6):
            cand = 1.00 if order_c == 2 else 1.20
            res = pool.map(_plateau_worker, [(lv, order_c, cand) for lv in lv_all])
            hits, total = sum(r[0] for r in res), sum(r[1] for r in res)
            s3[f"order_{order_c}"] = {"candidate_width": cand, "fraction_with_plateau_through_candidate": hits / total, "pairs": total}
            print(f"  S3 order {order_c}: {hits}/{total} plateau through {cand}", flush=True)
    if s3["order_2"]["fraction_with_plateau_through_candidate"] >= 0.95:
        setting = {"order": 2, "width": 1.00, "source": "C1 setting kept"}
    elif s3["order_6"]["fraction_with_plateau_through_candidate"] >= 0.95:
        setting = {"order": 6, "width": 1.20, "source": "preregistered fallback"}
    else:
        setting = None
    s3["chosen_setting"] = setting

    # ---- Amendment A1: D sensitivity, report only (verdict stays at D = 11/500)
    n_rep = n_star if n_star is not None else N_CAP
    sens: list[dict[str, Any]] = []
    for d_alt in (0.020137, 0.025560):
        def lv_alt(gi: int, nm: int, _d: float = d_alt) -> np.ndarray:
            hs_ = {par: dho.hamiltonian(ops[par], *grid[gi], 1.0, c_k, _d, s_scale=s_of[gi]) for par in (1, -1)}
            out_ = []
            for par in (1, -1):
                last = nm if (-1) ** nm == par else nm - 1
                k = offs[par][last + 1]
                out_.append(np.linalg.eigvalsh(hs_[par][:k, :k]))
            return np.sort(np.concatenate(out_)), hs_
        mono_all, drift_max, dmax_alt = True, 0.0, 0.0
        for ci in corner_idx:
            hs_ = {par: dho.hamiltonian(ops[par], *grid[ci], 1.0, c_k, d_alt, s_scale=s_of[ci]) for par in (1, -1)}
            em = []
            for nn in range(N_CAP + 1):
                par = (-1) ** nn
                a, b = offs[par][nn], offs[par][nn + 1]
                em.append(float(np.linalg.eigvalsh(hs_[par][a:b, a:b])[0]))
            mono_all &= all(em[k] > em[k - 1] for k in range(1, len(em)))
            def g0(nm: int) -> float:
                return min(lowest(hs_[par][:offs[par][(nm if (-1) ** nm == par else nm - 1) + 1], :offs[par][(nm if (-1) ** nm == par else nm - 1) + 1]]) for par in (1, -1))
            drift_max = max(drift_max, abs(g0(N_CAP) - g0(N_CAP - 2)) * HW0_AMIN_MEV * 1000)
        for gi in range(len(grid)):
            a_lv, b_lv = lv_alt(gi, n_rep)[0], lv_alt(gi, n_rep - 1)[0]
            ra, rb = dho.shell_corrections(a_lv, PARTICLE_NUMBERS), dho.shell_corrections(b_lv, PARTICLE_NUMBERS)
            for m in PARTICLE_NUMBERS:
                dmax_alt = max(dmax_alt, abs(ra[m] - rb[m]) * HW0_AMIN_MEV * 1000)
        sens.append({"D": d_alt, "S1b_increasing_all_corners": mono_all, "S1c_max_drift_keV": drift_max,
                     "Delta_at_N_keV": dmax_alt, "N": n_rep})
        print(f"  A1 D={d_alt}: S1b {mono_all}, S1c drift {drift_max:.3g} keV, Delta({n_rep}) {dmax_alt:.4g} keV", flush=True)

    ref = []
    if not s1a["kappa1_primary"]["passed"] or not all(r["increasing"] for r in s1b):
        ref.append("c")
    if not all(r["passed"] for r in s1c):
        ref.append("d")
    if n_star is None:
        ref.append("a")
    if setting is None and n_star is not None:
        ref.append("b")  # section 4: at N_cap after an S2 failure the plateau is report-only
    if not bound_max < 1e-8:
        ref = ["invalid run: precision bound above 1e-8 (section 1)"]
    verdict = "stage 1 passes: preregister stage 2" if not ref else f"refuted: {', '.join('(' + r + ')' for r in ref)}"
    print("VERDICT:", verdict, "N*", n_star, "bound", bound_max, flush=True)

    dur = (time.monotonic_ns() - t0) // 10**6
    wb = WitnessBuilder("dn2m-stage1-deformed-oscillator-convergence", engine="numpy", output_dir=HERE)
    wb.set_description(
        "qou-dn2m stage 1, preregistered in PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md: "
        "full deformed oscillator (all rho^2 Y couplings, Delta N = 2 included, kappa = 1, volume conserving) with "
        "arm_4's spin-orbit C_K and l^2 strength 11/500; boundedness (S1), N_max convergence (S2), Strutinsky "
        "plateau (S3). Model only; no AME quantity is read. fitted_parameters = 0, selected = 'none'."
    )
    wb.set_content_block("thm:lipkin-nogami-shared-core-qbeta-qalpha")
    wb.add_parameter("N_cap", N_CAP)
    wb.add_parameter("duration_ms", int(dur))
    wb.add_data("anti_fit_protocol", {"fitted_parameters": 0, "selected": "none",
                                      "preregistration": "computations/nuclear/PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md",
                                      "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3"})
    wb.add_data("constants", _strs({"C_K": c_k, "D": d_l2, "kappa": 1, "hw0_A176_MeV": HW0_AMIN_MEV,
                              "particle_numbers": PARTICLE_NUMBERS, "tolerance_keV": TOL_KEV}))
    wb.add_data("volume_scale_s", _strs({f"{g[0]},{g[1]},{g[2]}": s_of[i] for i, g in enumerate(grid)}))
    wb.add_data("S1a_potential_positivity", _strs(s1a))
    wb.add_data("S1b_shell_minima", _strs(s1b))
    wb.add_data("S1c_ground_level", _strs(s1c))
    wb.add_data("S2_scan", _strs(scan))
    wb.add_data("S3_plateau", _strs(s3))
    wb.add_data("precision", _strs({"max_eigenvalue_bound_hw": bound_max, "limit_hw": 1e-8, "valid": bound_max < 1e-8}))
    wb.add_data("A1_D_sensitivity_report_only", _strs(sens))
    wb.add_data("verdict", _strs({"N_star": n_star, "refutations": ref, "text": verdict}))
    wb.add_assertion("precision_bound_below_1e-8", 1 if bound_max < 1e-8 else 0, 1, 0,
                     source="Weyl + backward-stable bound per block")
    out = wb.save({"q0Anchor": "proton"})
    print(f"witness -> {out} ({dur} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
