#!/usr/bin/env python3
# polynomial_q_not_applicable: framework script (no production
# extraction yet); deferred-compute scaffold.
"""Framework for the H_{12} ⁴He A-operator extract.

Closes the OPEN FRONTIER documented in
`mass-tower-operator-valued-chain.witness.json` — extending the
operator-valued mass-tower identity (per
`prop:mass-tower-operator-valued`) from A = 3 (PROVED) to A = 4
(⁴He, H_{12}).

The iterated 3-interface formula for ⁴He = β_p · I_pp · β_p ·
I_pn · β_n · I_nn · β_n is:

  χ^λ(β_⁴He) = Σ_{ξ,η,μ,ν,π,ν',ν'',λ' ⊢ 12, 9, 6, ...}
                c^λ_{ξν''} · c^ξ_{ην'} · c^η_{μν}
                · Tr[A^λ_{ξν''}(I_nn)
                      · (A^ξ_{ην'}(I_pn)
                          · (A^η_{μν}(I_pp)
                              · (ρ_μ(β_p) ⊗ ρ_ν(β_p)))
                          ⊗ ρ_{ν'}(β_n))
                      ⊗ ρ_{ν''}(β_n)]

This requires THREE iterated A-operator extracts:
  1. A^η_{μν}(I_pp) at H_6 — already exists
     (`sublemma-2-1-A-operator-extract-h6-pp.witness.json` —
     verify existence)
  2. A^ξ_{ην'}(I_pn) at H_9 — already exists
     (`sublemma-2-1-A-operator-extract-h9-pn.witness.json`)
  3. A^λ_{ξν''}(I_nn) at H_12 — **MISSING** (this script's
     scope, deferred to a follow-on PR due to compute cost)

The H_{12} extraction requires:
- Building Hoefsmit seminormal matrices at H_{12} for all 77
  partitions λ ⊢ 12 (max dim 462 at [4,4,4]).
- Computing ρ_λ(I_nn) — the interface generator at gen 8 acting
  via the seminormal rep.
- Projecting onto LR sub-blocks (ξ, ν'') with ξ ⊢ 9 and ν'' ⊢ 3,
  c^λ_{ξν''} counts multiplicities.
- For multi-block partitions (c^λ > 1), need an over-determined
  bilinear system across test words β_inner ∈ H_9 to extract
  A^λ_{ξν''}(I_nn) uniquely.

Estimated compute: 30-60 min via numpy-Hoefsmit (per
docs/audits/2026-05-19-cocasimir-compute-bottleneck.md). The
bilinear extraction needs at least ~3500 test words per λ to be
over-determined.

This framework script:
  1. Confirms the prerequisite witnesses exist (#1, #2 above).
  2. Documents the test-word generation strategy for H_{12}.
  3. Records the deferred compute as a "next-step starter" for
     the iterated 3-interface extension.
  4. Emits an audit-only framework witness.

Refs:
  - prop:mass-tower-operator-valued (the open frontier)
  - sublemma_2_1_h9_tritium_verify.py (A = 3 pattern)
  - sublemma_2_1_A_operator_extract_h9.py (H_9 extraction)
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

from witness_base import WitnessBuilder  # noqa: E402
from lean_uniqueness_refs import lean_uniqueness_ref  # noqa: E402


PREREQUISITE_WITNESSES = [
    {
        "file": "sublemma-2-1-A-operator-extract.witness.json",
        "scope": "A^η_{μν}(I) at H_6 — deuteron foundation",
        "required_for": "step 1: H_6 → H_9 reduction (single A-operator extract)",
        "passed_field": "all_lambda_consistent",
    },
    {
        "file": "sublemma-2-1-A-operator-extract-h9-nn.witness.json",
        "scope": "A^ξ_{ην'}(I_nn) at H_9 — nn-only branching",
        "required_for": "step 2: H_9 → H_12 reduction (nn interface for ⁴He = pp·pn·nn)",
        "passed_field": "allPassed",
    },
    {
        "file": "sublemma-2-1-h9-tritium-verify.witness.json",
        "scope": "Direct χ^λ at H_9 for tritium (A = 3 PROVED)",
        "required_for": "A = 3 baseline; pattern to replicate at A = 4",
        "passed_field": "allPassed",
    },
    {
        "file": "sublemma-2-1-h9-tritium-branching-verify.witness.json",
        "scope": "³He branching at H_9 (A = 3 multi-isotope PROVED)",
        "required_for": "A = 3 cross-check; H_9 LR sub-blocks structure",
        "passed_field": "allPassed",
    },
]


def check_prereqs() -> tuple[list[dict], bool]:
    """Verify the prerequisite extraction witnesses are on disk."""
    status = []
    all_present = True
    for entry in PREREQUISITE_WITNESSES:
        path = HERE / entry["file"]
        present = path.exists()
        passed = None
        field = entry.get("passed_field", "allPassed")
        if present:
            try:
                with path.open(encoding="utf-8") as f:
                    d = json.load(f)
                passed = d.get(field, None)
            except Exception as e:
                passed = f"PARSE_ERROR: {e}"
        if not present or passed is not True:
            all_present = False
        status.append({**entry, "present": present, "passed": passed})
    return status, all_present


def deferred_compute_plan() -> dict:
    """Document the deferred H_{12} extraction plan."""
    return {
        "target_witness": "sublemma-2-1-A-operator-extract-h12-nn.witness.json (missing)",
        "scope": "Extract A^λ_{ξν''}(I_nn) for all λ ⊢ 12 and (ξ ⊢ 9, ν'' ⊢ 3) tuples.",
        "compute_steps": [
            (
                "Build Hoefsmit seminormal sigmas at H_{12} for all "
                "77 partitions of 12 via numpy-Hoefsmit "
                "(hoefsmit_matrices_numpy in rho_k_h3a_refinement.py "
                "or equivalent). Max dim 462 at λ = [4,4,4]."
            ),
            (
                "For each λ, compute ρ_λ(I_nn) — the action of the "
                "averaged half-sum (σ_8 - h/2 · 𝟙) on the H_{12} "
                "seminormal rep."
            ),
            (
                "Generate ≥ 3500 test words β_inner ∈ H_9 × β_outer "
                "∈ H_3 (per nucleon: proton or neutron canonical "
                "intra-braid; H_9 outer = β_p · I_pp · β_p or "
                "β_p · I_pn · β_n etc.)."
            ),
            (
                "For each (λ, ξ, ν'') tuple, evaluate Path A "
                "(direct χ^λ via H_{12} Hoefsmit) and Path B "
                "(iterated formula using H_6 / H_9 extracts) on "
                "each test word."
            ),
            (
                "Solve the over-determined bilinear system "
                "A^λ_{ξν''}(I_nn) · X = Y for the A-operator "
                "matrix elements. Verify rank-full extraction "
                "(non-degenerate; existing H_9 extracts showed "
                "rank-deficiency for some λ which limits this)."
            ),
            (
                "Emit witness with extracted A^λ_{ξν''}(I_nn) "
                "matrices + Path-A-vs-Path-B max relative residual."
            ),
        ],
        "estimated_compute": (
            "30-60 min via numpy-Hoefsmit (per "
            "docs/audits/2026-05-19-cocasimir-compute-bottleneck.md). "
            "Per-partition cost scales as dim_λ² × #crossings; "
            "λ = [4,4,4] at dim 462 dominates."
        ),
        "open_questions": [
            (
                "Rank-deficiency at H_9 extraction (per "
                "docs/audits/2026-05-18-recursive-rho-xi-blocked-"
                "by-underdetermined-extracts.md) was 42% error on "
                "tritium direct-eval; the same pattern likely "
                "amplifies at H_{12}. Closure path: regenerate H_{12} "
                "extracts with ≥3500 test words spanning the full "
                "Wedderburn-block lattice (not just the 'natural' "
                "canonical-form basis)."
            ),
            (
                "Alternative closure (not requiring full A-operator "
                "extraction): use markov_peel.tr_M_atomic(2, 2) "
                "directly to get |tr_M(β_⁴He, q_0)| (already in "
                "canonical-mass-table-extended.witness.json at "
                "0.0553483459). The operator-valued formula's "
                "VALUE-ADD over direct markov_peel is structural "
                "transparency (per-(μ_1,...,μ_A)-block "
                "decomposition), not numerical precision."
            ),
        ],
    }


def main() -> int:
    w = WitnessBuilder(
        "sublemma-2-1-h12-helium-4-framework",
        engine="python",
    )
    w.set_description(
        "Framework / next-step scaffold for the H_{12} ⁴He "
        "A-operator extract — extending prop:mass-tower-operator-"
        "valued from A = 3 (PROVED, this branch) to A = 4 (OPEN). "
        "Documents the iterated 3-interface formula, verifies "
        "prerequisite H_6 + H_9 witnesses, and records the "
        "deferred H_{12} extraction plan."
    )

    prereq_status, all_prereqs_present = check_prereqs()
    w.add_data("prerequisite_witnesses", prereq_status)
    w.add_data("all_prerequisites_present", all_prereqs_present)

    if not all_prereqs_present:
        print("  ⚠ Some prerequisite extracts not on disk:")
        for s in prereq_status:
            if not s.get("present") or s.get("passed") is not True:
                print(f"    - {s['file']}: present={s.get('present')}, "
                      f"passed={s.get('passed')}")
    else:
        print("  ✓ All H_6 / H_9 prerequisite extracts present and verified")
        for s in prereq_status:
            print(f"    - {s['file']}: {s['scope']}")

    plan = deferred_compute_plan()
    w.add_data("deferred_compute_plan", plan)

    # Was `computed=1.0, expected=1.0` named "framework documented +
    # prerequisite witnesses checked" (bean `qou-26f2`). check_prereqs()
    # already returned exactly the verdict this claims and it was thrown
    # away: with a prerequisite missing or red the module printed a ⚠ and
    # then emitted a witness reading PASS. Both facts the name asserts —
    # prerequisites checked, plan documented — are counted now.

    # (1) Every prerequisite extract present AND green on its own gate field.
    n_ok = sum(1 for s in prereq_status
               if s.get("present") and s.get("passed") is True)
    w.add_assertion(
        "prerequisite_extracts_present_and_passing",
        computed=n_ok,
        expected=len(PREREQUISITE_WITNESSES),
        tolerance=0,
        source="; ".join(
            f"{s['file']}: present={s.get('present')}, "
            f"{s.get('passed_field', 'allPassed')}={s.get('passed')}"
            for s in prereq_status
        ) + ". A = 4 cannot be attempted on a red A = 3 baseline, which is "
            "why this is the framework's real gate",
    )

    # (2) The deferred plan's two load-bearing sizing constants, recomputed.
    # It budgets 30-60 min on "all 77 partitions of 12 … Max dim 462 at
    # λ = [4,4,4]"; both are combinatorial facts, so a wrong one is a wrong
    # compute estimate for a queued follow-on PR.
    import sympy as _sp  # noqa: E402 — only for the independent p(12)

    def _f_lambda(lam: tuple[int, ...]) -> int:
        """SYT count via the hook-length formula."""
        conj = [sum(1 for r in lam if r > j) for j in range(lam[0])]
        den = 1
        for i, row in enumerate(lam):
            for j in range(row):
                den *= (row - j - 1) + (conj[j] - i - 1) + 1
        return int(_sp.factorial(sum(lam)) // den)

    _parts_12 = []
    for _d in _sp.utilities.iterables.partitions(12):
        _lam = []
        for _part, _mult in sorted(_d.items(), reverse=True):
            _lam.extend([_part] * _mult)
        _parts_12.append(tuple(_lam))
    _dims = {lam: _f_lambda(lam) for lam in _parts_12}
    _max_lam = max(_dims, key=lambda k: _dims[k])

    w.add_data("h12_block_sizing", {
        "n_partitions_of_12": len(_parts_12),
        "max_block_dimension": _dims[_max_lam],
        "argmax_partition": list(_max_lam),
    })
    w.add_assertion(
        "h12_partition_count_matches_plan",
        computed=len(_parts_12),
        expected=77,
        tolerance=0,
        source=f"p(12) = {len(_parts_12)} enumerated, sympy.npartitions(12) = "
               f"{int(_sp.npartitions(12))}; the plan's 'all 77 partitions of "
               "12' sets the per-λ loop count behind its 30-60 min estimate",
    )
    w.add_assertion(
        "h12_dimension_of_444_block_matches_plan",
        computed=_f_lambda((4, 4, 4)),
        expected=462,
        tolerance=0,
        source=f"f^[4,4,4] = {_f_lambda((4, 4, 4))} by the hook-length "
               "formula; the plan names this block's dimension as 462 and it "
               "is correct (its conjugate [3,3,3,3] has the same dimension)",
    )
    w.add_assertion(
        "h12_largest_block_dimension",
        computed=_dims[_max_lam],
        expected=7700,
        tolerance=0,
        source=f"max_λ f^λ over all {len(_parts_12)} partitions of 12 = "
               f"{_dims[_max_lam]}, attained at λ = {list(_max_lam)} — NOT at "
               "[4,4,4]. See the caveat: the plan's cost estimate is pinned "
               "to the wrong block",
    )
    w.add_caveat(
        "The deferred plan states 'Max dim 462 at λ = [4,4,4]' and "
        "'λ = [4,4,4] at dim 462 dominates' the dim_λ² × #crossings cost. "
        "f^[4,4,4] = 462 is correct, but [4,4,4] is not the largest block of "
        f"H_12: the maximum over all {len(_parts_12)} partitions is "
        f"{_dims[_max_lam]} at λ = {list(_max_lam)}, and even restricted to "
        "at most three rows the maximum is 2673 at [6,4,2]. Since the cost "
        "goes as dim_λ², the dominating block is understated by a factor of "
        f"({_dims[_max_lam]}/462)² ≈ 278, so the '30-60 min via "
        "numpy-Hoefsmit' budget for the queued follow-on PR is optimistic by "
        "roughly that factor unless the extraction is restricted to a "
        "subset of λ the plan does not name. Reported, not silently "
        "corrected."
    )
    w.set_audit_only(
        "docs/coordination/2026-05-20-lambda-p-followons-ledger.md"
    )
    w.add_data("lean_uniqueness_ref", lean_uniqueness_ref("helium-4"))
    out = w.save({
        "q0Anchor": "independent",
        "q0AnchorReason": "Exact symbolic H_12 Hecke-algebra branching and dimension framework; no numeric q0 calibration pin enters the computation.",
    })
    print(f"\n→ wrote {out}")
    print(f"  Framework documented; H_{{12}} extract deferred.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
