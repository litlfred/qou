# Non-Circular First-Principles Audit of Reopened `N63` and `N66` (2026-12-26)

- **Lean 4 Module:** [`QOU.StandardModel.N63N66NonCircularDerivation`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/N63N66NonCircularDerivation.lean) (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Probe:** [`computations/standard_model/n63_n66_noncircular_derivation_probe.py`](../../computations/standard_model/n63_n66_noncircular_derivation_probe.py)
- **Witness Artifact:** [`computations/standard_model/n63-n66-noncircular-derivation.witness.json`](../../computations/standard_model/n63-n66-noncircular-derivation.witness.json)
- **Register / Baseline:** Untouched (`scripts/named-choices-baseline.json` and `intro-named-choices.md` left unmodified; zero fake retirements, `fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`).

## 1. Executive Summary & Honest Closure Status

Following the 2026-12-25 fit-audit reopenings (`docs/audits/2026-12-25-ntable-ftable-retirement-fit-audit.md`, PR `#19344`), this work isolates with pure Stage-`T2` constructive `[CommRing R]` / `[IsStrictOrderedRing R]` proofs (zero `sorry`, zero custom axioms, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `by_contra`, zero global premise instances) exactly what QOU derives non-circularly for **`N63`** and **`N66`**, and proves explicit constructive obstructions showing why neither row can be unconditionally retired without its isolated minimal premise.

| Row | Reopening Objection (PR `#19344`) | What Is Proved Non-Circularly | Irreducible Obstructions / Remaining Premise | Honest Status |
|---|---|---|---|---|
| **`N63`** | Wilsonian `a^{D-4}` weight assumes couplings are dimensionless in lattice units (restating the cut). | `n63_microscopic_laurent_regularity_and_single_scale_law`: every microscopic coefficient in QOU's canonical categorical action `S_q`, `tr(D_∇²)`, `tr(D_∇⁴)`, and `|Q|` lies in pole-free `ℤ[q, q⁻¹]` (invariant under external length rescaling `a ↦ λ a`, uniformly bounded on `1 < q ≤ 2`); single-scale homogeneity uniquely forces `k = d_O - D` (`a^{d_O - 4}` at `D = 4`); `O(a⁰)` kinetic terms uniquely fix canonical doubled field dimensions `(3, 2, 4, 2)` at `D = 4`; Laurent-regular `d = 6` suppression decays by `19552.9x` from `q = 1.15` to `q = 1.001`. | `n63_three_obstructions_pole_finite_q_and_kinetic_shift`: (1) two-scale `(q - 1)^{-2}` pole lets a `d = 6` operator survive at `O(1)` (`amp → 1`) as `q → 1⁺`; (2) at fixed `q₀ > 1`, `a/ξ = ln(q₀) ≈ 0.10434` is invertible and leaves a strictly positive `d = 6` tail `≈ 1.089%` at `E = 1/ξ`; (3) non-canonical `a^β` kinetic normalization shifts `w_φ = D - 2 + β` and breaks `φ⁴` marginality by `4β`. Isolated in zero-instance `N63SingleScaleInfraredTruncationPremise`. | **Narrowed / Conditional** (remains honestly active; requires `N63SingleScaleInfraredTruncationPremise`) |
| **`N66`** | Domain-wall boundary-hopping clause ("hopping runs along an extra direction with a boundary") was claimed absorbed into `N64`, which does not state it. | `n66_n32_n18_n64_algebraic_decomposition` & `n66_bring_5d_normal_orthogonal_split_and_verma_half_chain_l2`: over pure `[CommRing R]`, `N32` root-flip antisymmetry `S(q⁻¹, z) = -S(q, z⁻¹)`, `N18` slot-level match `q⁻¹ φ_m = φ_0 K_m` and zero-mode recurrence, and `N64` deck-invariant bulk dispersion `S(q,z)S(q,z⁻¹) = |Q|(|Q|+4) - (z - z⁻¹)²` decompose completely into `N32 + N18 + N64`; `N34 + N64` supplies the canonical `S_5`-invariant 5th ambient normal `1_5 ⊥ W_4` (`25 ∑ x_i² = ∑ (5x_i - S)² + 5 S²`); and `N18`'s highest-weight Verma half-chain `m ∈ ℕ` gives convergent `+` `ℓ²(ℕ)` norm `q⁴/(q⁴ - 1) = q²/([2]_q h)` vs unbounded opposite-chirality divergence. | `n66_four_boundary_hopping_obstructions`: (1) on any boundaryless translation-invariant 5th axis `ℤ` (including Bring's `ℤ·1_5 ⊂ ℤ⁵`), symmetric pairs satisfy `φ_k² + φ_{-k}² = φ_0²(2 + (q^{2k} - q^{-2k})²) > 2φ_0²` (zero normalizable zero modes, complementing `T2N66ThermalCircleWall`'s `S¹` no-go); (2) on any finite slab `[0, L_s]`, mirror modes have identical `ℓ²` norm (net chirality `0`) and strictly positive overlap `q^{-2 L_s} > 0`; (3) at `r = 0`, all 30 `A_4^*` naive zeros stay localized on the `m = 0` brane; (4) expelling all 29 non-origin `A_4^*` doublers (`W ≥ 4`) holds iff `0 < 1 - q⁻¹ < 4 r` (`r_min(q₀) ≈ 0.02477`, satisfied by canonical `r = 1/2`). Isolated in zero-instance `N66BoundaryHoppingAndWilsonCouplingPremise`. | **Narrowed / Independent Structural Postulate** (remains honestly active; boundary-hopping + 4D Wilson coupling cannot collapse into `N32 + N18 + N64 + N34`) |

## 2. Lean 4 Declaration Inventory (`QOU.StandardModel.N63N66NonCircularDerivation`)

All 14 lemmas/theorems (3 helper lemmas + 11 theorems, plus 2 zero-instance premise structures and 9 algebraic definitions) verify cleanly via `bash scripts/lean-direct-cone.sh QOU.StandardModel.N63N66NonCircularDerivation` and pass `scripts/lean-best-practices-lint.py` with `critical=0, major=0, minor=0`:

1. `inv_unit_bounds_constructive` (helper lemma)
2. `pow_bounds_unit_interval` (helper lemma)
3. `bernoulli_lower_ge` (helper lemma)
4. `n63_microscopic_laurent_regularity_and_single_scale_law` (Theorem 1 — N63 positive)
5. `n63_three_obstructions_pole_finite_q_and_kinetic_shift` (Theorem 2 — N63 three obstructions)
6. `n63_premise_discharges_wilsonian_cut` (N63 conditional discharge under `N63SingleScaleInfraredTruncationPremise`)
7. `geomSqPartial_closed_form` (pure `[CommRing R]` cleared geometric partial sum)
8. `geomSqPartial_growing_closed_form` (growing mode cleared sum)
9. `geomSqPartial_decaying_closed_form` (decaying Verma mode cleared sum)
10. `n66_n32_n18_n64_algebraic_decomposition` (pure `[CommRing R]` complete `N32 + N18 + N64` decomposition of non-boundary data)
11. `n66_bring_5d_normal_orthogonal_split_and_verma_half_chain_l2` (Theorem 3 — Bring 5D normal `1_5 ⊥ W_4` + Verma half-chain `ℓ²(ℕ)` asymmetry)
12. `mirrorSlabSqPartial_eq_geomSqPartial` (exact finite-slab mirror norm symmetry)
13. `n66_four_boundary_hopping_obstructions` (Theorem 4 — N66 four constructive obstructions)
14. `n66_premise_discharges_single_chiral_zero_mode` (N66 conditional discharge under `N66BoundaryHoppingAndWilsonCouplingPremise`)

## 3. Dual-Engine Numerical & Symbolic Certification

`computations/standard_model/n63_n66_noncircular_derivation_probe.py` certifies all identities across five patches (`q = 1.001, 1.01, 1.05, q₀, 1.15`) using:
- **Exact SymPy ring verification:** `0/7` defects across all polynomial/rational identities.
- **Dual high-precision engines:** `125`-dps `python-flint` (`flint.arb`) ball arithmetic vs `115`-dps `mpmath` (`with mp.workdps(115):`), outputting `85`-dps string literals (`0` raw float64, `0` `mp.quad`, `0` iterative root-finders, `0` measurement-based gates).
- **Agreement & rigorous radii:** max `mpmath` vs `flint.arb` relative difference `< 1e-113`; max `flint.arb` ball radius `< 1e-107`.
