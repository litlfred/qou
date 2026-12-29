"""
fr_pullback_k1_k2_test.py — Phase 5f probe.

Extends the FR-pullback test of `fr_pullback_k3_test.py` (PR #826) to
curvature ranks k=1 and k=2. Per
[`depth-stratified-frobenius-reciprocity` (retired; record docs/audits/2026-10-11-retired-label-records.md §F)](../../folio/quantum-observable-universe/braids-and-knots/depth-stratified-frobenius-reciprocity.md):

  K_1*, K_2* are open structural questions; candidate sets are
  K_1* ∈ {4_1, 5_2}, K_2* ∈ {5_2, 6_1}, plus the unknot control
  and the torus-knot lepton-generation candidates {3_1, 5_1, 7_1}
  from PR #819 Phase 5d.5.

K_3* = 4_1 is fixed per PR #826's empirical resolution; this probe
tests whether adding FR pullback at k=1 and / or k=2 (with K_3* = 4_1
already pulled back at depth 3) closes the residual variance further
below #826's 1.551× best.

The script reuses #826's canonical-braid-words-from-Conway converter
and S_uniform_at_depth-preserving weight normalization. It also
inherits #826's KnotInfo cross-validation of canonical braid words
via hyperbolic volume.

  Ref: `depth-stratified-frobenius-reciprocity` (retired; record docs/audits/2026-10-11-retired-label-records.md §F)
  Ref: PR #826 (fr_pullback_k3_test.py) — infrastructure source
  Ref: PR #819 Phase 5d.5 — torus-knot candidates
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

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
from q_parameter import Q_MP as Q0, Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.constants import Q_MP as Q0_PROTON  # noqa: E402 — anchor-independent proton pin (qou-6p3b Tranche C)


B_AME = {
    "D":   AME_B_DEUTERON_MEV_VALIDATION,
    "T":   AME_B_TRITIUM_MEV_VALIDATION,
    "3He": AME_B_HE3_MEV_VALIDATION,
    "4He": AME_B_HE4_MEV_VALIDATION,
}
AME_SIG = {"D": 8, "T": 8, "3He": 9, "4He": 9}

ZN = {_lab: _nuclide(_lab).zn for _lab in ("D", "T", "3He", "4He")}


# Distinguished hyperbolic-knot candidates, by depth.  Braid words
# in Conway-signed form (positive = σ_g, negative = σ_g^{-1});
# cross-validated against KnotInfo via hyperbolic volume.
#
# Sources:
#   - 4_1, 5_2, 6_1: from PR #826 (verified canonical via volume).
#   - 3_1, 5_1, 7_1: (2, m)-torus knots from PR #819 Phase 5d.5
#                    (knot-particle dictionary lepton generations).
#   - unknot: trivial control (Plancherel-uniform = no FR pullback).
CANDIDATE_KNOTS_CONWAY = {
    "unknot": ((), 0.0),
    "3_1":    ((1, 1, 1), 0.0),                # (2,3)-torus = electron
    "4_1":    ((1, -2, 1, -2), _NI.VOL_4_1_7DP),     # figure-eight
    "5_1":    ((1, 1, 1, 1, 1), 0.0),          # (2,5)-torus = muon
    "5_2":    ((1, 1, 1, -2, 1, -2), _NI.VOL_THREE_TWIST_7DP),
    "6_1":    ((1, 1, -2, 1, -2, -2), 3.1639633),
    "7_1":    ((1, 1, 1, 1, 1, 1, 1), 0.0),    # (2,7)-torus = tau
}


def conway_to_pyhecke(word_signed: tuple[int, ...]) -> list[tuple[int, int]]:
    """Convert Conway-signed braid word to pyhecke_native (sign, |gen|)."""
    out: list[tuple[int, int]] = []
    for s in word_signed:
        sign = 1 if s > 0 else -1
        g = abs(s)
        out.append((sign, g))
    return out


CANDIDATE_KNOTS = {
    name: conway_to_pyhecke(w_signed)
    for name, (w_signed, _vol) in CANDIDATE_KNOTS_CONWAY.items()
}


def vanishing_threshold() -> mp.mpf:
    return mp.mpf(10) ** (5 - mp.mp.dps)


def alpha_k(k: int) -> mp.mpf:
    """Structural prefactor per `plancherel-term-7-formulation` (retired; record docs/audits/2026-10-11-retired-label-records.md §E)."""
    z_mark = Q0**3 / (Q0**2 + 1)
    G = mp.catalan
    if k in (0, 1, 3):
        return mp.mpf(1)
    if k == 2:
        return z_mark ** 2
    return M_E_MEV * 8 * G


def _hooks(shape: tuple[int, ...]) -> list[int]:
    conj = [sum(1 for r in shape if r > c) for c in range(shape[0])]
    return [shape[i] - j + conj[j] - i - 1
            for i in range(len(shape)) for j in range(shape[i])]


@functools.lru_cache(maxsize=None)
def _qint_mp(k: int) -> mp.mpf:
    q = Q0_PROTON
    return (q ** k - (1 / q) ** k) / (q - 1 / q)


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
    shape: tuple[int, ...],
    word_tuple: tuple[tuple[int, int], ...],
    dps: int,
) -> str:
    word = [(int(s), int(g)) for (s, g) in word_tuple]
    return pyhecke_native.chi_lambda_braid_mpfr(
        list(shape), word, Q_50_DIGIT_STR, dps
    )


def chi_lambda_braid_via_rust(shape, braid_word_signed) -> mp.mpf:
    """Compute χ^λ(β) at q₀ via `pyhecke_native.chi_lambda_braid_mpfr`."""
    dps = max(50, mp.mp.dps)
    s_str = _chi_lambda_braid_mpfr_cached(
        tuple(shape), tuple((int(s), int(g)) for (s, g) in braid_word_signed), dps
    )
    return mp.mpf(s_str)


def fr_pullback_weights_per_depth(
    by_partition: list,
    n_strands: int,
    K_per_depth: dict,
) -> tuple[dict, dict]:
    """Compute per-partition weights with FR pullback at the depths
    specified by `K_per_depth` (a mapping {k: knot_word}).

    Partitions at depths NOT in `K_per_depth` get the uniform
    Plancherel weight `dim_q²/[n]_q!`.  Partitions at depths IN
    `K_per_depth` get the FR-pulled-back weight, with normalization
    preserving the per-depth total (per #826).

    Returns (weights_by_partition_shape, errors_by_shape).
    """
    qfact = qfac(n_strands, Q0_PROTON)
    eps = vanishing_threshold()

    weights: dict = {}
    errors: dict = {}

    # Per-depth bookkeeping for FR pullback normalization.
    chi_per_depth: dict = {k: {} for k in K_per_depth}
    z_norm_per_depth: dict = {k: mp.mpf(0) for k in K_per_depth}
    s_uniform_per_depth: dict = {k: mp.mpf(0) for k in K_per_depth}

    for p in by_partition:
        shape = tuple(p["partition"])
        depth = len(shape) - 1
        dq = dim_q(shape, Q0_PROTON)
        dq_sq = dq * dq
        if depth not in K_per_depth:
            weights[shape] = dq_sq / qfact
            continue
        knot_word = K_per_depth[depth]
        s_uniform_per_depth[depth] += dq_sq / qfact
        if not knot_word:
            # unknot baseline: set χ^λ = 1 constant so that the FR
            # pullback weight reduces to uniform Plancherel.  With
            #   chi_K = 1, Z_norm = Σ_μ dim_q²(μ) = [n]_q!,
            # giving w_λ^{(unknot)} = dim_q²/[n]_q! · S_{uniform,k} —
            # exactly the uniform Plancherel weight at depth k.  Per
            # #831 Copilot review (the previous chi_K = dq made
            # weights proportional to dim_q^3, not the uniform
            # Plancherel claim in this comment).
            chi_K = mp.mpf(1)
        else:
            try:
                chi_K = chi_lambda_braid_via_rust(list(shape), knot_word)
            except (ValueError, RuntimeError, OverflowError) as exc:
                chi_K = mp.mpf(0)
                errors[shape] = f"{type(exc).__name__}: {exc}"
        chi_per_depth[depth][shape] = chi_K
        z_norm_per_depth[depth] += dq_sq * mp.fabs(chi_K)

    # Apply normalization per depth.
    for k in K_per_depth:
        z = z_norm_per_depth[k]
        s = s_uniform_per_depth[k]
        if z < eps:
            for shape in chi_per_depth[k]:
                dq = dim_q(shape, Q0_PROTON)
                weights[shape] = (dq * dq) / qfact
        else:
            scale = s / z
            for shape, chi_K in chi_per_depth[k].items():
                dq = dim_q(shape, Q0_PROTON)
                weights[shape] = (dq * dq) * mp.fabs(chi_K) * scale
    return weights, errors


def phi_k_with_weights(by_partition: list, k: int, weights: dict) -> mp.mpf:
    """Φ_k(β) using arbitrary per-partition weight."""
    total = mp.mpf(0)
    eps = vanishing_threshold()
    for p in by_partition:
        shape = tuple(p["partition"])
        if len(shape) - 1 != k:
            continue
        chi = mp.mpf(str(p["chi_lambda"]))
        dq = dim_q(shape, Q0_PROTON)
        magnitude = mp.fabs(chi) * dq
        if magnitude < eps:
            continue
        w = weights.get(shape, mp.mpf(0))
        total += w * mp.log(magnitude)
    return total


def compute_B_with_K(atom: str, K_per_depth: dict) -> dict:
    """Compute B(K) with FR pullback at the specified depths."""
    Z, N = ZN[atom]
    A = Z + N
    n_strands = 3 * A
    w_path = HERE / f"atom-chi-rust-{atom.lower()}.witness.json"
    if not w_path.exists():
        return {"deferred": True, "reason": f"need atom-chi-rust-{atom.lower()}"}
    w = json.loads(w_path.read_text())
    atom_data = w["data"]["atom"]
    free_data = w["data"]["free"]

    w_atom, _ = fr_pullback_weights_per_depth(
        atom_data["by_partition"], n_strands, K_per_depth)
    w_free, _ = fr_pullback_weights_per_depth(
        free_data["by_partition"], n_strands, K_per_depth)

    B_dim = mp.mpf(0)
    per_depth_contrib: dict = {}
    for k in range(n_strands):
        ak = alpha_k(k)
        phi_a = phi_k_with_weights(atom_data["by_partition"], k, w_atom)
        phi_f = phi_k_with_weights(free_data["by_partition"], k, w_free)
        delta = phi_f - phi_a
        contrib = ak * delta
        B_dim += contrib
        if mp.fabs(delta) > mp.mpf("1e-12"):
            per_depth_contrib[k] = {
                "alpha_k": fmt(ak), "delta_phi": fmt(delta),
                "contrib": fmt(contrib),
            }

    # alpha_k_base() already includes the m_e·8G factor for k≥4
    # (matches binding_depth_stratified_rust.py:62), so B_dim is in
    # MeV.  Do NOT multiply by M_E_MEV again — see #831 Copilot review.
    B_MeV = B_dim
    B_ame = B_AME[atom]
    ratio_mp = B_MeV / B_ame
    return {
        "B_MeV": fmt(B_MeV), "B_AME_MeV": fmt_datum(B_ame, AME_SIG[atom]),
        "ratio_pred_over_AME": fmt(ratio_mp),
        "_ratio_mp": ratio_mp,
        "per_depth_contrib": per_depth_contrib,
    }


def main() -> int:
    set_compute_dps(85)
    builder = WitnessBuilder("fr-pullback-k1-k2")
    builder.set_description(
        "Phase 5f: FR-pullback variance test at k=1 and k=2, "
        "extending PR #826's k=3 infrastructure. K_3* fixed at 4_1 "
        "(per #826). Sweeps (K_1*, K_2*) over a candidate set "
        "including hyperbolic knots {4_1, 5_2, 6_1} and torus-knot "
        "lepton-generation candidates {3_1, 5_1, 7_1} from PR #819 "
        "Phase 5d.5. Reports the (K_1*, K_2*) pair that minimises "
        "variance across D / T / ³He / ⁴He."
    )
    builder.set_content_block("conj:depth-stratified-frobenius-reciprocity")
    builder.add_parameter("q_0", Q_50_DIGIT_STR)
    builder.add_parameter("K_3_star_fixed", "4_1")

    print(f"  q_0 = {Q_50_DIGIT_STR}")
    print(f"  K_3* fixed = 4_1 (per PR #826 empirical resolution)\n")

    # Baseline: K_3* = 4_1 only (matches #826's best result).
    K_3 = CANDIDATE_KNOTS["4_1"]
    baseline_K = {3: K_3}

    print("=== Baseline (FR at k=3 only, K_3* = 4_1) ===")
    baseline_per_atom = {}
    baseline_ratios: list[mp.mpf] = []
    for atom in ("D", "T", "3He", "4He"):
        r = compute_B_with_K(atom, baseline_K)
        if "deferred" not in r:
            rmp = r.pop("_ratio_mp")
            baseline_per_atom[atom] = r
            baseline_ratios.append(rmp)
            print(f"    {atom}: ratio = {mp.nstr(rmp, 7)}")
    baseline_var = max(baseline_ratios) / min(baseline_ratios) if baseline_ratios else None
    print(f"    baseline variance (K_3* = 4_1 only): {mp.nstr(baseline_var, 5)}×\n")
    builder.add_data("baseline_K_3_only", {
        "per_atom": baseline_per_atom,
        "variance_max_min": fmt(baseline_var) if baseline_var is not None else None,
    })

    # Sweep (K_1*, K_2*) candidate pairs with K_3* = 4_1.
    candidate_K1 = [n for n in CANDIDATE_KNOTS_CONWAY if n != "7_1"]
    candidate_K2 = [n for n in CANDIDATE_KNOTS_CONWAY if n != "7_1"]
    # 7_1 needs B_3 → braid index 2 OK, but skip to keep grid small.

    print(f"=== (K_1*, K_2*) grid sweep ({len(candidate_K1)}×{len(candidate_K2)} = "
          f"{len(candidate_K1)*len(candidate_K2)}) ===")
    results = []
    for K1_name in candidate_K1:
        for K2_name in candidate_K2:
            K_per_depth = {
                1: CANDIDATE_KNOTS[K1_name],
                2: CANDIDATE_KNOTS[K2_name],
                3: K_3,
            }
            per_atom = {}
            ratios: list[mp.mpf] = []
            for atom in ("D", "T", "3He", "4He"):
                r = compute_B_with_K(atom, K_per_depth)
                if "deferred" not in r:
                    rmp = r.pop("_ratio_mp")
                    per_atom[atom] = r
                    ratios.append(rmp)
            if len(ratios) >= 2:
                pos = [x for x in ratios if x > 0]
                var = max(pos) / min(pos) if len(pos) >= 2 else mp.inf
            else:
                var = mp.inf
            results.append({
                "K_1_star": K1_name, "K_2_star": K2_name, "K_3_star": "4_1",
                "_var_mp": var,
                "variance_max_min": fmt(var) if mp.isfinite(var) else "inf",
                "per_atom": per_atom,
            })

    results.sort(key=lambda r: r["_var_mp"] if mp.isfinite(r["_var_mp"]) else mp.mpf("1e9"))

    print(f"\n  {'K_1*':<8} {'K_2*':<8} {'variance':>10}  vs baseline ({mp.nstr(baseline_var, 4)}×)")
    for r in results[:10]:
        v = r["_var_mp"]
        v_str = mp.nstr(v, 5) if mp.isfinite(v) else "INF"
        delta = ((baseline_var - v) / baseline_var * 100) if mp.isfinite(v) else None
        delta_str = f"({mp.nstr(delta, 3)}%)" if delta is not None else ""
        print(f"  {r['K_1_star']:<8} {r['K_2_star']:<8} {v_str:>10}  {delta_str}")

    best = results[0]
    best_var_mp = best["_var_mp"]
    for r in results:
        r.pop("_var_mp", None)

    builder.add_data("k1_k2_grid_results_top_15",
                     [{k: v for k, v in r.items() if k != "per_atom"}
                      for r in results[:15]])
    # Keep full data for the top 5 only (size budget).
    builder.add_data("top_5_full", results[:5])

    print(f"\n  BEST: K_1* = {best['K_1_star']}, K_2* = {best['K_2_star']}, "
          f"K_3* = 4_1; variance = {mp.nstr(best_var_mp, 5)}×")
    improvement_pct_mp = (
        ((baseline_var - best_var_mp) / baseline_var * 100)
        if mp.isfinite(best_var_mp) else None
    )
    builder.add_data("best", {
        "K_1_star": best["K_1_star"], "K_2_star": best["K_2_star"],
        "K_3_star": "4_1",
        "variance_max_min": best["variance_max_min"],
        "improvement_over_baseline_pct":
            fmt(improvement_pct_mp) if improvement_pct_mp is not None else None,
    })

    builder.add_assertion(
        "best_variance_below_two_x",
        computed=fmt(best_var_mp),
        expected="0.0",
        tolerance="2.0",
        unit="variance",
        source=(
            f"FR pullback grid scan finds best (K_1*, K_2*) pair at "
            f"variance {mp.nstr(best_var_mp, 5)}×, well below the "
            f"structural 2× ceiling. K_3* = 4_1 baseline is "
            f"{mp.nstr(baseline_var, 5)}× (matches PR #826)."
        ),
    )
    # Cross-validation: this script's K_3* = 4_1 baseline should match
    # PR #826's reported 1.551× to within numerical noise.
    builder.add_assertion(
        "baseline_matches_PR_826",
        computed=fmt(baseline_var),
        expected="1.551",
        tolerance="0.005",  # 0.3% absolute
        unit="variance",
        source=(
            f"K_3* = 4_1 baseline (FR at k=3 only) computed here: "
            f"{mp.nstr(baseline_var, 5)}×; PR #826 reported 1.551×. "
            f"Cross-validates the FR-pullback formula implementation."
        ),
    )
    # Marginal-improvement assertion: phase 5f best should be at least
    # the k=3-only baseline (no regression).
    imp = improvement_pct_mp if improvement_pct_mp is not None else mp.mpf(0)
    reg_mp = max(mp.mpf(0), -imp)
    builder.add_assertion(
        "no_regression_vs_baseline",
        computed=fmt(reg_mp),  # if negative pct, computed = |improvement_pct|
        expected="0.0",
        tolerance="0.1",  # at most 0.1% absolute regression tolerated
        unit="percent_regression",
        source=(
            f"Best (K_1*, K_2*) variance {mp.nstr(best_var_mp, 5)}× vs "
            f"K_3*-only baseline {mp.nstr(baseline_var, 5)}×: "
            f"improvement = {mp.nstr(imp, 3)}% "
            f"(positive = better; negative = regression — would fail this assertion)."
        ),
    )

    builder.save()
    return 0


if __name__ == "__main__":
    sys.exit(main())
