import QOU.Transcendental.MathlibExt.LatticeGreen.Symbol
import QOU.Transcendental.MathlibExt.LatticeGreen.MeasurePreservingTorusHom

/-!
# Symmetry of the Green function

Step of `QOU.Transcendental.MathlibExt.LatticeGreen`; bean qou-pddf.

Archimedean step: T3 green_map
-/

set_option autoImplicit false

namespace LatticeGreen

open MeasureTheory UnitAddTorus Set Filter Topology

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- **Symmetry.** An injective additive map of `ℤ^ι` that permutes the steps and keeps the weights
leaves the Green function unchanged. -/
theorem green_map {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} {φ : (ι → ℤ) →+ (ι → ℤ)}
    (hφ : Function.Injective φ) (hS : ∀ e ∈ S, φ e ∈ S ∧ w (φ e) = w e) (v : ι → ℤ) :
    green S w (φ v) = green S w v := by
  set a : ι → ι → ℤ := fun i => φ (Pi.single i 1)
  have himg : S.image φ = S :=
    Finset.eq_of_subset_of_card_le (Finset.image_subset_iff.2 fun e he => (hS e he).1)
      (Finset.card_image_of_injective S hφ).ge
  have hF : ∀ u x, mFourier u (torusHom a x) = mFourier (φ u) x := fun u x => by
    rw [mFourier_torusHom, ← addHom_apply]
  have hsym : ∀ x, symbol S w (torusHom a x) = symbol S w x := fun x => by
    rw [symbol, symbol]
    conv_rhs => rw [← himg]
    rw [Finset.sum_image fun _ _ _ _ h => hφ h]
    exact Finset.sum_congr rfl fun e he => by rw [hF, (hS e he).2]
  have hmp : MeasurePreserving (torusHom a) volume volume :=
    measurePreserving_torusHom (linearIndependent_addHom hφ)
  have hmeas : Measurable fun x : UnitAddTorus ι => (mFourier v x).re * (symbol S w x)⁻¹ := by
    refine Measurable.mul (Continuous.measurable (by fun_prop)) (Measurable.inv
      (Continuous.measurable ?_))
    unfold symbol; fun_prop
  rw [green, green, ← hmp.map_eq, integral_map hmp.aemeasurable hmeas.aestronglyMeasurable,
    hmp.map_eq]
  simp only [hF, hsym]

end LatticeGreen
