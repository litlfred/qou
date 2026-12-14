import Mathlib.Tactic
import QOU.Core.WeakSpectralCompleteness

/-!
# `QOU.StandardModel.ElectroweakCarrierBarParts` — bar-odd and bar-even parts of a carrier word

For a Hecke generator `σ` (`σ² = hσ + 1`, `h = q − q⁻¹`) the inverse is `σ⁻¹ = σ − h`, and the
carrier word `σ^{2k}` splits into a bar-even and a bar-odd part:

* `σ^{2k} + σ^{−2k} = q^{2k} + q^{−2k}` (a scalar);
* `[2]_q (σ^{2k} − σ^{−2k}) = (q^{2k} − q^{−2k}) (2σ − h)`, and `(2σ − h)² = [2]_q²`.

So `ε = (2σ − h)/[2]_q` is the sign involution of the two eigenspaces (`ε² = 1`) and the bar-odd
part of the carrier word is `h · [2k]_q · ε`. This is a braid origin of the quantum integer
`[2k]_q` in the electroweak tree term that needs no choice of trace. Everything is stated over a
commutative ring, division-free (ring-first).
-/

set_option autoImplicit false

namespace QOU.StandardModel.ElectroweakCarrierBarParts

open QOU.Conjectures (HeckeScalars IsHeckeGen heckeCoeff heckeCoeff_closed pow_eq_heckeCoeff)

variable {R : Type*} [CommRing R]

/-- The Hecke data with `q` and `q⁻¹` exchanged: the scalars of the inverse generator. -/
def swapScalars (h : HeckeScalars R) : HeckeScalars R where
  q := h.qi
  qi := h.q
  d := h.d
  q_mul_qi := by rw [mul_comm]; exact h.q_mul_qi
  d_mul_two := by rw [add_comm]; exact h.d_mul_two

/-- `σ⁻¹ = σ − h` is a Hecke generator for the exchanged scalars: `t² = −h t + 1`. -/
theorem inv_isHeckeGen (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    IsHeckeGen (swapScalars h) (s - (h.q - h.qi)) := by
  unfold IsHeckeGen at hs ⊢
  simp only [Algebra.algebraMap_self_apply, swapScalars] at hs ⊢
  linear_combination hs

/-- `σ (σ − h) = 1`: the inverse generator. -/
theorem mul_inv_gen (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    s * (s - (h.q - h.qi)) = 1 := by
  unfold IsHeckeGen at hs
  simp only [Algebra.algebraMap_self_apply] at hs
  linear_combination hs

/-- The sign involution squares to `[2]_q²`: `(2σ − h)² = (q + q⁻¹)²`. -/
theorem sign_sq (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    (2 * s - (h.q - h.qi)) ^ 2 = (h.q + h.qi) ^ 2 := by
  unfold IsHeckeGen at hs
  simp only [Algebra.algebraMap_self_apply] at hs
  linear_combination 4 * hs - 4 * h.q_mul_qi

/-- **Bar parts of the carrier word `σ^{2k}`** (division-free):
bar-odd `[2]_q (σ^{2k} − σ^{−2k}) = (q^{2k} − q^{−2k})(2σ − h)` and
bar-even `[2]_q (σ^{2k} + σ^{−2k}) = [2]_q (q^{2k} + q^{−2k})`. -/
theorem carrier_bar_parts (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) (k : ℕ) :
    (h.q + h.qi) * (s ^ (2 * k) - (s - (h.q - h.qi)) ^ (2 * k)) =
        (h.q ^ (2 * k) - h.qi ^ (2 * k)) * (2 * s - (h.q - h.qi)) ∧
      (h.q + h.qi) * (s ^ (2 * k) + (s - (h.q - h.qi)) ^ (2 * k)) =
        (h.q + h.qi) * (h.q ^ (2 * k) + h.qi ^ (2 * k)) := by
  have P1 := pow_eq_heckeCoeff h hs (2 * k)
  have P2 := pow_eq_heckeCoeff (swapScalars h) (inv_isHeckeGen h hs) (2 * k)
  simp only [smul_eq_mul, mul_one] at P1 P2
  obtain ⟨e1, e2⟩ := heckeCoeff_closed h (2 * k)
  obtain ⟨e3, e4⟩ := heckeCoeff_closed (swapScalars h) (2 * k)
  have sq : (swapScalars h).q = h.qi := rfl
  have sqi : (swapScalars h).qi = h.q := rfl
  rw [sq, sqi] at e3 e4
  have n1 : (-h.qi) ^ (2 * k) = h.qi ^ (2 * k) := by rw [pow_mul, pow_mul, neg_sq]
  have n2 : (-h.q) ^ (2 * k) = h.q ^ (2 * k) := by rw [pow_mul, pow_mul, neg_sq]
  rw [n1] at e1 e2
  rw [n2] at e3 e4
  constructor
  · rw [P1, P2]
    linear_combination s * e1 + e2 - (s - (h.q - h.qi)) * e3 - e4
  · rw [P1, P2]
    linear_combination s * e1 + e2 + (s - (h.q - h.qi)) * e3 + e4

/-- The three electroweak carrier words `σ₁⁴, σ₃⁶, σ₅⁸`: the product of their bar-odd parts is
`(q⁴ − q⁻⁴)(q⁶ − q⁻⁶)(q⁸ − q⁻⁸)` times the product of the three sign involutions, up to `[2]_q³`. -/
theorem carrier_triple_bar_odd (h : HeckeScalars R) {s₁ s₃ s₅ : R}
    (h₁ : IsHeckeGen h s₁) (h₃ : IsHeckeGen h s₃) (h₅ : IsHeckeGen h s₅) :
    (h.q + h.qi) ^ 3 *
        ((s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) * (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) *
          (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8)) =
      (h.q ^ 4 - h.qi ^ 4) * (h.q ^ 6 - h.qi ^ 6) * (h.q ^ 8 - h.qi ^ 8) *
        ((2 * s₁ - (h.q - h.qi)) * (2 * s₃ - (h.q - h.qi)) * (2 * s₅ - (h.q - h.qi))) := by
  have c1 := (carrier_bar_parts h h₁ 2).1
  have c3 := (carrier_bar_parts h h₃ 3).1
  have c5 := (carrier_bar_parts h h₅ 4).1
  norm_num at c1 c3 c5
  calc _ = ((h.q + h.qi) * (s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4)) *
          ((h.q + h.qi) * (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6)) *
          ((h.q + h.qi) * (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8)) := by ring
    _ = _ := by rw [c1, c3, c5]; ring

end QOU.StandardModel.ElectroweakCarrierBarParts
