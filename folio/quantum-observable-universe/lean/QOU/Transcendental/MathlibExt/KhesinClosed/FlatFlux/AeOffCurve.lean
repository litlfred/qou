import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.LineIntegralEqZero

/-!
# The flux of a curl against the flat angle is a line integral: `ae_off_curve`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 ae_off_curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {η : ℝ → R3}

lemma ae_off_curve (hη : ClosedCurve 1 η) (i : Fin 3) :
    ∀ᵐ x : R3, ∀ s : ℝ, x + s • ax i ∉ η '' Icc 0 1 := by
  obtain ⟨C, hC, b, hb⟩ := hη.ex
  have h := cylinder_null (γ := η) (S := Icc 0 1) (C := C ∪ {0, 1}) (hC.union (by simp))
    (fun s hs => (hb s ⟨⟨lt_of_le_of_ne hs.1.1 fun e => hs.2 (Or.inr (Or.inl e.symm)),
      lt_of_le_of_ne hs.1.2 fun e => hs.2 (Or.inr (Or.inr e))⟩, fun h => hs.2 (Or.inl h)⟩).1) (ax i)
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 h] with x hx s ⟨t, ht, e⟩
  exact hx ⟨t, ht, -s, by rw [e, add_assoc, ← add_smul, add_neg_cancel, zero_smul, add_zero]⟩

end

end MathlibExt.KhesinClosed
