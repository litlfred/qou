import QOU.Transcendental.MathlibExt.UnitaryFormCount.Product
import QOU.Transcendental.MathlibExt.UnitaryFormCount.SplitVector

/-!
# Unitary invariant forms that vanish on the real scalars

`finrank_basicAlt_places` is the version of `finrank_invAlt_places` for the forms that vanish as
soon as one argument is `1`. These are the invariant forms on the quotient by the real scalars, and
they are counted by the series with one factor `1 + X` removed.
The overview is in `QOU.Transcendental.MathlibExt.UnitaryFormCount`.

Archimedean step: T3 finrank_basicAlt_places (through `hasCount_unitary_pi` and
`isSplitVector_one`).
-/

set_option autoImplicit false

namespace LieCohomology

universe u

variable {ι : Type} [Fintype ι] (𝕜 : ι → Type*) [∀ i, RCLike (𝕜 i)] (V : ι → Type u)
variable [∀ i, NormedAddCommGroup (V i)] [∀ i, InnerProductSpace (𝕜 i) (V i)]
variable [∀ i, FiniteDimensional (𝕜 i) (V i)] [∀ i, Module ℝ (V i)]
variable [∀ i, IsScalarTower ℝ (𝕜 i) (V i)]
variable {A : Type u} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
variable (e : A ≃⋆ₐ[ℝ] ∀ i, Module.End (𝕜 i) (V i))

variable {𝕜 V} in
include e in
/-- **The dimension of the space of unitary invariant forms that vanish on the scalars.** -/
theorem finrank_basicAlt_places [Nonempty ι] {N : ℕ} (h0 : 0 < N)
    (hN : ∀ i, N ≤ Module.finrank (𝕜 i) (V i)) {n : ℕ} (hn : n ≤ N) (F : Type u) [AddCommGroup F]
    [Module ℝ F] [Module.Finite ℝ F] :
    Module.Finite ℝ (basicAlt (commDer ℝ A) (unitarySubst ℝ A) (hermOne A) n F) ∧
      Module.finrank ℝ (basicAlt (commDer ℝ A) (unitarySubst ℝ A) (hermOne A) n F) =
        PowerSeries.coeff n (normOneSeries (realCount 𝕜) (complexCount 𝕜) N) *
          Module.finrank ℝ F := by
  have hr : 0 < realCount 𝕜 + complexCount 𝕜 := by
    rw [realCount, complexCount, Finset.filter_card_add_filter_neg_card_eq_card, Finset.card_univ]
    exact Fintype.card_pos
  exact (placesSeries_eq hr N ▸ hasCount_unitary_pi e hN).finrank_basicAlt
    (isSplitVector_one e fun i => h0.trans_le (hN i)) (zero_mem_commDer ℝ A)
    (id_mem_unitarySubst ℝ A) hn F

end LieCohomology
