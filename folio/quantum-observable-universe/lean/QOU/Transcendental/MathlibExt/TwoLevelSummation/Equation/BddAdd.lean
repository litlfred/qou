import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.BddConst

/-!
# The two transforms and their difference equations: `Bdd.add`

A step of `Equation`.

Archimedean step: T2 Bdd.add
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Bdd.add {h k : ℂ → ℂ} (hh : L.Bdd h) (hk : L.Bdd k) : L.Bdd fun u => h u + k u := by
  obtain ⟨a, A, hA⟩ := hh
  obtain ⟨b, B, hB⟩ := hk
  exact ⟨a.add b, A + B, fun s => (norm_add_le _ _).trans (add_le_add (hA s) (hB s))⟩

end MathlibExt.TwoLevel.LaplaceKernel
