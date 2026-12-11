import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousOnEnvelopeSConcrete

/-!
# `FiveTwoEnvelopeInstance`, step 57 of 61: `hasDerivAt_collQuartic`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_collQuartic
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ## `hcoll` — the collision is the only zero of `pairDisc`

Route 32 located the crossing by scanning `φ`. That is a claim about how many
zeros something has, backed by samples, and this lane has retracted two of those.
The algebra replaces it: `pairDisc` depends on `φ` **only** through
`t = realRootPath φ`, and

    pairDisc φ · t² · (t−1)²  =  E t,     E t = t⁴ − 2t³ + 7t² − 6t + 1

so `hcoll` is a statement about a **quartic**. Two facts finish it, and both are
already in the tree or one factorisation away:

* `E′ t = 2(2t−1)(t² − t + 3)` with the quadratic factor positive (discriminant
  `−11`), so `E` is strictly increasing above `t = 1/2` — one minimum, no
  root-locating;
* `pairDisc ≥ 0` forces `t² + t − 1 ≥ 0` (`W_nonneg_of_disc_nonneg`, **already
  proved**, for a different purpose), i.e. `t ≥ (√5−1)/2 > 1/2`.

⚠ `E` has a **second** root in `(0,1)`, at `t = 0.2192` (Route 39 G4). It is out
of range — `two_fifths_lt` gives `t > 2/5` — but an argument that forgot it would
be proving something false. -/

theorem hasDerivAt_collQuartic (t : ℝ) :
    HasDerivAt collQuartic (2 * (2 * t - 1) * (t ^ 2 - t + 3)) t := by
  have h1 : HasDerivAt (fun x : ℝ => x ^ 4) ((4 : ℕ) * t ^ 3) t := hasDerivAt_pow 4 t
  have h2 : HasDerivAt (fun x : ℝ => 2 * x ^ 3) (2 * ((3 : ℕ) * t ^ 2)) t :=
    (hasDerivAt_pow 3 t).const_mul 2
  have h3 : HasDerivAt (fun x : ℝ => 7 * x ^ 2) (7 * ((2 : ℕ) * t ^ 1)) t :=
    (hasDerivAt_pow 2 t).const_mul 7
  have h4 : HasDerivAt (fun x : ℝ => 6 * x) (6 * 1) t := (hasDerivAt_id t).const_mul 6
  have h := (((h1.sub h2).add h3).sub h4).add_const 1
  have heq : collQuartic = fun x : ℝ => x ^ 4 - 2 * x ^ 3 + 7 * x ^ 2 - 6 * x + 1 := rfl
  rw [heq]
  convert h using 1
  push_cast
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
