import QOU.Transcendental.BraidKnotOctonion.PLPrismPush
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!
# `PLPrismPush`, step 3 of 15: `gauge_prism`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPrismPush` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 gauge_prism
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

/-- **The gauge of the prism.** -/
theorem gauge_prism [FiniteDimensional ℝ E] (hr : ∀ i, 0 < r i) (τ : ℝ) (y : E) :
    gauge (polySet (prismφ φ) (prismr r)) (τ, y) = Max.max |τ| (gauge (polySet φ r) y) := by
  rw [gauge_polySet (prismr_pos hr), gauge_polySet hr]
  apply le_antisymm
  · refine (Finset.fold_max_le _).mpr ⟨le_max_of_le_left (abs_nonneg τ), fun j _ => ?_⟩
    rcases j with (_ | _) | i
    · simp only [prismφ, prismr, LinearMap.neg_apply, LinearMap.fst_apply, div_one]
      exact le_max_of_le_left (neg_le_abs τ)
    · simp only [prismφ, prismr, LinearMap.fst_apply, div_one]
      exact le_max_of_le_left (le_abs_self τ)
    · simp only [prismφ, prismr, LinearMap.comp_apply, LinearMap.snd_apply]
      exact le_max_of_le_right ((Finset.le_fold_max _).mpr (Or.inr ⟨i, Finset.mem_univ _, le_rfl⟩))
  · refine max_le ?_ ((Finset.fold_max_le _).mpr ⟨(Finset.le_fold_max _).mpr (Or.inl le_rfl),
      fun i _ => (Finset.le_fold_max _).mpr (Or.inr ⟨.inr i, Finset.mem_univ _, ?_⟩)⟩)
    · rcases le_total 0 τ with h | h
      · refine (Finset.le_fold_max _).mpr (Or.inr ⟨.inl true, Finset.mem_univ _, ?_⟩)
        simp [prismφ, prismr, abs_of_nonneg h]
      · refine (Finset.le_fold_max _).mpr (Or.inr ⟨.inl false, Finset.mem_univ _, ?_⟩)
        simp [prismφ, prismr, abs_of_nonpos h]
    · simp [prismφ, prismr]
end QOU.MathlibExt.PL
