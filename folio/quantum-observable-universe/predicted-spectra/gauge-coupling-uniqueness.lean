import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Archimedean.gauge_coupling_uniqueness

Up to the global normalisation `lam ∈ R`, there is exactly one
non-trivial scalar coupling `A ⊗ A → 𝟙` on the two-strand sector
of `C`.

LaTeX label: `cor:gauge-coupling-uniqueness`

## Repair note (2026-08-22, bean `qou-lsib`)

This file did not compile, and the triage sweep counted it as a
one-error file. It took **three** sequential repairs to reach the real
defect, because Lean halts at the first parse error and never reports
what is behind it:

1. an unterminated docstring at line 20 swallowed the declaration
   (`unterminated comment`);
2. behind it, `∃ λ : S.R` — `λ` is reserved in Lean 4 and cannot be a
   binder name (the corpus spells this `lam`, `l` or `c`);
3. behind *that*, `GaugeCouplingUniquenessData` was **undefined**. It
   appears nowhere in the corpus — not in this file, not in the imported
   `EmSpectralCompleteness`, not anywhere under `content/`. With
   `autoImplicit` on it was silently auto-bound as a metavariable.

**And the shape it was reaching for was a self-assuming projection.** The
declaration read `d.exists_lambda` — the "corollary" was to be the
projection of a field of its own hypothesis structure, which under
§3b-cond item 5 derives nothing. Restoring the missing structure with an
`exists_lambda` field would have made the file compile while proving
nothing, so it is not what is done below.

## What is proved (rewritten 2026-12-11, review rr-left)

The previous version proved only that `Hom_R(R, R)` is one-dimensional and
never used the two-strand splitting; the step "a scalar coupling vanishes on
`V₊`" was a hidden hypothesis of the narrative proof. It is now an explicit
hypothesis.

Setting. `E = End(A ⊗ A)` is an `R`-algebra, and `e₊, e₋ ∈ E` span `E` over
`R` (every `x` is `α e₊ + β e₋`). This span is item 1 of
`thm:em-spectral-completeness`, proved as `TwoStrand.coords` in that block's
Lean (`QOU.Archimedean.EmSpectral`); it enters here as the hypothesis
`span`. A scalar coupling is an `R`-linear map `φ : E → R`. The coupling
**vanishes on `V₊`**: `φ e₊ = 0` (this is what `Hom_C(V₊, 𝟙) = 0` gives).
The reference coupling `ψ` also vanishes on `V₊`, and `ψ e₋ = tr_τ(e₋)` is a
unit.

`gauge_coupling_uniqueness`: there is exactly one `lam : R` with
`φ x = lam * ψ x` for all `x`. Braid invariance is not used. No fraction and
no real number is used.
-/

set_option autoImplicit false

namespace QOU.Archimedean

variable {R E : Type*} [CommRing R] [Ring E] [Algebra R E]

/-- **Corollary (gauge coupling uniqueness)**, under the stated hypotheses:
`e₊, e₋` span `E` over `R`; the coupling `φ` and the reference coupling `ψ`
are `R`-linear and vanish on `V₊` (`φ e₊ = ψ e₊ = 0`); `ψ e₋` is a unit.
Then `φ` is a unique `R`-multiple of `ψ`. -/
theorem gauge_coupling_uniqueness (ep em : E)
    (span : ∀ x : E, ∃ α β : R, x = α • ep + β • em)
    (φ ψ : E →ₗ[R] R) (hφ : φ ep = 0) (hψ : ψ ep = 0) (hu : IsUnit (ψ em)) :
    ∃! lam : R, ∀ x : E, φ x = lam * ψ x := by
  obtain ⟨u, hu⟩ := hu
  have hinv : (↑u⁻¹ : R) * ψ em = 1 := by rw [← hu]; exact u.inv_mul
  refine ⟨φ em * (↑u⁻¹ : R), fun x => ?_, fun lam h => ?_⟩
  · obtain ⟨α, β, rfl⟩ := span x
    simp only [map_add, map_smul, smul_eq_mul, hφ, hψ, mul_zero, zero_add]
    linear_combination (-(β * φ em)) * hinv
  · have h1 := h em
    linear_combination (-(↑u⁻¹ : R)) * h1 + (-lam) * hinv

end QOU.Archimedean
