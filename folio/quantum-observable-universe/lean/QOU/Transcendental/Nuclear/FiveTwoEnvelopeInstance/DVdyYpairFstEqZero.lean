import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.OneSubNeZeroYpairFst

/-!
# `FiveTwoEnvelopeInstance`, step 22 of 61: `dVdy_Ypair_fst_eq_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 dVdy_Ypair_fst_eq_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`∂V/∂y = 0` at the pair's first branch** — the last hypothesis
`hasDerivAt_envelopeS` was still taking on faith.

`exists_int_dVdy_mul` leaves an unpinned integer `k`; the four regime bounds pin
it to `0`, and with `k = 0` the derivative vanishes outright rather than merely
being annihilated by `Y′`. Stated on `Ico 0 π`, which is exactly what
`envelopeS_total` consumes — and no wider: at `φ = π` this is **false**
(`argSum = 2π`, Route 38 G15), for the same reason `VSide` fails there. -/
theorem dVdy_Ypair_fst_eq_zero {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) : dVdy (arcX φ) ((Ypair φ).1) = 0 := by
  obtain ⟨h1, h2, h3⟩ := one_sub_ne_zero_Ypair_fst h hlo hhi
  refine dVdy_eq_zero_of_argSum_bound (arcX_ne_zero φ) ?_ h1 h2 h3
    ((curve_Ypair (arcX_normSq φ) (arcX_re φ)).1) (abs_argSum_Ypair_fst h hlo hhi)
  intro hz
  have := im_Ypair_fst_pos h
  rw [hz] at this
  simp at this

end QOU.QBeta.FiveTwoDeformedSaddle
