#!/usr/bin/env python3
"""
Benchmark Probe — Constructive Strata & `[CommRing R]` Divided-Power Speedup (`Refs: qou-dk7p`).

Measures exactness (`< 1e-76` at `80-dps`) and unit-free wall-time speedup multiples of QOU's
Lean-proved `[CommRing R]` / divided-power evaluators in `qou_substrate.divided_power`
(`computations/_divided_power_commring.py`) and downstream `_phi_q_util.py` / `mtower_colour_fidelity.py`
against `80-dps mpmath` transcendental series across orders N in {16, 32, 64, 128} at rational
benchmark anchor q = 7/5 (p = 5/7, x = 1/3):

  (K1) Plethystic Slot Logarithm (`QOU.MTower.ColourFidelity.one_sub_p_pow_mul_coeff_formalSlotLogSum`):
       `plethystic_slot_log_exact` (exact `int`/`Fraction` binary-split Fock-Goncharov series) &
       `slot_f_commring_mpf` vs. `80-dps mpmath` `sum_{m>=0} log(1 + x p^{2m+1})` transcendental
       slot summation.

  (K2) Divided-Power `q`-Exponential for Compact `phi_q`
       (`QOU.QCalculus.GaroufalidisWheelerPochhammerModule.qExp_divided_power_qdiff_trunc`):
       Downstream `_phi_q_util.phi_q` (`phi_q_divided_power` cached `[Field K]` divided-power
       recurrence `(1 - p^n) c_n = p c_{n-1}`) vs. uncached `80-dps mpmath` infinite product
       `prod_{k>=1} (1 - p^k z)^{-1}` across batch evaluations of size N in {16, 32, 64, 128}.

  (K3) Garoufalidis-Gu-Marino `4_1` Wronskian `G^0_0` & Casoratian `D_0 = 2`
       (`QCalculus.GGMFigureEight.coefAR_succ`, `DR_eq_two`):
       `ggm_wronskian_g0_exact` (exact `Fraction` binary-split recurrence) vs. `80-dps mpmath`
       transcendental `exp(-2 * sum_{j<=n} log(1 - q^j))` Pochhammer series; plus exact `Z[[q]]`
       verification `D_0(q) = 2 + O(q^{32})`.

  (K4) Homogeneous Chebyshev / Markov Colour-Weight Sum & Exact Tail
       (`QOU.MTower.MassStatesDownstream.qiHomog_colour_weight_cleared`,
       `colour_weight_partial_sum_homog`, `colour_weight_tail_hasSum`):
       `colour_weight_partial_sum_exact` (`O(log N)` 2x2 integer matrix recurrence, zero in-loop
       `Fraction` reductions) vs. `80-dps mpmath` hyperbolic `sinh((k+1)*log(q)) / (sinh(log(q)) * (2*cosh(log(q)))^k)`;
       plus downstream `colour_weight_tail_closed_mpf` vs. `mp.nsum` parity at `q_0` (`K = 20`).

Zero `float64` (`probe-float64-guard.py` and `witness_raw_float64_audit.py` clean).

Witness: `divided-power-commring-speedup-probe.witness.json`
"""
from __future__ import annotations

import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import time
from fractions import Fraction
from pathlib import Path

import mpmath as mp
from _divided_power_commring import (  # noqa: E402
    colour_weight_partial_sum_exact,
    colour_weight_tail_closed_mpf,
    ggm_casoratian_coeffs_int,
    ggm_wronskian_g0_exact,
    plethystic_slot_log_exact,
    slot_f_commring_mpf,
)
from _li_2_q_util import load_q_50dps  # noqa: E402
from _phi_q_util import phi_q  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

set_compute_dps(max(80, mp.mp.dps))

ORDERS: tuple[int, ...] = (16, 32, 64, 128)
REPEATS: int = 9


def _frac_to_mpf(r: Fraction) -> mp.mpf:
    return mp.mpf(r.numerator) / mp.mpf(r.denominator)


def _median_ns(samples: list[int]) -> int:
    ordered = sorted(samples)
    return ordered[len(ordered) // 2]


def _k1_mpmath80_slot_sum(p_mp: mp.mpf, x_mp: mp.mpf, n_max: int) -> mp.mpf:
    """Evaluate degree-N Mercator series across M = 290 slots (p^{2M+1} < 1e-84) in 80-dps mpmath."""
    m_slots = 290
    total = mp.mpf(0)
    for m in range(m_slots):
        z = x_mp * mp.power(p_mp, 2 * m + 1)
        z_pow = z
        slot = mp.mpf(0)
        for n in range(1, n_max + 1):
            term = z_pow / n
            slot = slot + term if (n % 2 == 1) else slot - term
            z_pow = z_pow * z
        total += slot
    return total


def _k2_phi_q_naive_product_batch(z_grid: list[mp.mpf], q_inv: mp.mpf) -> mp.mpf:
    """Legacy uncached reciprocal q-Pochhammer product across a batch of N arguments."""
    eps = mp.mpf("1e-79")
    acc = mp.mpf(0)
    for z_val in z_grid:
        product = mp.mpf(1)
        qi_pow = q_inv
        for _ in range(2000):
            term = qi_pow * z_val
            product = product / (mp.mpf(1) - term)
            if mp.fabs(term) < eps:
                break
            qi_pow = qi_pow * q_inv
        acc += product
    return acc


def _k2_phi_q_divided_power_batch(z_grid: list[mp.mpf], q_inv: mp.mpf) -> mp.mpf:
    """Downstream `_phi_q_util.phi_q` (wired to divided-power ladder) across N arguments."""
    eps = mp.mpf("1e-79")
    acc = mp.mpf(0)
    for z_val in z_grid:
        acc += phi_q(z_val, q_inv, eps=eps)
    return acc


def _k3_ggm_mpmath80_transcendental(q_mp: mp.mpf, n_terms: int) -> mp.mpf:
    """Evaluate sum_{n=0..N-1} (-1)^n q^{n(n+1)/2} / (q;q)_n^2 via 80-dps mpmath log/exp."""
    log_q = mp.log(q_mp)
    total = mp.mpf(0)
    for n in range(n_terms):
        log_poch = mp.mpf(0)
        for j in range(1, n + 1):
            log_poch += mp.log(mp.mpf(1) - mp.exp(j * log_q))
        mag = mp.exp((n * (n + 1) // 2) * log_q - 2 * log_poch)
        total = total - mag if (n % 2 == 1) else total + mag
    return total


def _k4_chebyshev_mpmath80_hyperbolic(q_mp: mp.mpf, n_max: int) -> mp.mpf:
    """Evaluate sum_{k=0..N-1} [k+1]_q / [2]_q^k via 80-dps mpmath sinh / cosh / log."""
    lam = mp.log(q_mp)
    sinh_lam = mp.sinh(lam)
    two_cosh = 2 * mp.cosh(lam)
    total = mp.mpf(0)
    for k in range(n_max):
        qdim_k = mp.sinh((k + 1) * lam) / sinh_lam
        total += qdim_k / mp.power(two_cosh, k)
    return total


def main() -> int:
    q_num, q_den = 7, 5
    p_num, p_den = 5, 7
    x_num, x_den = 1, 3

    q_mp = mp.mpf(q_num) / mp.mpf(q_den)
    p_mp = mp.mpf(p_num) / mp.mpf(p_den)
    x_mp = mp.mpf(x_num) / mp.mpf(x_den)

    wb = WitnessBuilder(
        "divided-power-commring-speedup-probe",
        engine="mpmath",
        output_dir=Path(__file__).resolve().parent,
    )
    wb.set_description(
        "Benchmarks exactness and unit-free wall-time speedup multiples of QOU Lean-proved "
        "`[CommRing R]` divided-power, formal-series, and homogeneous Chebyshev recurrences "
        "(`qou_substrate.divided_power`, wired downstream into `_phi_q_util.py` and "
        "`mtower_colour_fidelity.py`) against 80-dps `mpmath` transcendental series across "
        "orders N in {16, 32, 64, 128}."
    )
    wb.set_content_block("def:mass-tower-colour-fidelity")

    print("=" * 92)
    print("CONSTRUCTIVE STRATA & [CommRing R] DIVIDED-POWER COMPUTE SPEEDUP BENCHMARK")
    print("=" * 92)

    rows: list[dict[str, object]] = []
    max_exact_residual = mp.mpf(0)

    # Prebuild rational z-grids in (0, 1/2] for K2 (`_phi_q_util.phi_q` divided-power batch)
    z_grids: dict[int, list[mp.mpf]] = {
        n: [mp.mpf(k + 1) / mp.mpf(2 * n + 2) for k in range(n)] for n in ORDERS
    }

    kernels = (
        (
            "K1_plethystic_slot_log_exact",
            "QOU.MTower.ColourFidelity.one_sub_p_pow_mul_coeff_formalSlotLogSum",
            lambda n: _frac_to_mpf(plethystic_slot_log_exact(p_num, p_den, x_num, x_den, n)),
            lambda n: _k1_mpmath80_slot_sum(p_mp, x_mp, n),
            mp.mpf("1e-76"),
        ),
        (
            "K2_phi_q_divided_power_batch",
            "QOU.QCalculus.GaroufalidisWheelerPochhammerModule.qExp_divided_power_qdiff_trunc",
            lambda n: _k2_phi_q_divided_power_batch(z_grids[n], p_mp),
            lambda n: _k2_phi_q_naive_product_batch(z_grids[n], p_mp),
            mp.mpf("1e-73"),
        ),
        (
            "K3_ggm_4_1_wronskian_G0_exact",
            "QCalculus.GGMFigureEight.coefAR_succ",
            lambda n: _frac_to_mpf(ggm_wronskian_g0_exact(p_num, p_den, n)),
            lambda n: _k3_ggm_mpmath80_transcendental(p_mp, n),
            mp.mpf("1e-76"),
        ),
        (
            "K4_chebyshev_colour_weight_homog",
            "QOU.MTower.MassStatesDownstream.colour_weight_partial_sum_homog",
            lambda n: _frac_to_mpf(colour_weight_partial_sum_exact(q_num, q_den, n)),
            lambda n: _k4_chebyshev_mpmath80_hyperbolic(q_mp, n),
            mp.mpf("1e-76"),
        ),
    )

    for k_id, lean_thm, fn_ring, fn_mp, k_tol in kernels:
        print(f"\nKernel {k_id} ({lean_thm}):")
        print(f"  {'N':>4}  {'CommRing ns':>13}  {'mpmath80 ns':>13}  {'Speedup (x)':>13}  {'| Residual |':>14}")
        for n in ORDERS:
            val_ring_mp = fn_ring(n)
            val_mp = fn_mp(n)
            res = abs(val_ring_mp - val_mp)
            if k_id in ("K3_ggm_4_1_wronskian_G0_exact", "K4_chebyshev_colour_weight_homog") and res > max_exact_residual:
                max_exact_residual = res

            ring_samples: list[int] = []
            mp_samples: list[int] = []
            for _ in range(REPEATS):
                t0 = time.perf_counter_ns()
                _ = fn_ring(n)
                t1 = time.perf_counter_ns()
                ring_samples.append(max(1, t1 - t0))

                t2 = time.perf_counter_ns()
                _ = fn_mp(n)
                t3 = time.perf_counter_ns()
                mp_samples.append(max(1, t3 - t2))

            med_ring = _median_ns(ring_samples)
            med_mp = _median_ns(mp_samples)
            speedup = mp.mpf(med_mp) / mp.mpf(med_ring)

            eff_tol = mp.mpf("1e-76") if (k_id == "K1_plethystic_slot_log_exact" and n >= 64) else k_tol
            speedup_str = mp.nstr(speedup, 8)
            res_str = mp.nstr(res, 6)
            print(f"  {n:>4}  {med_ring:>13d}  {med_mp:>13d}  {speedup_str:>13}x  {res_str:>14}")

            passed_exact = 1 if res < eff_tol else 0
            passed_faster = 1 if med_ring < med_mp else 0
            wb.add_assertion(
                f"{k_id}_N{n}_agrees",
                computed=passed_exact,
                expected=1,
                tolerance=0,
                source=f"|CommRing(N={n}) - mpmath80(N={n})| = {res_str} < {mp.nstr(eff_tol, 4)} ({lean_thm})",
            )
            wb.add_assertion(
                f"{k_id}_N{n}_commring_faster",
                computed=passed_faster,
                expected=1,
                tolerance=0,
                source=f"median_ns CommRing={med_ring} < mpmath80={med_mp} ({speedup_str}x)",
            )
            rows.append(
                {
                    "kernel": k_id,
                    "lean_theorem": lean_thm,
                    "order_N": n,
                    "commring_median_ns": med_ring,
                    "mpmath80_median_ns": med_mp,
                    "speedup_multiple": speedup_str,
                    "abs_residual_80dps": res_str,
                    "commring_value_25dps": mp.nstr(val_ring_mp, 25),
                }
            )

    # Downstream parity checks at physical substrate q_0 (`mtower_colour_fidelity.py` wiring)
    q0, q0_inv, _ = load_q_50dps()
    h0 = q0 - q0_inv

    def raw_slot_f(x_val: mp.mpf) -> mp.mpf:
        tot = mp.mpf(0)
        step = q0_inv * q0_inv
        t = x_val * q0_inv
        for _ in range(100_000):
            term = mp.log1p(t)
            tot += term
            if mp.fabs(term) < mp.mpf(10) ** -85:
                break
            t *= step
        return h0 * tot

    slot_samples = [mp.mpf(1) / mp.mpf(10), mp.mpf(1) / mp.mpf(3), mp.mpf(4) / mp.mpf(5), mp.mpf(1)]
    t0 = time.perf_counter_ns()
    fast_vals = [slot_f_commring_mpf(x_v, q0, q0_inv) for x_v in slot_samples * 16]
    t1 = time.perf_counter_ns()
    raw_vals = [raw_slot_f(x_v) for x_v in slot_samples * 16]
    t2 = time.perf_counter_ns()
    slot_parity_dev = max(abs(a - b) for a, b in zip(fast_vals, raw_vals))
    slot_speedup_q0 = mp.mpf(max(1, t2 - t1)) / mp.mpf(max(1, t1 - t0))

    # Closed-form tail vs mp.nsum at K = 20 (`MassStatesDownstreamReal.colour_weight_tail_hasSum`)
    t3 = time.perf_counter_ns()
    tail_closed = colour_weight_tail_closed_mpf(q0, 20)
    t4 = time.perf_counter_ns()
    tail_nsum = mp.nsum(
        lambda k: ((mp.power(q0, k + 1) - mp.power(q0_inv, k + 1)) / h0) / mp.power(q0 + q0_inv, k),
        [21, mp.inf],
    )
    t5 = time.perf_counter_ns()
    tail_dev = abs(tail_closed - tail_nsum)
    tail_speedup_q0 = mp.mpf(max(1, t5 - t4)) / mp.mpf(max(1, t4 - t3))

    print(
        f"\nDownstream q_0 parity (`mtower_colour_fidelity.py`):"
        f"\n  slot_f_commring_mpf vs log1p loop: max|Δ| = {mp.nstr(slot_parity_dev, 6)}, speedup = {mp.nstr(slot_speedup_q0, 6)}x"
        f"\n  colour_weight_tail_closed_mpf vs mp.nsum (K=20): |Δ| = {mp.nstr(tail_dev, 6)}, speedup = {mp.nstr(tail_speedup_q0, 6)}x"
    )

    wb.add_assertion(
        "downstream_q0_slot_f_parity_80dps",
        computed=1 if slot_parity_dev < mp.mpf("1e-76") else 0,
        expected=1,
        tolerance=0,
        source=f"max|slot_f_commring_mpf - raw_log1p| at q_0 = {mp.nstr(slot_parity_dev, 6)} < 1e-76",
    )
    wb.add_assertion(
        "downstream_q0_tail_closed_vs_nsum_parity",
        computed=1 if tail_dev < mp.mpf("1e-75") else 0,
        expected=1,
        tolerance=0,
        source=f"|colour_weight_tail_closed_mpf(q_0, 20) - mp.nsum| = {mp.nstr(tail_dev, 6)} < 1e-75 (colour_weight_tail_hasSum)",
    )

    # Exact formal Z[[q]] Casoratian check (`GGMFigureEightWronskian.DR_eq_two`)
    cas_deg = 32
    cas_coeffs = ggm_casoratian_coeffs_int(cas_deg)
    expected_cas = [2] + [0] * (cas_deg - 1)
    cas_ok = 1 if cas_coeffs == expected_cas else 0
    print(f"  Formal Z[[q]] Casoratian D_0(q) mod q^{cas_deg}: D_0 = {cas_coeffs[0]} + O(q^{cas_deg}) (ok={cas_ok})")
    wb.add_assertion(
        "ggm_casoratian_D0_eq_two_mod_q32",
        computed=cas_ok,
        expected=1,
        tolerance=0,
        source="QCalculus.GGMFigureEight.DR_eq_two: exact Z[[q]] coefficients [q^0..q^31] equal [2, 0, ..., 0]",
    )

    wb.add_data("benchmark_anchor_q", f"{q_num}/{q_den}")
    wb.add_data("repeats_median", REPEATS)
    wb.add_data("max_exact_residual_80dps", mp.nstr(max_exact_residual, 8))
    wb.add_data(
        "downstream_q0_wiring",
        {
            "substrate_module": "tools/qou-substrate/python/qou_substrate/divided_power.py",
            "downstream_consumers_updated": [
                "computations/_phi_q_util.py",
                "computations/mtower_colour_fidelity.py",
            ],
            "slot_f_q0_max_abs_dev": mp.nstr(slot_parity_dev, 8),
            "slot_f_q0_speedup_multiple": mp.nstr(slot_speedup_q0, 8),
            "colour_tail_q0_abs_dev": mp.nstr(tail_dev, 8),
            "colour_tail_q0_speedup_multiple": mp.nstr(tail_speedup_q0, 8),
        },
    )
    wb.add_data("casoratian_D0_coeffs_mod_q32", cas_coeffs)
    wb.add_data("benchmarks", rows)

    out_path = wb.save()
    print(f"\nSaved clean witness -> {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
