import QOU.Transcendental.HyperbolicVolume.Isometry
import QOU.Transcendental.MathlibExt.DeckGroup
import QOU.Transcendental.MathlibExt.CircleComplement
import MathlibExt.SplitSphereCover
import Mathlib.Analysis.Convex.Contractible

/-!
# Unlinks are not hyperbolic: `vol_eq_top_of_isometry`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.Unknot`.

Archimedean step: T3 `vol_eq_top_of_isometry`
-/

set_option autoImplicit false

open MeasureTheory Set
open scoped ComplexConjugate
open QOU.FluidDynamics _root_.MathlibExt

namespace QOU.HyperbolicVolume

/-- **A quotient of hyperbolic 3-space by a free cyclic group of isometries has infinite volume.** A measurable set that
meets every orbit of an isometry `T` has infinite volume, if `T²` has no fixed point. -/
theorem vol_eq_top_of_isometry (T : IsometryEquiv H3 H3) (hfix : ∀ p, T (T p) ≠ p) {F : Set H3} (hF : MeasurableSet F)
    (hc : ∀ p, ∃ n : ℤ, (T ^ n) p ∈ F) : H3.vol F = ⊤ := by
  obtain ⟨g, hg⟩ := exists_sq_eq_smulH T
  have h1 : H3.vol (F ∪ T '' F) = ⊤ := by
    refine vol_eq_top_of_smulH g (fun p hp => hfix p ?_)
      (hF.union (T.toHomeomorph.measurableEmbedding.measurableSet_image.2 hF)) fun p => ?_
    · rw [← isom_apply, ← hg, sq] at hp; exact hp
    · obtain ⟨n, hn⟩ := hc p
      rcases Int.even_or_odd' n with ⟨m, rfl | rfl⟩
      · exact ⟨m, Or.inl (by rw [← hg, ← zpow_natCast, ← zpow_mul]; exact hn)⟩
      · refine ⟨m + 1, Or.inr ⟨(T ^ (2 * m + 1)) p, hn, ?_⟩⟩
        rw [← hg, ← zpow_natCast, ← zpow_mul, show ((2 : ℕ) : ℤ) * (m + 1) = 1 + (2 * m + 1) by push_cast; ring,
          zpow_one_add]
        rfl
  by_contra h2
  have h3 := measure_union_le (μ := H3.vol) F (T '' F)
  rw [h1, vol_image_isometry T.isometry, top_le_iff] at h3
  exact ENNReal.add_ne_top.2 ⟨h2, h2⟩ h3

end QOU.HyperbolicVolume
