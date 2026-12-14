import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2Neg

/-!
# `BlochWignerLobachevsky`, step 3 of 16: `Cl_2_add_two_pi`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 Cl_2_add_two_pi
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-- **`Cl₂` is `2π`-periodic.** Each term has period `2π` in `θ` because
`sin` is `2π`-periodic and the frequency `k+1` is an integer. -/
theorem Cl_2_add_two_pi (θ : ℝ) : Cl_2 (θ + 2 * Real.pi) = Cl_2 θ := by
  unfold Cl_2
  congr 1
  funext k
  congr 1
  have h : ((k : ℝ) + 1) * (θ + 2 * Real.pi)
      = ((k : ℝ) + 1) * θ + ((k + 1 : ℤ) : ℝ) * (2 * Real.pi) := by push_cast; ring
  rw [h, Real.sin_add_int_mul_two_pi]

end BlochWignerLobachevsky
