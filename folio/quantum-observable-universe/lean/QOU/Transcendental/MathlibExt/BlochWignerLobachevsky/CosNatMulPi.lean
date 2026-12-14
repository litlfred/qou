import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2AddTwoPi

/-!
# `BlochWignerLobachevsky`, step 4 of 16: `cos_nat_mul_pi`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T1 cos_nat_mul_pi
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller
open Complex

/-! ### The duplication formula

`Cl₂(2θ) = 2·Cl₂(θ) − 2·Cl₂(π−θ)`, proved from the Fourier series. The
mechanism: `sin(nπ − nθ) = −(−1)ⁿ sin(nθ)`, so the bracket
`sin(nθ) − sin(n(π−θ))` carries a factor `1 + (−1)ⁿ` — it **vanishes for odd
`n`** and doubles for even `n`. Splitting the sum on parity and reindexing
`n = 2m` returns `Cl₂(2θ)`. -/

/-- `cos(nπ) = (−1)ⁿ`, by induction on `n`. -/
lemma cos_nat_mul_pi (n : ℕ) :
    Real.cos ((n : ℝ) * Real.pi) = (-1) ^ n := by
  induction n with
  | zero => simp
  | succ m ih =>
      have h : ((m + 1 : ℕ) : ℝ) * Real.pi = (m : ℝ) * Real.pi + Real.pi := by
        push_cast; ring
      rw [h, Real.cos_add, Real.cos_pi, Real.sin_pi, ih]
      ring

end BlochWignerLobachevsky
