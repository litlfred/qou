import QOU.Transcendental.MathlibExt.TwoLevelSummation.Equation.BddAdd

/-!
# The two transforms and their difference equations: `Bdd.mul`

A step of `Equation`.

Archimedean step: T2 Bdd.mul
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

theorem Bdd.mul {h k : ℂ → ℂ} (hh : L.Bdd h) (hk : L.Bdd k) : L.Bdd fun u => h u * k u := by
  obtain ⟨a, A, hA⟩ := hh
  obtain ⟨b, B, hB⟩ := hk
  exact ⟨a.mul b, A * B, fun s => (norm_mul_le _ _).trans
    (mul_le_mul (hA s) (hB s) (norm_nonneg _) ((norm_nonneg _).trans (hA s)))⟩

end MathlibExt.TwoLevel.LaplaceKernel
