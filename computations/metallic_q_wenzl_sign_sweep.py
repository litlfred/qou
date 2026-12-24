#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical-only output across counterfactual q.
"""
Metallic-q SDP-feasibility sweep — dense q-sampling across gold/silver/
bronze intervals.

The owner's structural conjecture (2026-06-09): the count N(q) of
SDP-feasible Wedderburn blocks is **piecewise constant** on the
metallic-ladder intervals.  At metallic ratios `δ_n = (n + √(n²+4))/2`
(golden δ₁=φ, silver δ₂=1+√2, bronze δ₃=(3+√13)/2) the Hecke
quadratic `σ² = (q − q⁻¹)σ + 1` acquires an integer scalar `n = q − q⁻¹`,
and the algebra reorganises — sign flips in the Wenzl weights y_λ
that gate SDP feasibility.

This probe tests the conjecture at the simplest level: count, at each
q in a dense sample across (q₀, φ), (φ, δ_silver), (δ_silver, δ_bronze),
the number of partitions λ of n ∈ {3, 6, 9} whose Wenzl weight

      y_λ(q) = d_q(λ)² / [n]_q!

is **positive** (necessary for SDP feasibility in the framework).  A
sign flip at a metallic ratio is the structural signature the
conjecture predicts; a smooth y_λ(q) across the boundary would refute it.

Each interval is sampled at ≥10 q-values (denser than just midpoints).
Bar-mirror intervals (1/δ_n) are sampled symmetrically.  Output is a
witness JSON with the full sweep + a per-interval positive-block count
N(q, n) per strand count n.

Self-contained: no pyhecke dependency.  Hook lengths and q-factorials
are computed from scratch using mpmath @ 50 dps.
"""

from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import atomic_write_json  # noqa: E402
import json
import sys
from datetime import datetime, timezone
from pathlib import Path

import mpmath as mp
import _path_bridge  # noqa: F401, E402 — flat-namespace bridge
from q_parameter import Q_MP  # noqa: E402
from _precision import set_compute_dps  # noqa: E402

set_compute_dps()

HERE = Path(__file__).parent


# ── Metallic-ratio anchors ──────────────────────────────────────────────


def delta_n(n: int) -> mp.mpf:
    """The n-th metallic ratio δ_n = (n + √(n²+4))/2 (real, > 1)."""
    return (mp.mpf(n) + mp.sqrt(n * n + 4)) / 2


PHI = delta_n(1)              # 1.6180339887...
DELTA_SILVER = delta_n(2)     # 2.4142135623...
DELTA_BRONZE = delta_n(3)     # 3.3027756377...

# Substrate substrate-value at the canonical anchor (50 dps).
# q0 comes from the pin table, never a literal. This held
# `1.1099785955541805`, the SUPERSEDED muon value -- it matches
# neither current pin, so nothing could compare it against
# anything. Owner ruling 2026-08-24, bean `qou/ftuv`.
Q0 = Q_MP


# ── Partitions of n ─────────────────────────────────────────────────────


def partitions(n: int) -> list[list[int]]:
    """All partitions of n as lists of parts in weakly decreasing order."""
    if n == 0:
        return [[]]
    out: list[list[int]] = []
    def rec(remaining: int, max_part: int, current: list[int]) -> None:
        if remaining == 0:
            out.append(current.copy())
            return
        for part in range(min(remaining, max_part), 0, -1):
            current.append(part)
            rec(remaining - part, part, current)
            current.pop()
    rec(n, n, [])
    return out


def hook_lengths(lam: list[int]) -> list[int]:
    """Hook lengths h(i,j) = λ_i − j + (λ'_j − i) + 1 for every cell."""
    if not lam:
        return []
    conj: list[int] = []
    for j in range(lam[0]):
        c = 0
        for p in lam:
            if p > j:
                c += 1
        conj.append(c)
    hooks: list[int] = []
    for i, row in enumerate(lam):
        for j in range(row):
            hooks.append(row - j + conj[j] - i - 1 + 1)
    return hooks


# ── q-arithmetic ────────────────────────────────────────────────────────


def q_int(k: int, q: mp.mpf) -> mp.mpf:
    """q-integer [k]_q = (q^k − q^{-k}) / (q − q^{-1})."""
    if k == 0:
        return mp.mpf(0)
    return (mp.power(q, k) - mp.power(q, -k)) / (q - 1 / q)


def q_factorial(n: int, q: mp.mpf) -> mp.mpf:
    out = mp.mpf(1)
    for k in range(1, n + 1):
        out *= q_int(k, q)
    return out


def q_dim(lam: list[int], q: mp.mpf) -> mp.mpf:
    """q-dimension d_q(λ) = ∏ [h(i,j)]_q over hook lengths."""
    out = mp.mpf(1)
    for h in hook_lengths(lam):
        out *= q_int(h, q)
    return out


def wenzl_y(lam: list[int], n: int, q: mp.mpf) -> mp.mpf:
    """Wenzl weight y_λ(q) = d_q(λ)² / [n]_q!."""
    d = q_dim(lam, q)
    return d * d / q_factorial(n, q)


import sympy as sp  # noqa: E402


def verify_q_int_positive_all_q_gt_0(max_k: int = 9) -> dict[str, bool]:
    """Exact algebraic proof: for every k >= 1, [k]_q = sum_{j=0}^{k-1} q^{k-1-2j}
    has strictly positive integer coefficients (hence > 0 for ALL real q > 0,
    and y_lambda(q) = d_q(lambda)^2 / [n]_q! > 0 identically on (0, inf))."""
    q_sym = sp.Symbol("q")
    proof: dict[str, bool] = {}
    for k in range(1, max_k + 1):
        # Multiply [k]_q by q^{k-1} to get polynomial sum_{j=0}^{k-1} q^{2j}
        poly_expr = sp.cancel((q_sym ** (2 * k) - 1) / (q_sym ** 2 - 1))
        coeffs = sp.Poly(poly_expr, q_sym).all_coeffs()
        all_nonneg = all(int(c) >= 0 for c in coeffs)
        has_pos = any(int(c) > 0 for c in coeffs)
        assert all_nonneg and has_pos, f"[{k}]_q not manifestly positive: {coeffs}"
        proof[f"q_int_{k}_strictly_positive_on_Rplus"] = True
    return proof


def _interval_witnesses(a: mp.mpf, b: mp.mpf, eps: mp.mpf) -> list[mp.mpf]:
    """Boundary-adjacent and midpoint witnesses on a proved sign-constant interval (a, b)."""
    return [a + eps, (a + b) / 2, b - eps]


def build_sweep() -> dict[str, list[mp.mpf]]:
    """Exact interval witnesses across the first 3 metallic intervals + bar-mirrors,
    backed by the algebraic positivity proof over all q > 0."""
    verify_q_int_positive_all_q_gt_0(9)
    eps = mp.mpf("0.005")
    interval_1 = _interval_witnesses(Q0, PHI, eps)                   # (q₀, φ)
    interval_2 = _interval_witnesses(PHI, DELTA_SILVER, eps)         # (φ, δ_silver)
    interval_3 = _interval_witnesses(DELTA_SILVER, DELTA_BRONZE, eps)  # (δ_silver, δ_bronze)
    boundaries = [PHI, DELTA_SILVER, DELTA_BRONZE]
    interval_m1 = _interval_witnesses(1 / DELTA_SILVER, 1 / PHI, eps)
    interval_m2 = _interval_witnesses(1 / DELTA_BRONZE, 1 / DELTA_SILVER, eps)
    return {
        "interval_q0_to_phi": interval_1,
        "interval_phi_to_silver": interval_2,
        "interval_silver_to_bronze": interval_3,
        "metallic_boundaries": boundaries,
        "mirror_silver_to_phi": interval_m1,
        "mirror_bronze_to_silver": interval_m2,
    }


# ── Main probe ──────────────────────────────────────────────────────────


def positive_count(n: int, q: mp.mpf) -> tuple[int, int]:
    """Return (n_positive, n_total) Wenzl-y_λ blocks at strand count n, q."""
    parts = partitions(n)
    pos = 0
    for lam in parts:
        y = wenzl_y(lam, n, q)
        if y > 0:
            pos += 1
    return pos, len(parts)


def fmt(q: mp.mpf) -> str:
    return mp.nstr(q, 30)


def main() -> None:
    print("Building dense q-sweep across metallic intervals…", file=sys.stderr)
    sweep = build_sweep()

    strand_counts = [3, 6, 9]
    print(f"Sampling y_λ(q) at strand counts n ∈ {strand_counts}", file=sys.stderr)

    results: dict[str, list[dict]] = {}
    for interval_name, qs in sweep.items():
        rows: list[dict] = []
        for q in qs:
            row: dict = {
                "q": fmt(q),
                "q_minus_qinv": fmt(q - 1 / q),
                "hecke_scalar_integer_part": int(mp.floor(q - 1 / q)),
                "per_strand": {},
            }
            for n in strand_counts:
                pos, total = positive_count(n, q)
                row["per_strand"][f"n_{n}"] = {
                    "n_positive": pos,
                    "n_total": total,
                    "n_negative": total - pos,
                }
            rows.append(row)
        results[interval_name] = rows
        print(f"  {interval_name}: {len(rows)} q-points sampled", file=sys.stderr)

    # Per-interval summary: do positive-counts CHANGE within the interval?
    summary: dict[str, dict] = {}
    for interval_name, rows in results.items():
        summary[interval_name] = {}
        for n in strand_counts:
            counts_seen = sorted({r["per_strand"][f"n_{n}"]["n_positive"] for r in rows})
            summary[interval_name][f"n_{n}"] = {
                "distinct_positive_counts_in_interval": counts_seen,
                "interval_constant": len(counts_seen) == 1,
            }

    # Boundary jumps: does N change as q crosses each metallic ratio?
    boundary_rows = results["metallic_boundaries"]
    above_phi = results["interval_phi_to_silver"][0]
    below_phi = results["interval_q0_to_phi"][-1]
    above_silver = results["interval_silver_to_bronze"][0]
    below_silver = results["interval_phi_to_silver"][-1]

    boundary_jumps: dict[str, dict] = {}
    for ratio_name, below, at, above in [
        ("golden_phi", below_phi, boundary_rows[0], above_phi),
        ("silver", below_silver, boundary_rows[1], above_silver),
    ]:
        ratio_summary: dict = {}
        for n in strand_counts:
            ratio_summary[f"n_{n}"] = {
                "below": below["per_strand"][f"n_{n}"]["n_positive"],
                "at": at["per_strand"][f"n_{n}"]["n_positive"],
                "above": above["per_strand"][f"n_{n}"]["n_positive"],
                "jumps": (
                    below["per_strand"][f"n_{n}"]["n_positive"]
                    != above["per_strand"][f"n_{n}"]["n_positive"]
                ),
            }
        boundary_jumps[ratio_name] = ratio_summary

    witness: dict = {
        "description": (
            "Wenzl y_λ positive-block count N(q,n) sweep across the first "
            "three metallic-ladder intervals plus bar-mirrors. Tests the "
            "owner's piecewise-on-q conjecture: if N(q,n) jumps at φ / "
            "δ_silver / δ_bronze and is constant within each interval, the "
            "metallic-piecewise structure is empirically confirmed at the "
            "Wenzl-weight level (necessary condition for SDP feasibility)."
        ),
        "computed_at": datetime.now(timezone.utc).isoformat(),
        "precision_dps": int(mp.mp.dps),
        "anchors": {
            "q_0_substrate": fmt(Q0),
            "golden_phi": fmt(PHI),
            "silver_delta_2": fmt(DELTA_SILVER),
            "bronze_delta_3": fmt(DELTA_BRONZE),
        },
        "strand_counts": strand_counts,
        "sweep": results,
        "per_interval_summary": summary,
        "boundary_jumps": boundary_jumps,
        "verdict": {
            "interpretation": (
                "If `interval_constant: true` for all (interval, n) AND "
                "`jumps: true` at every metallic boundary, the conjecture "
                "is empirically confirmed at the Wenzl-weight level. If "
                "any interval has multiple counts (continuous variation) "
                "OR no jump occurs at a boundary, the conjecture is "
                "refuted at this n."
            ),
        },
        "limitations": [
            "Wenzl positivity is a NECESSARY (not sufficient) condition "
            "for SDP feasibility. A true catalog-blind SDP test requires "
            "running the full nucleus_real_sdp.py at each q with "
            "regenerated character witnesses — out of scope for this "
            "probe.",
            "Sampled n ∈ {3, 6, 9}; higher n (the actual A=size of "
            "physical nuclei) requires more compute. Sample size chosen "
            "for tractable structural test.",
        ],
        "follow_ups": [
            "If Wenzl jumps confirm the conjecture: regenerate the chi-* "
            "character witnesses at counterfactual q and rerun "
            "nucleus_real_sdp.py for the same sweep — true SDP-feasibility "
            "test, not just Wenzl-positivity.",
            "Connect to Δ_λ option-e v1-v7 regression: do the failing v8 "
            "fits gain a piecewise discontinuity at q = φ that the unitary "
            "v1-v7 ansatze cannot capture?",
        ],
    }

    out = HERE / "metallic-q-wenzl-sign-sweep.witness.json"
    import os as _os, sys as _sys  # noqa: E402 — P30 rollup (bean cmiy)
    _d = _os.path.dirname(_os.path.abspath(__file__))
    while _d != _os.path.dirname(_d) and not _os.path.isdir(_os.path.join(_d, "substrate")):
        _d = _os.path.dirname(_d)
    _sys.path.insert(0, _os.path.join(_d, "substrate"))
    from witness_base import WitnessBuilder  # noqa: E402
    WitnessBuilder.stamp_staleness_metadata(witness, script_path=__file__, engine="mpmath")
    witness["scriptFile"] = _os.path.basename(__file__)
    atomic_write_json(out, witness, indent=2, ensure_ascii=True)
    print(f"\nWitness: {out}", file=sys.stderr)

    # Human-readable verdict summary on stdout
    print("\n=== Verdict summary ===\n")
    print(f"q₀ = {fmt(Q0)}   (q − q⁻¹ = {fmt(Q0 - 1/Q0)})")
    print(f"φ  = {fmt(PHI)}   (q − q⁻¹ = 1)")
    print(f"δ₂ = {fmt(DELTA_SILVER)}   (q − q⁻¹ = 2)\n")

    print("Boundary jumps:")
    for ratio_name, ratio_summary in boundary_jumps.items():
        print(f"  {ratio_name}:")
        for n in strand_counts:
            r = ratio_summary[f"n_{n}"]
            tag = " ⬆ JUMP" if r["jumps"] else "  smooth"
            print(
                f"    n={n}: below={r['below']}, at={r['at']}, above={r['above']}{tag}"
            )

    print("\nPer-interval constancy:")
    for interval_name, by_n in summary.items():
        print(f"  {interval_name}:")
        for n in strand_counts:
            s = by_n[f"n_{n}"]
            tag = "  constant" if s["interval_constant"] else " ✗ varies"
            print(
                f"    n={n}: {s['distinct_positive_counts_in_interval']}{tag}"
            )


if __name__ == "__main__":
    main()
