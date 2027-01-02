"""
fr_pullback_cosh_h_test.py — Phase 5h probe.

Tests whether integrating the Phase 5b cosh(h) correction into the
depth-stratified FR-pullback formula closes the residual 1.54× variance
left over after PR #826's K_3* = 4_1 resolution and Phase 5f's
(K_1*, K_2*) sweep showed both are essentially flat.

Background:
  - PR #826 + Phase 5f (PR #831): K_3* = 4_1 brings variance from
    1.82× (uniform) to 1.551×; FR at k=1, 2 marginal (+0.5%).
  - Phase 5b (PR #819 `alpha-cosh-h-z-step-correction`): at the
    |Δ_λ*| single-block level, α ≈ [3]_q² · cosh(h) to 0.022%.
  - Hypothesis: cosh(h) is a structural correction missing from the
    depth-stratified formula. The 1.54× variance is the *integrated*
    consequence of this missing correction.

This probe tests four injection points:

  Variant 1: α_2 → α_2 · cosh(h)              (z² Markov-skein layer)
  Variant 2: α_3 → α_3 · cosh(h)              (chirality layer)
  Variant 3: α_2 → α_2 · cosh(h), α_3 → α_3 · cosh(h)
  Variant 4: B_pred → B_pred · cosh(h)        (global gain)
  Variant 5: α_2 → α_2 / cosh(h)              (reciprocal check)
  Variant 6: dim_q² weight → dim_q² · cosh(h) (per-partition)

Each variant is tested against the K_3* = 4_1 baseline (variance 1.551×
from PR #826). Reports best variance + which variant.

  Ref: `alpha-cosh-h-z-step-correction`
  Ref: `depth-stratified-frobenius-reciprocity` (retired; record docs/audits/2026-10-11-retired-label-records.md §F)
  Ref: PR #826, PR #819 Phase 5b, PR #831 Phase 5f

Retired-label note: a block named above with a backticked stem and no
`prop:`/`conj:` prefix has NO carrier in folio/ — it was demoted to
_deprecated/ and is recorded in docs/audits/2026-10-11-retired-label-records.md §A,
with the statement it carried and the command to recover its content.
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
from qou_substrate.particles import nuclide as _nuclide  # noqa: E402  (particle catalogue)
import functools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import mpmath as mp  # noqa: E402

import pyhecke_native  # noqa: E402
from _precision import set_compute_dps, fmt, fmt_datum  # noqa: E402
set_compute_dps(85)
from witness_base import WitnessBuilder  # noqa: E402
from codata_constants import M_E_MEV, AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION  # noqa: E402
from q_parameter import Q_MP as Q0  # noqa: E402


B_AME = {
    "D":   AME_B_DEUTERON_MEV_VALIDATION,
    "T":   AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
}
AME_SIG = {"D": 8, "T": 8, "3He": 9, "4He": 9}

ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He")}

# K_3* = 4_1 from PR #826 empirical resolution.
K_3_STAR_4_1_CONWAY = (1, -2, 1, -2)


def conway_to_pyhecke(word_signed):
    out = []
    for s in word_signed:
        sign = 1 if s > 0 else -1
        out.append((sign, abs(s)))
    return out


K_3_STAR_WORD = conway_to_pyhecke(K_3_STAR_4_1_CONWAY)


def vanishing_threshold() -> mp.mpf:
    return mp.mpf(10) ** (5 - mp.mp.dps)


def alpha_k_base(k: int) -> mp.mpf:
    """Base alpha_k per binding_depth_stratified_rust.py."""
    z_mark = Q0**3 / (Q0**2 + 1)
    G = mp.catalan
    if k in (0, 1, 3):
        return mp.mpf(1)
    if k == 2:
        return z_mark ** 2
    return mp.mpf(str(M_E_MEV)) * 8 * G


def _hooks(shape: tuple[int, ...]) -> list[int]:
    conj = [sum(1 for r in shape if r > c) for c in range(shape[0])]
    return [shape[i] - j + conj[j] - i - 1
            for i in range(len(shape)) for j in range(shape[i])]


@functools.lru_cache(maxsize=None)
def _qint_mp(k: int) -> mp.mpf:
    return (Q0 ** k - (1 / Q0) ** k) / (Q0 - 1 / Q0)


@functools.lru_cache(maxsize=None)
def qfac(n: int, _q=None) -> mp.mpf:
    out = mp.mpf(1)
    for k in range(1, n + 1):
        out *= _qint_mp(k)
    return out


@functools.lru_cache(maxsize=None)
def dim_q(shape: tuple[int, ...], _q=None) -> mp.mpf:
    shape = tuple(shape)
    num = qfac(sum(shape))
    den = mp.mpf(1)
    for hk in _hooks(shape):
        den *= _qint_mp(hk)
    return num / den


@functools.lru_cache(maxsize=None)
def _chi_lambda_braid_mpfr_cached(
    shape_t: tuple[int, ...],
    word_t: tuple[tuple[int, int], ...],
    q_str: str,
    dps: int,
) -> str:
    return pyhecke_native.chi_lambda_braid_mpfr(
        list(shape_t), [(int(s), int(g)) for (s, g) in word_t], q_str, dps
    )


def chi_lambda_braid_via_rust(shape, braid_word_signed, q_mp):
    """chi_lambda(beta) via the MPFR native entry (2026-11-21); was the f64
    `chi_lambda_braid` at float(q), which capped every B_MeV at ~1e-16."""
    word = tuple((int(s), int(g)) for (s, g) in braid_word_signed)
    dps = mp.mp.dps
    q_str = mp.nstr(q_mp, dps + 5)
    return mp.mpf(_chi_lambda_braid_mpfr_cached(tuple(shape), word, q_str, dps))


def fr_pullback_weights_k3(by_partition, n_strands, q_f64,
                            per_partition_cosh_multiplier=False,
                            h_val=None):
    """K_3* = 4_1 FR pullback at depth 3 only, with optional cosh(h)
    multiplier on the dim_q² weight (Variant 6)."""
    qfact = qfac(n_strands, Q0)
    eps = vanishing_threshold()
    weights = {}
    chi_at_3 = {}
    z_norm = mp.mpf(0)
    s_uniform = mp.mpf(0)
    cosh_h = mp.cosh(h_val) if (per_partition_cosh_multiplier and h_val is not None) else mp.mpf(1)
    for p in by_partition:
        shape = tuple(p["partition"])
        depth = len(shape) - 1
        dq = dim_q(shape, Q0)
        dq_sq = (dq * dq)
        if per_partition_cosh_multiplier:
            dq_sq = dq_sq * cosh_h
        if depth != 3:
            weights[shape] = dq_sq / qfact
            continue
        s_uniform += dq_sq / qfact
        try:
            chi_K = chi_lambda_braid_via_rust(list(shape), K_3_STAR_WORD, q_f64)
        except (ValueError, RuntimeError, OverflowError):
            chi_K = mp.mpf(0)
        chi_at_3[shape] = chi_K
        z_norm += dq_sq * mp.fabs(chi_K)
    if z_norm < eps:
        for shape in chi_at_3:
            dq = dim_q(shape, Q0)
            dq_sq = (dq * dq) * cosh_h
            weights[shape] = dq_sq / qfact
    else:
        scale = s_uniform / z_norm
        for shape, chi_K in chi_at_3.items():
            dq = dim_q(shape, Q0)
            dq_sq = (dq * dq) * cosh_h
            weights[shape] = dq_sq * mp.fabs(chi_K) * scale
    return weights


def phi_k_with_weights(by_partition, k, weights):
    total = mp.mpf(0)
    eps = vanishing_threshold()
    for p in by_partition:
        shape = tuple(p["partition"])
        if len(shape) - 1 != k:
            continue
        chi = mp.mpf(str(p["chi_lambda"]))
        dq = dim_q(shape, Q0)
        magnitude = mp.fabs(chi) * dq
        if magnitude < eps:
            continue
        w = weights.get(shape, mp.mpf(0))
        total += w * mp.log(magnitude)
    return total


def compute_B_with_variant(atom, variant):
    """Compute B with one of the cosh(h)-injection variants."""
    Z, N = ZN[atom]
    A = Z + N
    n_strands = 3 * A
    w_path = HERE / f"atom-chi-rust-{atom.lower()}.witness.json"
    if not w_path.exists():
        return {"deferred": True}
    w = json.loads(w_path.read_text())
    atom_data = w["data"]["atom"]
    free_data = w["data"]["free"]
    q_f64 = Q0   # name kept for the call sites; it is the mpf proton pin now

    q_mp = mp.mpf(str(Q0))
    h_val = q_mp - 1 / q_mp
    cosh_h = mp.cosh(h_val)

    per_part_cosh = (variant == "v6_dim_q2_times_cosh_h")
    w_atom = fr_pullback_weights_k3(atom_data["by_partition"], n_strands, q_f64,
                                      per_part_cosh, h_val)
    w_free = fr_pullback_weights_k3(free_data["by_partition"], n_strands, q_f64,
                                      per_part_cosh, h_val)

    B_dim = mp.mpf(0)
    for k in range(n_strands):
        ak = alpha_k_base(k)
        # Apply variant-specific alpha multipliers
        if variant == "v1_alpha_2_x_cosh_h" and k == 2:
            ak = ak * cosh_h
        elif variant == "v2_alpha_3_x_cosh_h" and k == 3:
            ak = ak * cosh_h
        elif variant == "v3_alpha_2_and_3_x_cosh_h" and k in (2, 3):
            ak = ak * cosh_h
        elif variant == "v5_alpha_2_div_cosh_h" and k == 2:
            ak = ak / cosh_h
        # Variants v4 and v6 are applied outside the alpha loop
        phi_a = phi_k_with_weights(atom_data["by_partition"], k, w_atom)
        phi_f = phi_k_with_weights(free_data["by_partition"], k, w_free)
        B_dim += ak * (phi_f - phi_a)

    if variant == "v4_global_cosh_h":
        B_dim = B_dim * cosh_h

    # alpha_k_base() already includes the m_e·8G factor for k≥4
    # (matches binding_depth_stratified_rust.py:62), so B_dim is in
    # MeV.  Do NOT multiply by M_E_MEV again — see #831 Copilot review.
    B_MeV = B_dim
    B_ame = B_AME[atom]
    return {
        # Full precision end to end since 2026-11-21: the characters come
        # from chi_lambda_braid_mpfr and dim_q/qfac take the mpf q.
        "B_MeV": fmt(B_MeV), "B_AME_MeV": fmt_datum(B_ame, AME_SIG[atom]),
        "ratio_pred_over_AME": B_MeV / B_ame,
    }


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("fr-pullback-cosh-h")
    builder.set_description(
        "Phase 5h: probe whether injecting Phase 5b's cosh(h) correction "
        "into the depth-stratified FR-pullback formula closes the "
        "residual 1.54× variance left after PR #826's K_3* = 4_1 "
        "resolution. Tests 6 injection points: α_2·cosh(h), α_3·cosh(h), "
        "both, global·cosh(h), α_2/cosh(h), and per-partition dim_q² "
        "weight×cosh(h). K_3* = 4_1 fixed; baseline 1.551× (PR #826)."
    )
    builder.set_content_block("conj:alpha-cosh-h-z-step-correction")
    builder.add_parameter("q_0", fmt(Q0))
    builder.add_parameter("K_3_star", "4_1")

    q_mp = Q0
    h_val = q_mp - 1 / q_mp
    cosh_h = mp.cosh(h_val)
    builder.add_parameter("h", fmt(h_val))
    builder.add_parameter("cosh_h", fmt(cosh_h))
    print(f"  q_0 = {mp.nstr(Q0, 7)}, h = {mp.nstr(h_val, 7)}, cosh(h) = {mp.nstr(cosh_h, 7)}\n")

    variants = [
        "baseline",
        "v1_alpha_2_x_cosh_h",
        "v2_alpha_3_x_cosh_h",
        "v3_alpha_2_and_3_x_cosh_h",
        "v4_global_cosh_h",
        "v5_alpha_2_div_cosh_h",
        "v6_dim_q2_times_cosh_h",
    ]

    results = {}
    for variant in variants:
        per_atom = {}
        ratios = []
        for atom in ("D", "T", "3He", "4He"):
            r = compute_B_with_variant(atom, variant)
            if "deferred" not in r:
                per_atom[atom] = r
                ratios.append(r["ratio_pred_over_AME"])
        pos = [x for x in ratios if x > 0]
        var = max(pos) / min(pos) if len(pos) >= 2 else mp.inf
        results[variant] = {"per_atom": per_atom, "variance_max_min": var}
    # serialise the mpf ratios/variances with fmt only at the witness edge
    def _ser(o):
        if isinstance(o, mp.mpf):
            return fmt(o) if mp.isfinite(o) else "inf"
        if isinstance(o, dict):
            return {k: _ser(v) for k, v in o.items()}
        return o

    baseline_var = results["baseline"]["variance_max_min"]
    print(f"=== Variant comparison (vs K_3*=4_1 baseline, variance {mp.nstr(baseline_var, 6)}×) ===\n")
    print(f"  {'variant':<32} {'variance':>10}  vs baseline")
    for variant in variants:
        v = results[variant]["variance_max_min"]
        delta = (baseline_var - v) / baseline_var * 100 if mp.isfinite(v) else mp.mpf(0)
        print(f"  {variant:<32} {mp.nstr(v, 6):>10}  ({mp.nstr(delta, 4)}%)")

    # Find best non-baseline variant
    non_baseline_variants = [v for v in variants if v != "baseline"]
    best_variant = min(non_baseline_variants,
                       key=lambda v: results[v]["variance_max_min"])
    best_var = results[best_variant]["variance_max_min"]
    delta_pct = (baseline_var - best_var) / baseline_var * 100

    print(f"\n  BEST cosh(h)-injection variant: {best_variant}")
    print(f"  Variance: {mp.nstr(best_var, 6)}× (vs baseline {mp.nstr(baseline_var, 6)}×, {mp.nstr(delta_pct, 4)}%)")
    if delta_pct > 1:
        verdict = f"cosh(h)-injection HELPS at {best_variant}; +{mp.nstr(delta_pct, 3)}%"
    elif delta_pct > -1:
        verdict = (f"cosh(h)-injection is NEUTRAL (best variant {best_variant} "
                   f"changes variance by {mp.nstr(delta_pct, 3)}% — within noise)")
    else:
        verdict = (f"cosh(h)-injection REGRESSES at every tested variant; "
                   f"best is still {best_variant} at {mp.nstr(delta_pct, 3)}%")
    builder.add_data("verdict", verdict)
    builder.add_data("results", _ser(results))
    builder.add_data("best_variant", best_variant)
    builder.add_data("best_variance", fmt(best_var))
    builder.add_data("improvement_pct_vs_baseline", fmt(delta_pct))
    print(f"\n  Verdict: {verdict}")

    builder.add_assertion(
        "best_variance_finite",
        computed=fmt(best_var) if mp.isfinite(best_var) else fmt(mp.mpf(10) ** 9),
        expected="0",
        tolerance="10",
        unit="variance",
        source=(
            f"cosh(h) injection probe — all 6 variants completed; "
            f"best variant '{best_variant}' at variance {mp.nstr(best_var, 6)}×."
        ),
    )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
