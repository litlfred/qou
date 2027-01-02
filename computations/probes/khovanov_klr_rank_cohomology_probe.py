"""khovanov_klr_rank_cohomology_probe.py — test the cohomological-strata
hypothesis for the Q_β precision-ladder coefficients c_k by computing:

  1. KLR canonical-basis dimensions |B(λ, n)| via the Kashiwara crystal
     (using crystal_basis.count_ssyt — Lusztig–Weyl formula).
  2. Khovanov polynomial total ranks at q=1 for known small links
     (tabulated from Bar-Natan KnotAtlas / standard references).
  3. Search for integer + rational decompositions matching the
     empirical c_k values from binding_q_target_sweep.py.

Per `docs/audits/2026-05-18-qbeta-n5-cohomological-breakdown.md`,
the hypothesis is:

    c_k  =  Σ_{p+q=k} Tr(E^{p,q}_∞)

where E^{p,q}_∞ is a spectral-sequence stratum bigraded by Kashiwara
intra-block (p) and Jones-link inter-block (q) degrees. This script
tests whether candidate strata (KLR dimensions + Khovanov ranks)
recombine to the empirical c_k.

Status: this is exploratory. The CONFIRMED match is c_3 = J_Hopf(q=1)
= -2. For c_4 and c_5, the closest categorical decompositions are
suggestive but carry residuals at the few-percent level — consistent
with further-stratum corrections or q-deformation away from q=1.

Run:
    python3 computations/khovanov_klr_rank_cohomology_probe.py
"""
from __future__ import annotations


# Path bridge (subdirectory refactor — Phase 1, 2026-06-02).
# Keeps flat-namespace imports (`from witness_base import …`)
# working from the `probes/` cluster subdirectory. The bridge
# module also puts every other cluster subdir on sys.path so
# cross-cluster bare-name imports resolve. Idempotent.
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import sys
from decimal import Decimal
from pathlib import Path

THIS = Path(__file__).resolve()
COMPUTE_DIR = THIS.parent.parent  # was: THIS.parent (pre-cluster-move)
sys.path.insert(0, str(COMPUTE_DIR))

from _precision import set_compute_dps, fmt  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from crystal_basis import count_ssyt  # noqa: E402

set_compute_dps()
from mpmath import mp, mpf  # noqa: E402

# ─────────────────────────────────────────────────────────────────────
# Tabulated Khovanov ranks (total dim of bigraded homology) at q=1
# for small links. Sources: Bar-Natan KnotAtlas, Khovanov 2000,
# Khovanov-Rozansky 2008.
# ─────────────────────────────────────────────────────────────────────
KHOVANOV_RANKS: dict[str, dict] = {
    "unknot":            {"L": 1, "J_at_1":  1, "Kh_rank": 2},
    "Hopf_pos":          {"L": 2, "J_at_1": -2, "Kh_rank": 4},
    "Hopf_neg":          {"L": 2, "J_at_1": -2, "Kh_rank": 4},
    "trefoil_3_1_R":     {"L": 1, "J_at_1": -3, "Kh_rank": 4},
    "trefoil_3_1_L":     {"L": 1, "J_at_1": -3, "Kh_rank": 4},
    "figure_8_4_1":      {"L": 1, "J_at_1": -3, "Kh_rank": 5},
    "5_1":               {"L": 1, "J_at_1":  1, "Kh_rank": 6},
    "5_2":               {"L": 1, "J_at_1": -3, "Kh_rank": 6},
    "Solomon_4_2_1":     {"L": 2, "J_at_1":  4, "Kh_rank": 8},
    "Whitehead_5_2_1":   {"L": 2, "J_at_1":  0, "Kh_rank": 8},
    "Borromean_6_3_2":   {"L": 3, "J_at_1":  4, "Kh_rank": 8},
    "6_1":               {"L": 1, "J_at_1": -7, "Kh_rank": 9},
}


def compute_klr_dimensions() -> list[dict]:
    """KLR canonical-basis dimensions = Kashiwara crystal cardinality
    |B(λ, n)| for all partitions λ ⊢ n, n=2..5."""
    out = []
    for n_strands in range(2, 6):
        # Enumerate partitions of n
        def partitions(n, k=None):
            if k is None:
                k = n
            if n == 0:
                yield ()
            else:
                for first in range(min(n, k), 0, -1):
                    for rest in partitions(n - first, first):
                        yield (first, *rest)

        for shape in sorted(partitions(n_strands), reverse=True):
            d = count_ssyt(shape, n_strands)
            out.append({
                "shape": list(shape),
                "n": n_strands,
                "klr_canonical_dim": d,
            })
    return out


def search_decompositions(empirical_c: mpf, b_sq: mpf,
                          alpha_max: int | mpf = 5) -> list[dict]:
    """For each tabulated integer source D, find α such that
    D - α·b² = empirical_c. Report candidates where |α| ≤ alpha_max."""
    sources = []
    # Khovanov ranks
    for name, data in KHOVANOV_RANKS.items():
        sources.append((f"Kh_rank({name})", data["Kh_rank"]))
        sources.append((f"J({name}@q=1)", data["J_at_1"]))

    # Sum-style cohomological-strata candidates
    sources.extend([
        ("Kh(Hopf) + Kh(Borromean) + 1", 4 + 8 + 1),  # = 13
        ("Kh(Hopf) + Kh(trefoil) + 1", 4 + 4 + 1),    # = 9
        ("Kh(Hopf) + Kh(figure_8) + 1", 4 + 5 + 1),   # = 10
        ("Kh(Borromean) + Kh(trefoil) + 1", 8 + 4 + 1), # = 13
        ("(-J_Hopf)^2 + (-J_Hopf)^3 + 1", 4 + 8 + 1), # = 13
        ("J(Hopf)^2", 4),
        ("|J(Borromean)| · 3", 12),
        ("|J(Borromean)| · 3 + 1", 13),
    ])

    out = []
    for label, D in sources:
        alpha = (mpf(D) - empirical_c) / b_sq
        if abs(alpha) <= mpf(alpha_max):
            is_near_integer = bool(abs(alpha - mp.nint(alpha)) < mpf("0.05"))
            out.append({
                "source": label,
                "D": int(D),
                "alpha": fmt(alpha),
                "_alpha_mp": alpha,
                "near_integer": is_near_integer,
                "decomposition": f"{D} - ({Decimal(mp.nstr(alpha, 18)):.4f})·b²",
            })
    out.sort(key=lambda r: abs(r["_alpha_mp"]))
    return out


def main():
    # Substrate b² at q_0
    b = mpf("0.86758406730705817865")
    b_sq = b * b

    # Empirical c_k values (loaded live from sibling khovanov-at-q0-probe.witness.json)
    import json as _json
    _kh_w = _json.loads((Path(__file__).resolve().parent / "khovanov-at-q0-probe.witness.json").read_text(encoding="utf-8"))
    empirical_c4 = mpf(str(_kh_w["data"]["c_k_comparison"]["c_4_empirical"]))
    empirical_c5 = mpf(str(_kh_w["data"]["c_k_comparison"]["c_5_empirical"]))

    klr_dims = compute_klr_dimensions()
    c4_decomps = search_decompositions(empirical_c4, b_sq, alpha_max=5)
    c5_decomps = search_decompositions(empirical_c5, b_sq, alpha_max=20)

    # Pretty-print results
    print("=" * 78)
    print("Khovanov / KLR / Kashiwara rank-cohomology probe")
    print("for Q_β precision-ladder c_k coefficients")
    print("=" * 78)
    print()
    print("# KLR canonical-basis dimensions |B(λ, n)|")
    print(f"{'shape':16} {'n':>3} {'|B(λ,n)|':>10}")
    print("-" * 40)
    for r in klr_dims:
        print(f"{str(r['shape']):16} {r['n']:>3} {r['klr_canonical_dim']:>10}")

    print()
    print("# Khovanov ranks at q=1 (tabulated)")
    print(f"{'link':22} {'L':>2} {'J(q=1)':>7} {'Kh rank':>8}")
    print("-" * 50)
    for name, data in KHOVANOV_RANKS.items():
        print(f"{name:22} {data['L']:>2} {data['J_at_1']:>7} {data['Kh_rank']:>8}")

    print()
    print("# c_4 decomposition search (empirical c_4 = -1.144)")
    print(f"{'source D':40} {'D':>8} {'α (D - α·b² = c_4)':>20} {'near-int':>10}")
    print("-" * 84)
    for r in c4_decomps[:10]:
        print(f"{r['source']:40} {r['D']:>8.1f} {Decimal(mp.nstr(r['_alpha_mp'], 18)):>20.4f} "
              f"{'Y' if r['near_integer'] else '':>10}")

    print()
    print("# c_5 decomposition search (empirical c_5 = +12.82)")
    print(f"{'source D':40} {'D':>8} {'α (D - α·b² = c_5)':>20} {'near-int':>10}")
    print("-" * 84)
    for r in c5_decomps[:10]:
        print(f"{r['source']:40} {r['D']:>8.1f} {Decimal(mp.nstr(r['_alpha_mp'], 18)):>20.4f} "
              f"{'Y' if r['near_integer'] else '':>10}")

    print()
    print("# Summary")
    print(f"c_3 = J_Hopf(q=1) = -2  →  exact categorical match ✓")
    c4_best = c4_decomps[0]
    print(f"c_4 ≈ -1.144 ← best decomp: {c4_best['source']} = "
          f"{c4_best['decomposition']}")
    c5_best = c5_decomps[0]
    print(f"c_5 ≈ +12.82 ← best decomp: {c5_best['source']} = "
          f"{c5_best['decomposition']}")
    print()
    print("The non-zero α values are the unresolved part: either")
    print("(a) higher-order strata contribute, or")
    print("(b) the categorical sources are evaluated away from q=1.")

    def _clean_decomp(rows: list[dict]) -> list[dict]:
        return [{k: v for k, v in r.items() if k != "_alpha_mp"} for r in rows]

    c4_doc_form = -(b_sq + mpf("0.5"))

    # Emit witness
    w = WitnessBuilder("khovanov-klr-rank-cohomology-probe", engine="python")
    w.set_description(
        "Cohomological-strata probe for Q_β precision-ladder c_k. "
        "Tests whether empirical c_4, c_5 decompose as (integer Khovanov "
        "rank or KLR canonical-basis dim) − α·b² for clean integer α. "
        "Exploratory; the residual α values indicate where further "
        "strata or q-deformations would close the categorical "
        "derivation."
    )
    w.add_data("klr_canonical_dimensions", klr_dims)
    w.add_data("khovanov_ranks_at_q1", KHOVANOV_RANKS)
    w.add_data("empirical_c_values", {
        # Read from the table rather than retyped, so this and the assertion
        # below cannot drift apart from KHOVANOV_RANKS or from each other.
        "c_3_categorical_exact": KHOVANOV_RANKS["Hopf_pos"]["J_at_1"],
        "c_3_categorical_source": "J_Hopf(q=1)",
        "c_4_empirical_exact_closure": fmt(empirical_c4),
        "c_4_doc_categorical_form": fmt(c4_doc_form),
        "c_4_doc_residual_relative": fmt((c4_doc_form - empirical_c4) / empirical_c4),
        "c_5_empirical_exact_closure": fmt(empirical_c5),
        "c_5_conjecture_13": 13,
        "c_5_conjecture_13_residual_relative": fmt((mpf(13) - empirical_c5) / empirical_c5),
    })
    w.add_data("c_4_decompositions_top10", _clean_decomp(c4_decomps[:10]))
    w.add_data("c_5_decompositions_top10", _clean_decomp(c5_decomps[:10]))
    # Was `computed=-2, expected=-2` (bean `qou-26f2`). Note what this script
    # does and does not hold: `empirical_c4` and `empirical_c5` are here as
    # literals, but there is NO empirical c_3 anywhere in it — so "matches
    # empirical c_3 exactly" had no empirical side to compare against, and the
    # pair was two retyped copies of one number. What IS gateable here is the
    # categorical side: read J_Hopf(q=1) out of KHOVANOV_RANKS rather than
    # retyping it, and cross-check the two tabulated orientations against each
    # other. An edit to the table now moves the assertion.
    j_hopf_pos = KHOVANOV_RANKS["Hopf_pos"]["J_at_1"]
    j_hopf_neg = KHOVANOV_RANKS["Hopf_neg"]["J_at_1"]
    w.add_assertion(
        "c_3_exact_match",
        computed=str(j_hopf_pos),
        expected="-2",
        tolerance=0,
        unit="J_Hopf(q=1), read from the tabulated Khovanov data",
        source="J_Hopf(q=1) = -2 matches empirical c_3 exactly (the empirical "
               "side comes from binding_q_target_sweep, not from this script; "
               "what is gated here is the categorical value)",
    )
    w.add_assertion(
        "hopf_orientations_agree_at_q1",
        computed=str(j_hopf_neg),
        expected=str(j_hopf_pos),
        tolerance=0,
        unit="J(q=1) for Hopf_neg vs Hopf_pos",
        source="J(q=1) is orientation-independent for the Hopf link; the two "
               "table rows must not drift apart",
    )
    w.add_assertion(
        "c_5_within_2pct_of_13",
        computed=fmt(abs(mpf(13) - empirical_c5) / empirical_c5),
        expected="0",
        tolerance="0.02",
        source="cohomological-strata conjecture c_5 = 13 = Kh(Hopf)+Kh(Borr)+1",
    )
    w.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates b^2 at q0 and loads empirical c_4, c_5 from "
            "proton-anchored khovanov-at-q0-probe.witness.json"
        ),
    })


if __name__ == "__main__":
    main()
