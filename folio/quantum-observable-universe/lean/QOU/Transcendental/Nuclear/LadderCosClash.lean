import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import QOU.Nuclear.CrossingWeightAffine
import QOU.Core.LadderCosClash

/-!
# LadderCosClash: the archimedean step

The algebraic part of this module lives in `QOU.Core.LadderCosClash` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `cos_lt_one_pos` (kept with it, because their statements or proofs are analytic or use it: `evalMap_ratio_eq_transportFactor`, `cos_correction_ne_affine_even_part`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 cos_lt_one_pos
-/
set_option autoImplicit false

namespace QOU.QBeta.LadderCosClash

open QOU.QBeta.CrossingWeightAffine

/-- **The KC19 transport IS this affine `T`.** The proved ladder ratio
    `evalMap h z / evalMap h 1` (Möbius in `w`, `evalMap_ratio` at `w₀ = 1`),
    reparametrised by the gap `α = (z−1)h/2`, equals `transportFactor (4/(h(h−2))) α`.
    So `transportFactor` is not an abstract stand-in — it is the KC19 transport. -/
theorem evalMap_ratio_eq_transportFactor {R : Type*} [Field R] (h z : R)
    (hh : h ≠ 0) (htwo : (2 : R) ≠ 0) (hh2 : h - 2 ≠ 0) :
    evalMap h z / evalMap h 1
      = transportFactor (4 / (h * (h - 2))) ((z - 1) * h / 2) := by
  have hh2' : h - 2 * 1 ≠ 0 := by rwa [mul_one]
  rw [evalMap_ratio h z 1 hh htwo hh2', mul_one]
  unfold transportFactor
  have hprod : h * (h - 2) ≠ 0 := mul_ne_zero hh hh2
  field_simp
  ring

/-- `cos α < 1` on `(0, 2π)` — the cosine correction's even part is nonconstant. -/
theorem cos_lt_one_pos {α : ℝ} (h0 : 0 < α) (h2 : α < 2 * Real.pi) :
    Real.cos α < 1 := by
  rcases lt_or_eq_of_le (Real.cos_le_one α) with h | h
  · exact h
  · exfalso
    have hlt : -(2 * Real.pi) < α := by linarith [Real.pi_pos]
    have : α = 0 := (Real.cos_eq_one_iff_of_lt_of_lt hlt h2).mp h
    linarith

/-- **G2 form-clash.** At any gap `α ∈ (0, 2π)` the axiomatised cosine correction
    (even part `cos α < 1`) differs from the even part of the proved affine
    transport (the constant `1`). Hence the cosine's `O(α²)` content is unsourced
    by the KC19 transport and is carried by the axiom alone. -/
theorem cos_correction_ne_affine_even_part {α : ℝ} (h0 : 0 < α)
    (h2 : α < 2 * Real.pi) (k : ℝ) :
    Real.cos α ≠ (transportFactor k α + transportFactor k (-α)) / 2 := by
  have he : (transportFactor k α + transportFactor k (-α)) / 2 = 1 := by
    rw [transport_even_sum]; norm_num
  rw [he]
  exact ne_of_lt (cos_lt_one_pos h0 h2)

end QOU.QBeta.LadderCosClash

#print axioms QOU.QBeta.LadderCosClash.cos_correction_ne_affine_even_part
#print axioms QOU.QBeta.LadderCosClash.evalMap_ratio_eq_transportFactor
#print axioms QOU.QBeta.LadderCosClash.transport_even_sum
