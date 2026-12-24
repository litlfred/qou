import QOU.Transcendental.MathlibExt.PrimitiveGrowth.GrowthConeProd

/-!
# The growth of the invariant primitive, step 4 of 5: `growth_average`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveGrowth`.

Archimedean step: T3 `SmoothForms.Cutoff.growth_average`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F)) {e : ℕ}

/-- Averages keep the growth. -/
theorem growth_average (ho : o ∈ U) (hH : ∀ x, 1 ≤ H x) (T : Finset Γ)
    (hT : ∀ x, ∀ᶠ y in 𝓝 (a x o), ∀ g ∉ T, c.χ (A.act g⁻¹ y) = 0)
    (hχ : ∀ g ∈ T, ∀ j, ∃ C, 0 ≤ C ∧ ∀ x,
      ‖iteratedFDeriv ℝ j (fun y => c.χ (A.act g⁻¹ (a x y))) o‖ ≤ C * H x ^ j)
    (w : Γ → TotalForms F U) (n : ℕ) (hw : ∀ g, Growth a ha o H e (w g n)) :
    Growth a ha o H e (c.totalAvg σ w n) := by
  refine Growth.of_eventuallyEq_sum T ho (fun x => zero_le_one.trans (hH x))
    (fun g y => c.χ (A.act g⁻¹ y))
    (fun g _ => c.contDiffOn.comp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)) hχ (fun g => w g n)
    (fun g _ => hw g) fun x => ?_
  filter_upwards [hT x, U.isOpen.mem_nhds (ha x ho)] with y hy hyU
  refine (ofFun_apply (c.contDiffOn_average fun g => w g n) hyU).trans ?_
  refine finsum_eq_sum_of_support_subset _ fun g hg => ?_
  by_contra h
  exact hg (show c.χ (A.act g⁻¹ y) • (w g n).1 y = 0 by rw [hy g h, zero_smul])

end Cutoff

end MathlibExt.SmoothForms
