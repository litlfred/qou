#!/usr/bin/env python3
"""Generalized torus-knot Markov trace via q-Schur closed form on H_N(q).

Per author direction 2026-05-25:
  - "refactored to call pn.trace_weights_n_q_schur(2, q) for deduplication"
  - "can we generalize what we have already"

Generalizes `torus_knot_markov_trace_closed_form.py` from H_2-only
(T(2, k)) to ARBITRARY H_N (T(N, k)) via the new Rust upstream
`pn.trace_weights_n_q_schur(N, q)` (PR #1256, commit 4059af433).

## What this script does

For each (N, k) in a target catalogue:

  1. Get q-Schur Plancherel weights y_λ on H_N(q) (closed form, instant)
  2. Build the T(N, k) braid word in B_N: (σ_1 σ_2 ... σ_{N-1})^{k}
  3. Compute χ_λ(braid) per partition λ ⊢ N via pn.chi_lambda_braid
  4. Markov trace: tr_M(T(N, k)) = Σ_λ y_λ · χ_λ(braid)
  5. h-expansion via mpmath polynomial fit

## Cross-check at H_2 (T(2, k))

Reproduces the H_2-hardcoded values from sibling commit `5418678c8`:
  y_(2) = q / [2]_q,  y_(1,1) = q⁻¹ / [2]_q

## Trace convention

q-Schur convention: tr(σ_i) = h = q − q⁻¹. This is the convention used
by the framework's torus-knot work (sibling T(2,k) script + Higgs/Z/W±
identifications), NOT the Wenzl Jones-Markov convention (tr(σ_i) = z)
used by the Borromean mass formula.

## What this script generalizes

Originally H_2 only:
  σ_1^k closure → tr_M(σ_1^k) = y_(2) · q^k + y_(1,1) · (-q⁻¹)^k

Now arbitrary H_N:
  (σ_1 σ_2 ... σ_{N-1})^k closure → tr_M(T(N, k)) = Σ_λ y_λ_q_schur(N) · χ_λ(braid)

H_3 examples: T(3, 4) trefoil twist, T(3, 5) cinquefoil torus knot.
H_4+ examples: T(4, 5), T(5, 6) — higher torus knots.

## Output

- `torus-knot-markov-trace-generalized.witness.json` — per-(N, k)
  tr_M values + h-expansion coefficients.
"""
from __future__ import annotations

from decimal import Decimal as _Dec
import mpmath as _mp_fmt
def _df(x):
    return _Dec(_mp_fmt.nstr(_mp_fmt.mpf(x), 18))

def _save_silent_witness(_wb, extra=None):
    """Write a descriptive/exploratory witness without a vacuous allPassed claim (qou-srvu)."""
    import json as _json
    from qou_substrate.witness import (
        _check_raw_float64,
        _witness_builder_json_default,
        atomic_write_json,
    )
    _out_path = _wb._output_dir / f"{_wb.name}.witness.json"
    _payload = _wb.build()
    if extra:
        _payload.update(extra)
    if _out_path.exists():
        try:
            _existing = _json.loads(_out_path.read_text(encoding="utf-8"))
            for _k, _v in _existing.items():
                if _k.startswith("q0") and _k not in _payload:
                    _payload[_k] = _v
        except Exception:
            pass
    if not _payload.get("assertions"):
        _payload.pop("allPassed", None)
        _payload.pop("assertions", None)
    _check_raw_float64(_payload, _out_path.name)
    return atomic_write_json(_out_path, _payload, default=_witness_builder_json_default)


import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import json
import sys
from pathlib import Path

import mpmath as mp
import pyhecke_native as pn

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps()
Q_0 = Q_MP


def torus_knot_braid_word(N: int, k: int) -> list[tuple[int, int]]:
    """Build the standard torus-knot/link T(N, k) braid word in B_N.

    T(N, k) closure: (σ_1 σ_2 ... σ_{N-1})^k = N·(N-1)·...·1 cycles
    composed k times.

    Returns list of (sign, gen_1based) pairs.
    """
    base = [(1, i + 1) for i in range(N - 1)]
    return base * k


def _q_schur_weights_mp(shapes: list[list[int]], N: int, q_val: mp.mpf) -> list[mp.mpf]:
    """Exact q-Schur closed-form weights y_λ(q) = q^{content_sum(λ)} / [N]_q! in mpmath."""
    h_q = q_val - mp.mpf(1) / q_val
    n_fac = mp.mpf(1)
    for m in range(1, N + 1):
        n_fac *= (q_val ** m - q_val ** (-m)) / h_q
    weights = []
    for shape in shapes:
        c_sum = sum(j - i for i, row in enumerate(shape) for j in range(row))
        weights.append((q_val ** c_sum) / n_fac)
    return weights


def trM_torus_knot(N: int, k: int, q_val: mp.mpf = Q_0, dps: int = 60) -> mp.mpf:
    """tr_M(T(N, k)) via q-Schur closed-form y_λ + chi_lambdas_braid_mpfr.

    Closed form for y_λ on H_N(q) from PR #1256:
      y_λ(q) = q^{content_sum(λ)} / [N]_q!

    Markov trace:
      tr_M(T(N, k)) = Σ_λ y_λ · χ_λ(braid)

    Uses 60-dps MPFR characters via pn.chi_lambdas_braid_mpfr and exact
    mpmath q-Schur weights.
    """
    shapes = pn.partitions_of(N)
    y_lambda = _q_schur_weights_mp(shapes, N, q_val)
    word = torus_knot_braid_word(N, k)
    q_str = mp.nstr(q_val, dps + 5, strip_zeros=False)
    chi_strs = pn.chi_lambdas_braid_mpfr(shapes, word, q_str, dps)
    return mp.fsum(y_lambda[i] * mp.mpf(chi_strs[i]) for i in range(len(shapes)))


def h_expansion_via_fit(N: int, k: int, max_order: int = 6) -> list[mp.mpf]:
    """Fit polynomial in h to tr_M(T(N, k)) over multiple q samples in mpmath."""
    n_samples = max_order + 2
    h_samples = [mp.mpf("0.005") * (i + 1) for i in range(n_samples)]

    tr_values = []
    for h_val in h_samples:
        # q = (h + sqrt(h² + 4)) / 2
        q_mpf = (h_val + mp.sqrt(h_val * h_val + 4)) / 2
        tr = trM_torus_knot(N, k, q_mpf)
        tr_values.append(tr)

    # Fit polynomial in h via mpmath normal equations (avoids f64 Vandermonde noise)
    n_coeffs = max_order + 1
    V = mp.matrix(n_samples, n_coeffs)
    R = mp.matrix(n_samples, 1)
    for i, (h_val, tv) in enumerate(zip(h_samples, tr_values)):
        for j in range(n_coeffs):
            V[i, j] = h_val ** j
        R[i, 0] = tv
    VT = V.T
    coefs = mp.lu_solve(VT * V, VT * R)
    return [coefs[j, 0] for j in range(n_coeffs)]


def main() -> int:
    print("=" * 100)
    print("Generalized torus-knot Markov trace via q-Schur closed form")
    print(f"  q_0 = {_df(Q_0):.10f}    h_0 = {_df(Q_0 - 1/Q_0):.10f}")
    print("=" * 100)
    print()

    # Target catalogue: H_2 (W±/Z/H), H_3 (trefoil family), H_4 (5-strand)
    targets = [
        # H_2 (= sibling 5418678c8 catalogue)
        (2, 4, "T(2,4) = W±"),
        (2, 6, "T(2,6) = Z"),
        (2, 8, "T(2,8) = Higgs"),
        (2, 3, "T(2,3) = trefoil"),
        # H_3
        (3, 2, "T(3,2) = trefoil (= T(2,3) for SnapPy)"),
        (3, 4, "T(3,4)"),
        (3, 5, "T(3,5) = cinquefoil"),
        # H_4
        (4, 3, "T(4,3)"),
        (4, 5, "T(4,5)"),
    ]

    results = []
    for N, k, label in targets:
        print(f"━━ T({N}, {k}) — {label} ━━")
        tr = trM_torus_knot(N, k, Q_0)
        h_coefs = h_expansion_via_fit(N, k, max_order=6)
        print(f"  tr_M(T({N},{k})) at q_0 = {_df(tr):.10f}")
        print(f"  h-expansion: {' + '.join(f'{_df(c):+.4f}·h^{j}' for j, c in enumerate(h_coefs) if abs(c) > mp.mpf('1e-4'))}")
        results.append({
            "N": N, "k": k, "label": label,
            "tr_M_at_q0": fmt(tr),
            "h_expansion": [fmt(c) for c in h_coefs],
        })
        print()

    # Cross-check: H_2 results should match sibling 5418678c8 hardcoded values
    print("=== H_2 cross-check (sibling 5418678c8 hardcode reproduction) ===")
    qi = mp.mpf(1) / Q_0
    sq_2_q = Q_0 + qi
    for k in [3, 4, 6, 8]:
        y_2 = Q_0 / sq_2_q
        y_11 = qi / sq_2_q
        sign = (-1) ** k
        tr_hardcode = y_2 * Q_0 ** k + y_11 * sign * qi ** k
        tr_generic = trM_torus_knot(2, k, Q_0)
        diff = abs(tr_hardcode - tr_generic)
        print(f"  T(2,{k}): hardcode={_df(tr_hardcode):.10f}, generic={_df(tr_generic):.10f}, |diff|={mp.nstr(diff, 3)}")

    # Witness
    w = WitnessBuilder("torus-knot-markov-trace-generalized", engine="python+pyhecke-native")
    w.set_description(
        "Generalized torus-knot Markov trace via q-Schur closed-form weights "
        "(PR #1256 trace_weights_n_q_schur). Extends sibling commit 5418678c8 "
        "from H_2 only (T(2,k) for W/Z/H) to arbitrary H_N (T(N,k) for any N≥2). "
        "Uses exact mpmath q-Schur weights + Rust pn.chi_lambdas_braid_mpfr "
        "directly — no LP, no hardcoded y_λ values. q-Schur convention with "
        "tr(σ_i) = h = q - q⁻¹."
    )
    w.add_parameter("q_0", fmt(Q_0))
    w.add_parameter("trace_convention", "q-Schur (tr(σ_i) = h = q - q⁻¹)")
    w.add_parameter(
        "upstream_function",
        "pn.chi_lambdas_braid_mpfr + exact mpmath q-Schur weights (PR #1256 closed form)",
    )
    w.add_data("per_torus_knot_results", results)

    out = _save_silent_witness(w)
    print(f"\nWitness emitted: {out.name}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
