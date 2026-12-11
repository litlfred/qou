import QOU.Transcendental.MassTheory.AndersenMistegardBorel.GExpEq

/-!
# `AndersenMistegardBorel`, step 15 of 17: `borel_constant_mismatch`

Split from `QOU.Transcendental.MassTheory.AndersenMistegardBorel` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AndersenMistegardBorel.lean`.

Archimedean step: T1 borel_constant_mismatch
-/

namespace QOU.Mass.AndersenMistegard
open Complex Filter Asymptotics Finset
open scoped Real
section Constant

/-- **The `−16` of eq. (4).** The middle constant `κ/(πi) · 4` (from `G_exp_eq`) is `−16`
times the printed right-hand constant `κi/(4π)`. The constant of the paper's own `Z₀`
(eq. BORELLO) is `κ/(πi) · ¼ = κ/(4πi)`, which is `−1` times the printed one. -/
theorem borel_constant_mismatch (κ : ℂ) :
    κ / (π * I) * 4 = -16 * (κ * I / (4 * π)) ∧
      κ / (π * I) * (1 / 4) = -(κ * I / (4 * π)) := by
  have hπ : (π : ℂ) ≠ 0 := ofReal_ne_zero.mpr Real.pi_ne_zero
  constructor <;>
  · field_simp
    ring_nf
    rw [I_sq]
    ring

end Constant

end QOU.Mass.AndersenMistegard
