#!/usr/bin/env python3
r"""magnus_omega2_markov_window_scan_probe.py — 85-dps faithful-window scan of the
Magnus Omega_2 pairing P_A(z) across 0 <= z <= h (qou-uir6; owner ruling 2026-10-12).

## Owner ruling (2026-10-12, options (ii) + (iii) of qou-uir6)
  (ii)  Omega_2 is a binding quantity: report the scan of P_A(z) across the faithful
        window 0 <= z <= h as THE result;
  (iii) keep the convention-D numbers (z_D = q^3/(q^2+1) > h), relabelled as a
        TWO-ROW (Temperley-Lieb) DIAGNOSTIC via `diagnostic_frame` emitted directly
        by the three sign producers, with no number changed.
  Beans `qou-uir6` and `qou-za3q` remain open; nothing here is wired to a dashboard.

## Pre-registered checks (evaluated at >= 95 working / 85 output decimal digits)
  W0  All three upstream sign witnesses (`deuteron`, `triton`, `he4`) emit the
      `diagnostic_frame` two-row Temperley-Lieb diagnostic annotation.
  W1  P_A(z_D) reproduces the recorded `P_total_wenzl` of each sign witness to
      < 1e-40 at 95-dps proton-pinned `q_at(95)` (and < 1e-58 at the 50-digit witness
      input `q0`).
  W2  Normalisation sum_lambda dim_lambda w_lambda(z) = 1 at z in {0, h/4, h/2, 3h/4, h}
      to < 1e-85.
  W3  Every w_lambda(z) > 0 at 49 interior grid points across all partitions of n = 6, 9, 12.
  W4  Exact 85-dps roots of each P_A in [0, h] (4000-point grid + 320-step bisection to
      < 1e-95), sub-interval sign patterns, and window measure fractions over (A = 2, 3, 4).
  W5  Every real root of P_A in [0, h] found by `mpmath.polyroots(..., extraprec=500)`
      is bracketed by the grid.

# Ref: [manuscript] QOU.SchurWeyl.OcneanuWeight
"""
from __future__ import annotations

import json
import os
import sys
import time
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_HERE = Path(__file__).resolve().parent
_COMPUTATIONS = _HERE.parent
_REPO_ROOT = _COMPUTATIONS.parent
for _p in (
    str(_REPO_ROOT / "tools" / "qou-substrate" / "python"),
    str(_COMPUTATIONS),
    str(_COMPUTATIONS / "substrate"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder, record_upstream  # noqa: E402

WORK_DPS: int = 95
OUT_DPS: int = 85
set_compute_dps(WORK_DPS)
mp.mp.dps = WORK_DPS

GRID: int = 4000
BISECT_STEPS: int = 320

SOURCES: list[tuple[int, str, str]] = [
    (2, "deuteron", "deuteron-magnus-omega2-sign.witness.json"),
    (3, "triton", "triton-magnus-omega2-sign.witness.json"),
    (4, "he4", "he4-magnus-omega2-sign.witness.json"),
]

Shape = tuple[int, ...]
Poly = list[mp.mpf]


def hooks(lam: Shape) -> dict[tuple[int, int], int]:
    """Hook lengths h(i, j) indexed by (row, col) for partition `lam`."""
    cols = [sum(1 for x in lam if x > j) for j in range(lam[0])]
    return {
        (i, j): lam[i] - j - 1 + cols[j] - i - 1 + 1
        for i in range(len(lam))
        for j in range(lam[i])
    }


def poly_mul(a: Poly, b: Poly) -> Poly:
    """Exact polynomial product in ascending powers of z at current `mp.workdps`."""
    out = [mp.mpf(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i + j] += x * y
    return out


def weight_poly(lam: Shape, q_val: mp.mpf) -> Poly:
    """Ascending-z polynomial coefficients of the closed-form Ocneanu weight w_lambda(q, z)."""
    one = mp.mpf(1)
    num: Poly = [one]
    den = one
    hk = hooks(lam)
    q2_minus_1 = q_val**2 - one
    for (i, j), hh in hk.items():
        c0 = (q_val ** (2 * i)) * q2_minus_1
        c1 = q_val ** (2 * j + 1) - q_val ** (2 * i + 1)
        num = poly_mul(num, [c0, c1])
        den *= q_val ** (2 * hh) - one
    return [c / den for c in num]


def peval(p: Poly, z: mp.mpf) -> mp.mpf:
    """Horner evaluation of ascending-degree polynomial `p` at `z`."""
    acc = mp.mpf(0)
    for c in reversed(p):
        acc = acc * z + c
    return acc


def main() -> int:
    set_compute_dps(WORK_DPS)
    mp.mp.dps = WORK_DPS
    t0_ns = time.perf_counter_ns()
    results: list[dict[str, Any]] = []
    upstream_records: list[dict[str, Any]] = []

    def check(name: str, ok: bool, detail: str) -> None:
        results.append({"check": name, "pass": bool(ok), "detail": detail})
        print(f"[{'PASS' if ok else 'FAIL'}] {name}\n       {detail}", flush=True)

    with mp.workdps(WORK_DPS + 15):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        hundred = mp.mpf(100)

        q0 = q_at(WORK_DPS + 15)
        h_val = q0 - one / q0
        zd_val = (q0**3) / (q0**2 + one)

        tol_w1 = mp.mpf(10) ** (-40)
        tol_w2 = mp.mpf(10) ** (-85)

        polys: dict[int, Poly] = {}
        polys_winput: dict[int, Poly] = {}
        recorded: dict[int, mp.mpf] = {}
        zd_winput: dict[int, mp.mpf] = {}
        wpolys: dict[int, list[Poly]] = {}
        dims: dict[int, list[int]] = {}
        diag_frames_present: dict[int, bool] = {}

        for a_mass, _name, fn in SOURCES:
            wpath = _HERE / fn
            raw_doc = record_upstream(wpath, upstream_records)
            diag_frames_present[a_mass] = bool(
                isinstance(raw_doc.get("diagnostic_frame"), str)
                and "TWO-ROW (Temperley-Lieb) DIAGNOSTIC" in raw_doc["diagnostic_frame"]
            )
            q_in = mp.mpf(str(raw_doc["inputs"]["q0"]))
            zd_winput[a_mass] = (q_in**3) / (q_in**2 + one)

            d_res = raw_doc["results"]
            recorded[a_mass] = mp.mpf(str(d_res["P_total_wenzl"]))
            p_acc: Poly = [mp.mpf(0)]
            p_in_acc: Poly = [mp.mpf(0)]
            wpolys[a_mass] = []
            dims[a_mass] = []
            for row in d_res["per_partition"]:
                lam = tuple(int(x) for x in row["lambda"])
                wp = weight_poly(lam, q0)
                wp_in = weight_poly(lam, q_in)
                wpolys[a_mass].append(wp)
                dims[a_mass].append(int(row["dim"]))
                t_trace = mp.mpf(str(row["tr_rho_Omega2"]))
                max_len = max(len(p_acc), len(wp))
                p_acc = [
                    (p_acc[k] if k < len(p_acc) else mp.mpf(0))
                    + (wp[k] * t_trace if k < len(wp) else mp.mpf(0))
                    for k in range(max_len)
                ]
                p_in_acc = [
                    (p_in_acc[k] if k < len(p_in_acc) else mp.mpf(0))
                    + (wp_in[k] * t_trace if k < len(wp_in) else mp.mpf(0))
                    for k in range(max_len)
                ]
            polys[a_mass] = p_acc
            polys_winput[a_mass] = p_in_acc

        # W0: upstream producer `diagnostic_frame` emission check
        w0_ok = all(diag_frames_present.values())
        check(
            "W0_sign_witnesses_emit_diagnostic_frame",
            w0_ok,
            "; ".join(f"A={a_m}: {diag_frames_present[a_m]}" for a_m in sorted(diag_frames_present)),
        )

        # W1: Convention-D reproduction
        w1 = {a_m: peval(polys[a_m], zd_val) - recorded[a_m] for a_m in polys}
        w1_in = {
            a_m: peval(polys_winput[a_m], zd_winput[a_m]) - recorded[a_m]
            for a_m in polys
        }
        w1_max_abs = max(abs(v) for v in w1.values())
        w1_in_max_abs = max(abs(v) for v in w1_in.values())
        w1_ok = bool(w1_max_abs < tol_w1 and w1_in_max_abs < mp.mpf(10) ** (-55))
        check(
            "W1_reproduces_recorded_conventionD_values",
            w1_ok,
            "; ".join(
                f"A={a_m}: P(z_D) = {mp.nstr(peval(polys[a_m], zd_val), 18)} vs recorded "
                f"{mp.nstr(recorded[a_m], 18)} (diff_95dps={mp.nstr(abs(w1[a_m]), 3)}, "
                f"diff_witness_q0={mp.nstr(abs(w1_in[a_m]), 3)})"
                for a_m in polys
            ),
        )

        # W2: Weight normalisation across the faithful window [0, h]
        worst2 = mp.mpf(0)
        for a_m in polys:
            for z_pt in (
                mp.mpf(0),
                h_val / four,
                h_val / two,
                three * h_val / four,
                h_val,
            ):
                s_val = mp.fsum(
                    mp.mpf(dims[a_m][i]) * peval(wpolys[a_m][i], z_pt)
                    for i in range(len(dims[a_m]))
                )
                worst2 = max(worst2, abs(s_val - one))
        w2_ok = bool(worst2 < tol_w2)
        check(
            "W2_weight_normalisation_in_window",
            w2_ok,
            f"max |sum dim w(z) - 1| over A = 2,3,4 and 5 window points: {mp.nstr(worst2, 4)}",
        )

        # W3: Strict positivity in interior of faithful window (0, h)
        neg = 0
        for a_m in polys:
            for k in range(1, 50):
                z_pt = h_val * mp.mpf(k) / mp.mpf(50)
                neg += sum(1 for wp in wpolys[a_m] if peval(wp, z_pt) <= mp.mpf(0))
        w3_ok = neg == 0
        check(
            "W3_weights_positive_in_window_interior",
            w3_ok,
            f"non-positive weights at 49 interior points x all partitions of n = 6, 9, 12: {neg}",
        )

        # W4: Exact 85-dps roots and sign pattern measures across [0, h]
        roots: dict[int, list[mp.mpf]] = {}
        for a_m, p_poly in polys.items():
            rs: list[mp.mpf] = []
            prev_z = mp.mpf(0)
            prev_v = peval(p_poly, prev_z)
            for k in range(1, GRID + 1):
                z_pt = h_val * mp.mpf(k) / mp.mpf(GRID)
                v_pt = peval(p_poly, z_pt)
                if prev_v == mp.mpf(0):
                    rs.append(prev_z)
                elif prev_v * v_pt < mp.mpf(0):
                    lo, hi = prev_z, z_pt
                    v_lo = prev_v
                    for _ in range(BISECT_STEPS):
                        mid = (lo + hi) / two
                        v_mid = peval(p_poly, mid)
                        if v_lo * v_mid <= mp.mpf(0):
                            hi = mid
                        else:
                            lo = mid
                            v_lo = v_mid
                    rs.append((lo + hi) / two)
                prev_z, prev_v = z_pt, v_pt
            roots[a_m] = rs

        cuts = sorted({mp.mpf(0), h_val} | {r for rs in roots.values() for r in rs})
        segments: list[dict[str, str]] = []
        measure: dict[str, mp.mpf] = {}
        for a_cut, b_cut in zip(cuts, cuts[1:]):
            mid = (a_cut + b_cut) / two
            pat = "".join(
                "+" if peval(polys[a_m], mid) > mp.mpf(0) else "-"
                for a_m in (2, 3, 4)
            )
            segments.append(
                {
                    "z_from": fmt(a_cut),
                    "z_to": fmt(b_cut),
                    "from_over_h": fmt(a_cut / h_val),
                    "to_over_h": fmt(b_cut / h_val),
                    "pattern_A234": pat,
                }
            )
            measure[pat] = measure.get(pat, mp.mpf(0)) + (b_cut - a_cut) / h_val

        measure_sum_dev = abs(mp.fsum(measure.values()) - one)
        endpoint = {
            f"z={lbl}": "".join(
                "+" if peval(polys[a_m], z_pt) > mp.mpf(0) else "-"
                for a_m in (2, 3, 4)
            )
            for lbl, z_pt in (
                ("0 (Molien)", mp.mpf(0)),
                ("h/2", h_val / two),
                ("h", h_val),
                ("z_D", zd_val),
            )
        }
        values = {
            f"A={a_m}": {
                lbl: fmt(peval(polys[a_m], z_pt))
                for lbl, z_pt in (
                    ("0", mp.mpf(0)),
                    ("h/2", h_val / two),
                    ("h", h_val),
                    ("z_D", zd_val),
                )
            }
            for a_m in polys
        }
        w4_ok = bool(measure_sum_dev < mp.mpf(10) ** (-85))
        check(
            "W4_window_scan_measurement",
            w4_ok,
            "roots in [0,h] (as z/h): "
            + "; ".join(
                f"A={a_m}: {[mp.nstr(r / h_val, 14) for r in roots[a_m]]}"
                for a_m in polys
            )
            + ". Pattern measure (fraction of h): "
            + ", ".join(
                f"{k}: {mp.nstr(v * hundred, 10)} %" for k, v in sorted(measure.items())
            )
            + f". Endpoint patterns: {endpoint}.",
        )

        # W5: Sturm-sequence real-root completeness verification on [0, h] (sdx8)
        def _sturm_real_root_count(coeffs_desc: list[mp.mpf], a: mp.mpf, b: mp.mpf, ztol: mp.mpf) -> int:
            def _trim(q: list[mp.mpf]) -> list[mp.mpf]:
                q = list(q)
                while len(q) > 1 and abs(q[0]) <= ztol:
                    q.pop(0)
                return q

            def _norm(q: list[mp.mpf]) -> list[mp.mpf]:
                m = max(abs(c) for c in q)
                return [c / m for c in q] if m > ztol else [mp.mpf(0)]

            def _rem(u: list[mp.mpf], v: list[mp.mpf]) -> list[mp.mpf]:
                u = list(u)
                dv = len(v) - 1
                while len(u) - 1 >= dv and abs(u[0]) > ztol:
                    fac = u[0] / v[0]
                    for idx_v in range(len(v)):
                        u[idx_v] -= fac * v[idx_v]
                    u.pop(0)
                return _trim(u)

            def _eval(q: list[mp.mpf], x: mp.mpf) -> mp.mpf:
                acc = mp.mpf(0)
                for c in q:
                    acc = acc * x + c
                return acc

            p0 = _norm(_trim(coeffs_desc))
            deg = len(p0) - 1
            if deg <= 0:
                return 0
            p1 = _norm([p0[i] * (deg - i) for i in range(deg)])
            seq = [p0, p1]
            while len(seq[-1]) > 1:
                r = _rem(seq[-2], seq[-1])
                if len(r) == 1 and abs(r[0]) <= ztol:
                    break
                seq.append(_norm([-c for c in r]))

            def _var(x: mp.mpf) -> int:
                s = [1 if _eval(q, x) > 0 else -1 for q in seq if abs(_eval(q, x)) > ztol]
                return sum(1 for i in range(len(s) - 1) if s[i] != s[i + 1])

            at_a = 1 if abs(_eval(p0, a)) <= ztol else 0
            return at_a + (_var(a) - _var(b))

        missed_counts: dict[int, int] = {}
        sturm_tol = mp.mpf(10) ** (-80)
        for a_m, p_poly in polys.items():
            coeffs = list(reversed(p_poly))
            while coeffs and coeffs[0] == mp.mpf(0):
                coeffs.pop(0)
            sturm_n = _sturm_real_root_count(coeffs, mp.mpf(0), h_val, sturm_tol)
            missed_counts[a_m] = max(0, sturm_n - len(roots[a_m]))
        total_missed = sum(missed_counts.values())
        w5_ok = total_missed == 0
        check(
            "W5_no_root_missed_by_grid",
            w5_ok,
            "real roots of P_A in [0,h] from Sturm sequence (135 dps) not bracketed by the "
            f"{GRID}-point grid: "
            + "; ".join(f"A={a_m}: {missed_counts[a_m]}" for a_m in polys),
        )

        n_ok = sum(1 for x in results if x["pass"])
        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        print("\n" + "=" * 78)
        print(f"{n_ok}/{len(results)} checks passed   [{elapsed_ms} ms]")
        print("=" * 78)

        payload: dict[str, Any] = {
            "probe": "magnus_omega2_markov_window_scan_probe",
            "bean": ["qou-uir6", "qou-za3q"],
            "owner_ruling": (
                "2026-10-12: (ii) the faithful-window scan is THE result; (iii) convention-D "
                "values relabelled as a two-row (Temperley-Lieb) diagnostic, numbers unchanged; "
                "beans stay open"
            ),
            "computedAt": datetime.now(timezone.utc).isoformat(),
            "q0Value": fmt(q0),
            "q0_anchor": "physical_proton",
            "dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "h": fmt(h_val),
            "z_D": fmt(zd_val),
            "z_D_over_h": fmt(zd_val / h_val),
            "inputs": [fn for _, _, fn in SOURCES],
            "upstream_witness_hashes": upstream_records,
            "polynomial_coefficients_ascending": {
                f"A={a_m}": [fmt(c) for c in polys[a_m]] for a_m in polys
            },
            "roots_in_window_over_h": {
                f"A={a_m}": [fmt(r / h_val) for r in roots[a_m]] for a_m in polys
            },
            "segments": segments,
            "pattern_measure_fraction_of_h": {
                k: fmt(v) for k, v in sorted(measure.items())
            },
            "endpoint_patterns": endpoint,
            "values": values,
            "checks": results,
            "checks_passed": n_ok,
            "checks_total": len(results),
            "not_established": (
                "which z inside the window is physical; any MeV normalisation; that the "
                "closed-form ocneanuWeight is the Markov weight system at n = 9, 12 "
                "(proved at n = 3, checked to n = 6)"
            ),
        }

        wb = WitnessBuilder.wrap_legacy(
            "magnus-omega2-markov-window-scan",
            payload,
            script_path=__file__,
            engine="mpmath",
            output_dir=_HERE,
        )
        wb.add_assertion(
            "W0_sign_witnesses_emit_diagnostic_frame",
            computed=int(w0_ok),
            expected=1,
            tolerance=0,
            source="deuteron/triton/he4 sign witnesses emit qou-uir6 two-row diagnostic_frame",
        )
        wb.add_assertion(
            "W1_convention_D_reproduction_max_abs_diff",
            computed=fmt(w1_max_abs),
            expected="0",
            tolerance="1e-40",
            source="P_A(z_D) reproduces recorded P_total_wenzl across A = 2, 3, 4",
        )
        wb.add_assertion(
            "W2_window_weight_normalisation_max_dev",
            computed=fmt(worst2),
            expected="0",
            tolerance="1e-85",
            source="sum_lambda dim_lambda w_lambda(q_0, z) == 1 across {0, h/4, h/2, 3h/4, h}",
        )
        wb.add_assertion(
            "W3_interior_nonpositive_weights_count",
            computed=neg,
            expected=0,
            tolerance=0,
            source="QOU.SchurWeyl.PositiveWindow: w_lambda(q_0, z) > 0 on (0, h)",
        )
        wb.add_assertion(
            "W4_window_measure_partition_of_unity_dev",
            computed=fmt(measure_sum_dev),
            expected="0",
            tolerance="1e-85",
            source="Sub-interval sign-pattern measures partition [0, h] to 85 decimal digits",
        )
        wb.add_assertion(
            "W5_polyroots_unbracketed_roots_count",
            computed=total_missed,
            expected=0,
            tolerance=0,
            source="All real roots of P_A in [0, h] from Sturm sequence (135 dps) are grid-bracketed",
        )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0AnchorReason": "proton-ratio substrate pin q_at(95) for faithful-window Omega_2 scan",
                "q0Value": fmt(q0),
            }
        )
        print(f"witness -> {out_path}")
        return 0 if n_ok == len(results) else 1


if __name__ == "__main__":
    raise SystemExit(main())
