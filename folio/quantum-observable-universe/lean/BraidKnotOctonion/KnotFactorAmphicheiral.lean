import BraidKnotOctonion.KnotFactorSpectralDerivation
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Unbundled.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic


/-!
# QOU.BraidKnot.knot_factor_amphicheiral

For a Markov-amphicheiral knot the mirror braid is conjugate to the braid,
`β* = w β w⁻¹`, so every character agrees on the two and the knot factor is
the Plancherel-weighted sum of squared character ratios
`a_K = Σ_λ w_λ χ_λ(β)² / χ_λ(𝟙)²` (`knot_factor_amphicheiral`); over an
ordered commutative ring with `w_λ ≥ 0` every summand is non-negative
(`knot_factor_amphicheiral_nonneg`).

`knot_factor_amphicheiral_sign_flip` records a different hypothesis (the
mirror flips sign on the alternating block), under which
`a = 1 - w_alt (1 + h²)`.

LaTeX label: `cor:knot-factor-amphicheiral`

## Base ring (AGENTS.md §7c)

Pre-archimedean, inherited: `HeckeExpansion` and `knotFactor` are generic
over a commutative Hecke base ring `R` (see `KnotFactorSpectralDerivation`),
so the amphicheiral corollary is too.  No `Real.*` and no archimedean input
appears here; only `knot_factor_amphicheiral_nonneg` uses an ordering.

## References

- [leitner2026] Ch. Braids and Knots, §Knot factor / amphicheiral
-/

namespace QOU.BraidKnot

variable {R : Type*} [CommRing R]

/-- **Amphicheirality hypothesis.**

    `β · β*` reproduces `β · β` on every block except the alternating
    block `(1^n)`, where the mirror flips sign. -/
structure Amphicheiral {n : ℕ} (β β_mirror : HeckeExpansion R n)
    (altPartition : List ℕ) : Prop where
  alt_in : altPartition ∈ β.partitions
  off_block : ∀ μ ∈ β.partitions, μ ≠ altPartition →
    β.c μ * β_mirror.c μ = β.c μ * β.c μ
  alt_block : β.c altPartition * β_mirror.c altPartition
    = -(β.c altPartition * β.c altPartition)

/-- The alternating-block character ratio. -/
noncomputable def altRatio {n : ℕ} (β : HeckeExpansion R n)
    (altPartition : List ℕ) : R :=
  β.c altPartition * Ring.inverse (β.trivial altPartition)

/-- **Corollary (amphicheiral knot factor).**

    Under the amphicheiral hypothesis, every non-alternating block
    contributes its own square `w_μ · (χ_μ(β)/χ_μ(𝟙))²` — the mirror
    is invisible there — while the alternating block contributes
    `-w_alt · h²`, `h = altRatio β alt`.  With the Plancherel
    normalisation `off_block_norm` on the non-alternating blocks,

      `a_K(β, β*) = 1 - w_alt · (1 + h²)` .

    **This is not the manuscript's displayed `a = 1 - h²`, and the
    difference is not a rearrangement.**  The displayed form needs the
    non-alternating blocks to sum to `1`; `off_block_norm` as stated
    (and as the `.ts` block's `computation` probe checks it) sums them
    to `1 - w_alt`, which leaves the extra `-w_alt` above.  They
    coincide only at `w_alt = 0`, where both sides are `1` and the
    corollary says nothing about `h`.  Recorded rather than reconciled:
    which of the two normalisations the chapter intends is an authoring
    question, not one this file can settle.  See `cor:knot-factor-amphicheiral`.

    The statement replaces `∃ a, a = …`, which held for every `β`,
    `β_mirror` and `altPartition` and so used neither hypothesis. -/
-- Ref: [leitner2026] Ch. Braids and Knots, §Knot factor / amphicheiral
theorem knot_factor_amphicheiral_sign_flip
    {n : ℕ} (β β_mirror : HeckeExpansion R n)
    (altPartition : List ℕ)
    (amphi : Amphicheiral β β_mirror altPartition)
    (off_block_norm :
      ∑ mu ∈ β.partitions.erase altPartition,
        β.weight mu * (β.c mu * Ring.inverse (β.trivial mu)) ^ 2
      = 1 - β.weight altPartition) :
    knotFactor n β β_mirror
      = 1 - β.weight altPartition * (1 + (altRatio β altPartition) ^ 2) := by
  rw [knot_factor_spectral_form, ← Finset.add_sum_erase _ _ amphi.alt_in]
  have halt :
      β.weight altPartition * (β.c altPartition * β_mirror.c altPartition)
          * Ring.inverse (β.trivial altPartition) ^ 2
        = -(β.weight altPartition * (altRatio β altPartition) ^ 2) := by
    rw [amphi.alt_block, altRatio]
    ring
  have hoff : ∀ mu ∈ β.partitions.erase altPartition,
      β.weight mu * (β.c mu * β_mirror.c mu) * Ring.inverse (β.trivial mu) ^ 2
        = β.weight mu * (β.c mu * Ring.inverse (β.trivial mu)) ^ 2 := by
    intro mu hmu
    rw [amphi.off_block mu (Finset.mem_of_mem_erase hmu) (Finset.ne_of_mem_erase hmu)]
    ring
  rw [halt, Finset.sum_congr rfl hoff, off_block_norm]
  ring

/-- **Corollary (`cor:knot-factor-amphicheiral`).**

    Let `A` be the Hecke algebra (any ring), `χ λ : A → R` the irreducible
    characters, each a trace (`χ λ (x y) = χ λ (y x)`), and let the expansions
    of `β` and `β*` record these characters (`hc`, `hc_mirror`).  If the mirror
    is conjugate to the braid, `β* = w β w⁻¹` for a unit `w`, then the knot
    factor is the weighted sum of squared character ratios. -/
-- Ref: [leitner2026] Ch. Braids and Knots, §Knot factor / amphicheiral
theorem knot_factor_amphicheiral
    {A : Type*} [Ring A] {n : ℕ} (β β_mirror : HeckeExpansion R n)
    (χ : List ℕ → A → R) (hχ : ∀ lam x y, χ lam (x * y) = χ lam (y * x))
    (b b_mirror : A)
    (hc : ∀ lam ∈ β.partitions, β.c lam = χ lam b)
    (hc_mirror : ∀ lam ∈ β.partitions, β_mirror.c lam = χ lam b_mirror)
    (hconj : ∃ w : Aˣ, b_mirror = (w : A) * b * ((w⁻¹ : Aˣ) : A)) :
    knotFactor n β β_mirror
      = ∑ lam ∈ β.partitions, β.weight lam * (β.c lam * Ring.inverse (β.trivial lam)) ^ 2 := by
  obtain ⟨w, hw⟩ := hconj
  have hchar : ∀ lam ∈ β.partitions, β_mirror.c lam = β.c lam := by
    intro lam hlam
    rw [hc_mirror lam hlam, hc lam hlam, hw, mul_assoc, hχ, mul_assoc, Units.inv_mul,
      mul_one]
  rw [← knotFactor_self]
  refine Finset.sum_congr rfl fun lam hlam => ?_
  rw [hchar lam hlam]

/-- **Non-negativity.**  Over an ordered commutative ring, with every Plancherel weight
    `w_λ ≥ 0`, each summand of the amphicheiral knot factor is non-negative,
    so `a_K ≥ 0`. -/
theorem knot_factor_amphicheiral_nonneg
    [LinearOrder R] [IsStrictOrderedRing R]
    {A : Type*} [Ring A] {n : ℕ} (β β_mirror : HeckeExpansion R n)
    (χ : List ℕ → A → R) (hχ : ∀ lam x y, χ lam (x * y) = χ lam (y * x))
    (b b_mirror : A)
    (hc : ∀ lam ∈ β.partitions, β.c lam = χ lam b)
    (hc_mirror : ∀ lam ∈ β.partitions, β_mirror.c lam = χ lam b_mirror)
    (hconj : ∃ w : Aˣ, b_mirror = (w : A) * b * ((w⁻¹ : Aˣ) : A))
    (hw : ∀ lam ∈ β.partitions, 0 ≤ β.weight lam) :
    0 ≤ knotFactor n β β_mirror := by
  rw [knot_factor_amphicheiral β β_mirror χ hχ b b_mirror hc hc_mirror hconj]
  exact Finset.sum_nonneg fun lam hlam => mul_nonneg (hw lam hlam) (sq_nonneg _)

end QOU.BraidKnot
