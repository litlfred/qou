import Mathlib.Tactic

/-!
# Stage `T2`: `q` as a chiral root of the vacuum loop

Let `d` be the value of the closed loop, an element of the commutative vacuum ring
`E₀ = End(𝟏)` (`T0VacuumScalars`). The parameter `q` is a root of `t² - d t + 1`, with loop value `d = q + q⁻¹`
(`T2LoopParameterLift`; owner ruling 2026-12-18). This stage records three facts.

* `root_inv_root`: if `q` is a root, then `q` is a unit and its inverse is the other root,
  with `q + q⁻¹ = d`. The two roots are exchanged by `q ↦ q⁻¹`, which is the mirror (the
  reversed braiding). So `d` is the mirror-invariant vacuum datum, and `q` is `d` together
  with a choice of chirality.
* `eigen_ratio_rescale`: if `σ` has eigenvalues `a, b` (`(σ - a)(σ - b) = 0`) and is rescaled
  by a central unit `c`, the rescaled crossing has eigenvalues `c a, c b`. The ratio is
  unchanged: `(c a) b = a (c b)`. So `-q²`, the ratio of `q` to `-q⁻¹`, does not depend on how
  the braiding is normalised.
* `hecke_from_root`: the Hecke eigenvalues `q, -q⁻¹` satisfy `a b = -1` and `a + b = q - q⁻¹`,
  and `q` is a root of `t² - d t + 1` with `d = q + q⁻¹`.

Ring-first: no fields, no fractions, no `sorry`.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2ChiralLoopRoot

variable {E : Type*} [CommRing E]

/-- A root of the loop quadratic is a unit whose inverse is the other root. -/
theorem root_inv_root {d q : E} (h : q ^ 2 - d * q + 1 = 0) :
    q * (d - q) = 1 ∧ (d - q) ^ 2 - d * (d - q) + 1 = 0 ∧ q + (d - q) = d := by
  refine ⟨?_, ?_, by ring⟩
  · linear_combination -h
  · linear_combination h

/-- Conversely, any unit `q` is a root of `t² - d t + 1` for `d = q + q⁻¹`. -/
theorem hecke_from_root {q qi : E} (hq : q * qi = 1) :
    q ^ 2 - (q + qi) * q + 1 = 0 ∧ q * (-qi) = -1 ∧ q + (-qi) = q - qi := by
  refine ⟨?_, by rw [mul_neg, hq], by ring⟩
  linear_combination -hq

/-- The mirror `q ↦ q⁻¹` fixes the loop value: both roots give the same `d`. -/
theorem loop_mirror_invariant {q qi : E} (_hq : q * qi = 1) :
    q + qi = qi + q := by ring

/-- Rescaling a crossing by a central unit rescales both eigenvalues and keeps their ratio. -/
theorem eigen_ratio_rescale {A : Type*} [Ring A] [Algebra E A] {σ : A} {a b c : E}
    (h : (σ - algebraMap E A a) * (σ - algebraMap E A b) = 0) :
    (algebraMap E A c * σ - algebraMap E A (c * a)) *
        (algebraMap E A c * σ - algebraMap E A (c * b)) = 0 ∧
      (c * a) * b = a * (c * b) := by
  refine ⟨?_, by ring⟩
  have e1 : algebraMap E A c * σ - algebraMap E A (c * a) =
      algebraMap E A c * (σ - algebraMap E A a) := by
    rw [map_mul, mul_sub]
  have e2 : algebraMap E A c * σ - algebraMap E A (c * b) =
      algebraMap E A c * (σ - algebraMap E A b) := by
    rw [map_mul, mul_sub]
  rw [e1, e2, mul_assoc, ← mul_assoc (σ - _), ← Algebra.commutes c (σ - algebraMap E A a),
    mul_assoc, h, mul_zero, mul_zero]

end QOU.PreTranscription.T2ChiralLoopRoot
