import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.AvoidsCayEq

/-!
# The two transforms and their difference equations: `Avoids.bdd_cay`

A step of `Equation`.

Archimedean step: T2 Avoids.bdd_cay
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Avoids.bdd_cay (H : L.Avoids) : L.Bdd cay := by
  obtain ⟨a, C, hC⟩ := (Bdd.const (L := L) (-1)).add ((Bdd.const 2).mul H.bdd_inv)
  exact ⟨a.congr (.of_forall fun s => (H.cay_eq s).symm), C, fun s => (H.cay_eq s).symm ▸ hC s⟩

end MathlibExt.TwoLevel.LaplaceKernel
