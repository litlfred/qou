#!/usr/bin/env python3
# polynomial_q_not_applicable: dn2m stage-1' model diagnostic (Delta N <= 2 hexadecapole) (qou-dn2m): boundedness, N_max convergence and Strutinsky plateau of the full deformed-oscillator spectrum on arm_4's spin-orbit and l^2 strengths; q0 enters only through C_K.
# float64_declared: model-only diagnostic, binary64 eigenvalues with the a-posteriori bound of PREREGISTRATION_dn2m_stage1_deformed_oscillator_convergence.md section 1.
"""
dn2m_stage1prime_ladder_y40_convergence_probe.py: bean qou-dn2m, stage 1-prime.

Preregistered before its first run in
`computations/nuclear/PREREGISTRATION_dn2m_stage1prime_ladder_y40_convergence.md` (commit 2424b829f).
Same as stage 1 except rho^2 Y40 -> P_2(rho^2 Y40) (|Delta N| <= 2) and convergence at order 6, width 1.2.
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
    tol = TOL_KEV / 1000 / HW0_AMIN_MEV
    GS, ORD = 1.20, 6
    grid = grid_points()
    order = sorted(range(len(grid)), key=lambda i: (-grid[i][0], -abs(grid[i][2]), -grid[i][1], i))
    ops = {par: dho.operators(N_CAP, par) for par in (1, -1)}
    offs = {par: dho.shell_offsets(ops[par]["states"], N_CAP) for par in (1, -1)}
    for par in (1, -1):  # P_2: keep |Delta N| <= 2 in rho^2 Y40 (prereg section 1)
        nv = np.array([st[0] for st in ops[par]["states"]])
        q = ops[par]["q40"]
        q[np.abs(nv[:, None] - nv[None, :]) > 2] = 0.0
    print(f"dims {[len(ops[p]['states']) for p in (1, -1)]}", flush=True)
    s_of = {i: dho.volume_scale(*g, 1.0) for i, g in enumerate(grid)}

    import hashlib
    ck_path = Path(os.environ.get("QOU_DN2M1P_CHECKPOINT", "/tmp/dn2m-stage1prime-checkpoint.jsonl"))
    ck_key = hashlib.sha256((Path(dho.__file__).read_text() + Path(__file__).read_text()).encode()).hexdigest()
    rows: dict[tuple, dict[int, float]] = {}
    if ck_path.exists():
        for line in ck_path.read_text().splitlines():
            try:
                r = json.loads(line)
            except json.JSONDecodeError:
                continue
            if r.get("key") == ck_key:
                rows[(r["g"], r["n"], r["gs"], r["o"], r["d"])] = {int(k): float(v) for k, v in r["row"].items()}
    print(f"checkpoint rows restored: {len(rows)}", flush=True)
    bound_max = 0.0
    hcache: dict[tuple, dict[int, np.ndarray]] = {}

    def hmat(gi: int, dd: float) -> dict[int, np.ndarray]:
        key = (gi, dd)
        if key not in hcache:
            if len(hcache) > 4:
                hcache.pop(next(iter(hcache)))
            hcache[key] = {par: dho.hamiltonian(ops[par], *grid[gi], 1.0, c_k, dd, s_scale=s_of[gi]) for par in (1, -1)}
        return hcache[key]

    ecache: dict[tuple, np.ndarray] = {}

    def levels(gi: int, nm: int, dd: float) -> np.ndarray:
        nonlocal bound_max
        out = []
        for par in (1, -1):
            last = nm if (-1) ** nm == par else nm - 1
            key = (gi, last, par, dd)
            if key not in ecache:
                k = offs[par][last + 1]
                sub = hmat(gi, dd)[par][:k, :k]
                ev = np.linalg.eigvalsh(sub)
                bound_max = max(bound_max, dho.eig_bound(sub, ev))
                if len(ecache) > 40:
                    ecache.pop(next(iter(ecache)))
                ecache[key] = ev
            out.append(ecache[key])
        return np.sort(np.concatenate(out))

    def de_row(gi: int, nm: int, gs: float = GS, o: int = ORD, dd: float = d_l2) -> dict[int, float]:
        key = (gi, nm, gs, o, dd)
        if key not in rows:
            rows[key] = dho.shell_corrections(levels(gi, nm, dd), PARTICLE_NUMBERS, gs, o)
            with ck_path.open("a") as fh:
                fh.write(json.dumps({"key": ck_key, "g": gi, "n": nm, "gs": gs, "o": o, "d": dd,
                                     "row": {str(k): repr(v) for k, v in rows[key].items()}}) + "\n")
        return rows[key]

    # S1b / S1c
    corner_idx = [grid.index(c) for c in CORNERS]
    s1b, s1c = [], []
    for ci in corner_idx:
        h = hmat(ci, d_l2)
        em = []
        for nn in range(N_CAP + 1):
            par = (-1) ** nn
            a, b = offs[par][nn], offs[par][nn + 1]
            em.append(float(np.linalg.eigvalsh(h[par][a:b, a:b])[0]))
        s1b.append({"corner": list(grid[ci]), "e_min_by_shell": em, "increasing": all(em[k] > em[k - 1] for k in range(1, len(em)))})
        def g0(nm: int) -> float:
            return min(lowest(h[par][:offs[par][(nm if (-1) ** nm == par else nm - 1) + 1], :offs[par][(nm if (-1) ** nm == par else nm - 1) + 1]]) for par in (1, -1))
        dr = abs(g0(N_CAP) - g0(N_CAP - 2)) * HW0_AMIN_MEV * 1000
        s1c.append({"corner": list(grid[ci]), "e0_Ncap": g0(N_CAP), "drift_last_two_keV": dr, "passed": dr < TOL_KEV})
    print(f"S1b {[r['increasing'] for r in s1b]}; S1c {[round(r['drift_last_two_keV'], 5) for r in s1c]}", flush=True)

    # S2 at order 6, width 1.2
    scan, ok_prev, n_star = [], False, None
    for n_max in range(N_START, N_CAP + 1):
        t_n = time.monotonic_ns()
        dmax, viol, pairs, dmax_c1 = 0.0, None, 0, None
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
        if viol is None:  # full evaluation happened: also report C1's setting (order 2, width 1.0), report only
            dmax_c1 = 0.0
            for gi in range(len(grid)):
                lo, hi = de_row(gi, n_max - 1, 1.0, 2), de_row(gi, n_max, 1.0, 2)
                dmax_c1 = max(dmax_c1, max(abs(hi[m] - lo[m]) for m in PARTICLE_NUMBERS))
            dmax_c1 *= HW0_AMIN_MEV * 1000
        scan.append({"N_max": n_max, "below_1_keV": viol is None, "max_diff_keV_evaluated": dmax * HW0_AMIN_MEV * 1000,
                     "full_max_evaluated": viol is None, "first_violation": viol, "pairs_evaluated": pairs,
                     "c1_setting_full_max_keV_report_only": dmax_c1, "seconds": (time.monotonic_ns() - t_n) // 10**9})
        print(f"  N_max={n_max}: " + ("below 1 keV, full max %.4f keV (C1 setting %.4f)" % (scan[-1]["max_diff_keV_evaluated"], dmax_c1) if viol is None
              else "violation %.3f keV at %s M=%d" % (viol["diff_keV"], viol["grid_point"], viol["M"])) + f" ({scan[-1]['seconds']} s)", flush=True)
        if viol is None and ok_prev:
            n_star = n_max - 1
            break
        ok_prev = viol is None

    # S3 at N* (order 6 through 1.2), report-only at N_cap otherwise
    n_pl = n_star if n_star is not None else N_CAP
    with Pool(4) as pool:
        res = pool.map(_plateau_worker, [(levels(gi, n_pl, d_l2), ORD, GS) for gi in range(len(grid))])
    hits, total = sum(r[0] for r in res), sum(r[1] for r in res)
    s3 = {"N_max_used": n_pl, "order": ORD, "width": GS, "fraction": hits / total, "pairs": total, "passed": hits / total >= 0.95}
    print(f"  S3 order 6 through 1.2: {hits}/{total}", flush=True)

    # D sensitivity, report only
    sens = []
    if n_star is not None:
        for d_alt in (0.020137, 0.025560):
            out = {}
            for nm in (n_star, n_star + 1):
                mx = 0.0
                for gi in range(len(grid)):
                    lo, hi = de_row(gi, nm - 1, GS, ORD, d_alt), de_row(gi, nm, GS, ORD, d_alt)
                    mx = max(mx, max(abs(hi[m] - lo[m]) for m in PARTICLE_NUMBERS))
                out[str(nm)] = mx * HW0_AMIN_MEV * 1000
            sens.append({"D": d_alt, "Delta_keV": out})
            print(f"  D={d_alt}: {out}", flush=True)

    ref = []
    if not all(r["increasing"] for r in s1b):
        ref.append("c")
    if not all(r["passed"] for r in s1c):
        ref.append("d")
    if n_star is None:
        ref.append("a")
    elif not s3["passed"]:
        ref.append("b")
    if not bound_max < 1e-8:
        ref = ["invalid run: precision bound above 1e-8"]
    verdict = "stage 1' passes: preregister stage 2" if not ref else "refuted: " + ", ".join("(" + r + ")" for r in ref)
    print("VERDICT:", verdict, "N*", n_star, "bound", bound_max, flush=True)

    dur = (time.monotonic_ns() - t0) // 10**6
    wb = WitnessBuilder("dn2m-stage1prime-ladder-y40-convergence", engine="numpy", output_dir=HERE)
    wb.set_description(
        "qou-dn2m stage 1', preregistered in PREREGISTRATION_dn2m_stage1prime_ladder_y40_convergence.md: stage 1's "
        "deformed oscillator with the bean's Delta N <= 2 hexadecapole coupling; convergence in N_max at Strutinsky "
        "order 6, width 1.2. Model only; no AME quantity is read. fitted_parameters = 0, selected = 'none'."
    )
    wb.set_content_block("thm:lipkin-nogami-shared-core-qbeta-qalpha")
    wb.add_parameter("N_cap", N_CAP)
    wb.add_parameter("duration_ms", int(dur))
    wb.add_data("anti_fit_protocol", {"fitted_parameters": 0, "selected": "none",
                                      "preregistration": "computations/nuclear/PREREGISTRATION_dn2m_stage1prime_ladder_y40_convergence.md",
                                      "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3"})
    wb.add_data("constants", _strs({"C_K": c_k, "D": d_l2, "kappa": 1, "hw0_A176_MeV": HW0_AMIN_MEV, "strutinsky_order": ORD,
                                    "strutinsky_width_hw": GS, "particle_numbers": PARTICLE_NUMBERS, "tolerance_keV": TOL_KEV}))
    wb.add_data("S1b_shell_minima", _strs(s1b))
    wb.add_data("S1c_ground_level", _strs(s1c))
    wb.add_data("S2_scan", _strs(scan))
    wb.add_data("S3_plateau", _strs(s3))
    wb.add_data("D_sensitivity_report_only", _strs(sens))
    wb.add_data("precision", _strs({"max_eigenvalue_bound_hw": bound_max, "limit_hw": 1e-8, "valid": bound_max < 1e-8}))
    wb.add_data("verdict", _strs({"N_star": n_star, "refutations": ref, "text": verdict}))
    wb.add_assertion("precision_bound_below_1e-8", 1 if bound_max < 1e-8 else 0, 1, 0, source="Weyl + backward-stable bound per block")
    out_p = wb.save({"q0Anchor": "proton"})
    print(f"witness -> {out_p} ({dur} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
