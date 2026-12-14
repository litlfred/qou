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

/-! ## Ribbon-twist reading of the tree

On two strands the full twist is `Δ₂² = σ²`, acting by `θ = q²` on the symmetric channel and
`q⁻²` on the alternating one, so the carrier word `σ^{2k}` is `k` full twists. Two consequences:

* the prefactor `q[2]_q = 1 + q² = 1 + θ` is the eigenvalue of the unnormalised `q`-symmetriser
  `1 + qσ` on the symmetric channel (`qSymmetriser_on_sym`);
* the dressed tree `q([2]/2)[4][6][8]` is `(q/2)·[2][4][6][8]`, the four carriers `σ²,σ⁴,σ⁶,σ⁸`
  (the first closes to the Hopf link); with an even number of carriers the product of the
  twist differences is the same on both channels (`four_carrier_channel_independent`). -/

/-- The `q`-symmetriser `1 + qσ` acts on the symmetric idempotent's image by `q[2]_q = 1 + q²`. -/
theorem qSymmetriser_on_sym (h : HeckeScalars R) {s : R} (hs : IsHeckeGen h s) :
    (1 + h.q * s) * (s + h.qi) = h.q * (h.q + h.qi) * (s + h.qi) := by
  unfold IsHeckeGen at hs
  simp only [Algebra.algebraMap_self_apply] at hs
  linear_combination h.q * hs - (s + h.qi + h.q) * h.q_mul_qi

/-- With four carriers the product of the twist differences `λ^{2k} − λ^{-2k}` is the same at
the symmetric eigenvalue `λ = q` and the alternating eigenvalue `λ = −q⁻¹`. -/
theorem four_carrier_channel_independent (q qi : R) :
    (q ^ 2 - qi ^ 2) * (q ^ 4 - qi ^ 4) * (q ^ 6 - qi ^ 6) * (q ^ 8 - qi ^ 8) =
      ((-qi) ^ 2 - (-q) ^ 2) * ((-qi) ^ 4 - (-q) ^ 4) * ((-qi) ^ 6 - (-q) ^ 6) *
        ((-qi) ^ 8 - (-q) ^ 8) := by
  ring

/-- Four carriers `σ²,σ⁴,σ⁶,σ⁸`: product of the bar-odd parts. -/
theorem carrier_quad_bar_odd (h : HeckeScalars R) {s₀ s₁ s₃ s₅ : R}
    (h₀ : IsHeckeGen h s₀) (h₁ : IsHeckeGen h s₁) (h₃ : IsHeckeGen h s₃) (h₅ : IsHeckeGen h s₅) :
    (h.q + h.qi) ^ 4 *
        ((s₀ ^ 2 - (s₀ - (h.q - h.qi)) ^ 2) * (s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) *
          (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) * (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8)) =
      (h.q ^ 2 - h.qi ^ 2) * (h.q ^ 4 - h.qi ^ 4) * (h.q ^ 6 - h.qi ^ 6) * (h.q ^ 8 - h.qi ^ 8) *
        ((2 * s₀ - (h.q - h.qi)) * (2 * s₁ - (h.q - h.qi)) * (2 * s₃ - (h.q - h.qi)) *
          (2 * s₅ - (h.q - h.qi))) := by
  have c0 : (h.q + h.qi) * (s₀ ^ 2 - (s₀ - (h.q - h.qi)) ^ 2) =
      (h.q ^ 2 - h.qi ^ 2) * (2 * s₀ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₀ 1).1
  have c1 : (h.q + h.qi) * (s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4) =
      (h.q ^ 4 - h.qi ^ 4) * (2 * s₁ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₁ 2).1
  have c3 : (h.q + h.qi) * (s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6) =
      (h.q ^ 6 - h.qi ^ 6) * (2 * s₃ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₃ 3).1
  have c5 : (h.q + h.qi) * (s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8) =
      (h.q ^ 8 - h.qi ^ 8) * (2 * s₅ - (h.q - h.qi)) := by
    simpa using (carrier_bar_parts h h₅ 4).1
  generalize s₀ ^ 2 - (s₀ - (h.q - h.qi)) ^ 2 = D0 at c0 ⊢
  generalize s₁ ^ 4 - (s₁ - (h.q - h.qi)) ^ 4 = D1 at c1 ⊢
  generalize s₃ ^ 6 - (s₃ - (h.q - h.qi)) ^ 6 = D3 at c3 ⊢
  generalize s₅ ^ 8 - (s₅ - (h.q - h.qi)) ^ 8 = D5 at c5 ⊢
  generalize h.q ^ 2 - h.qi ^ 2 = a at c0 ⊢
  generalize h.q ^ 4 - h.qi ^ 4 = b at c1 ⊢
  generalize h.q ^ 6 - h.qi ^ 6 = c at c3 ⊢
  generalize h.q ^ 8 - h.qi ^ 8 = d at c5 ⊢
  generalize 2 * s₀ - (h.q - h.qi) = x at c0 ⊢
  generalize 2 * s₁ - (h.q - h.qi) = y at c1 ⊢
  generalize 2 * s₃ - (h.q - h.qi) = z at c3 ⊢
  generalize 2 * s₅ - (h.q - h.qi) = w at c5 ⊢
  generalize h.q + h.qi = t at c0 c1 c3 c5 ⊢
  linear_combination c0 * (t * D1) * (t * D3) * (t * D5) + c1 * (a * x) * (t * D3) * (t * D5) +
    c3 * (a * x) * (b * y) * (t * D5) + c5 * (a * x) * (b * y) * (c * z)

/-- **No twist gives the `1/2`.** Every braid and twist quantity of the tree (`σ`, `σ⁻¹`, the full
twist `q^{2κ}`, `[2k]_q`) lives in a ring with the specialisation `q ↦ 1` to `ℤ` (for example
`ℤ[q, q⁻¹]` or the Hecke algebra over it, via the augmentation). In any such ring `2` is not a
unit, so the factor `1/2` of the tree prefactor `q/2` cannot be a braid or twist quantity. -/
theorem two_not_isUnit_of_hom_int {A : Type*} [CommRing A] (f : A →+* ℤ) :
    ¬ IsUnit (2 : A) := by
  intro h
  have h2 := h.map f
  rw [map_ofNat] at h2
  exact absurd (Int.isUnit_iff.mp h2) (by norm_num)

end QOU.StandardModel.ElectroweakCarrierBarParts
