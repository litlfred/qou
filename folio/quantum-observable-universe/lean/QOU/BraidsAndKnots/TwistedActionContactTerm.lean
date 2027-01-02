import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NoncommRing

/-!
# Twisting the canonical action by `θ·a`: the contact term and the fourth-power words

Twisting by `θ` times a one-form changes `𝒟` to `𝒟 + h θ r` (`module-connection-twist`,
item 4; `h = 1 − q⁻¹`, and `r` is right multiplication by `ι(a)`). With the canonical
action `tr 𝒟² + λ ⟨ψ, 𝒟 ψ⟩` this gives a quadratic in `θ`:
`S(θ) = c + h(2d + λJ) θ + h² t θ²`, where `d = tr(𝒟 r)`, `t = tr(r²)` and `J = ⟨ψ, r ψ⟩`.

* `trace_sq_expand`: for a cyclic additive trace, `tr((D + s)²) = tr D² + 2 tr(D s) + tr s²`.
* `quadratic_stationary`, `quadratic_value`: at `θ* = −B/(2A)` the derivative vanishes and
  `S = c − B²/(4A)` (the Schur complement for one interior variable).
* `square_over_square`: `(u X)² / (u² t) = X² / t` for units `u`, `t`. With `u = h` it
  says that `h` cancels. With `u = s`, the rescaling `r ↦ s r` (so `J ↦ sJ`, `d ↦ sd`,
  `t ↦ s² t`), it says that the scale of the one-form cancels. The part quadratic in
  the charge is then `−λ² J² / (4 t)`, and `λ` does not cancel.
* `fourth_power_words`: the six words in `tr((D + θ r)⁴)` with two `r`s sum, under a cyclic
  trace, to `6 tr(D² r²) + tr([D, r]²)`.
* `sm_charge_sums`: on three generations of `1 ⊕ 10 ⊕ 5̄`, with charges counted in units
  of `1/3` and ordinary multiplicities, `Σ 3Q = 0` and `Σ (3Q)² = 144`, i.e. `tr Q = 0`
  and `tr Q² = 16`. These are ordinary dimensions. A categorical trace weights each
  simple by its quantum dimension, and that version is not computed here.

What is not settled, and none of it is asserted here: whether the contact coefficient is
`α`, `e²`, or `e²/4π`; the value of `λ`; and whether the twisted module is `M` or `M ⊕ M*`
(`docs/audits/2027-01-02-minimised-action-coupling.md`, bean `qou-vwl3`).
-/

namespace QOU.BraidsAndKnots.TwistedActionContactTerm

section Trace
variable {A R : Type*} [Ring A] [AddCommGroup R] (tr : A →+ R)

theorem trace_sq_expand (hc : ∀ x y : A, tr (x * y) = tr (y * x)) (D s : A) :
    tr ((D + s) * (D + s)) = tr (D * D) + 2 • tr (D * s) + tr (s * s) := by
  have : (D + s) * (D + s) = D * D + D * s + s * D + s * s := by noncomm_ring
  rw [this, map_add, map_add, map_add, hc s D, two_nsmul]; abel

theorem fourth_power_words (hc : ∀ x y : A, tr (x * y) = tr (y * x)) (D r : A) :
    tr (D * D * r * r + D * r * D * r + D * r * r * D + r * D * D * r + r * D * r * D
        + r * r * D * D)
      = 6 • tr (D * D * r * r) + tr ((D * r - r * D) * (D * r - r * D)) := by
  have e1 : tr (D * r * r * D) = tr (D * D * r * r) := by
    rw [hc (D * r * r) D]; try simp only [mul_assoc]
  have e2 : tr (r * D * D * r) = tr (D * D * r * r) := by
    rw [show r * D * D * r = r * (D * D * r) by simp only [mul_assoc], hc]
  have e3 : tr (r * r * D * D) = tr (D * D * r * r) := by
    rw [show r * r * D * D = (r * r) * (D * D) by simp only [mul_assoc], hc]
    try simp only [mul_assoc]
  have e4 : tr (r * D * r * D) = tr (D * r * D * r) := by
    rw [show r * D * r * D = r * (D * r * D) by simp only [mul_assoc], hc]
  have comm : (D * r - r * D) * (D * r - r * D)
      = D * r * D * r - D * r * r * D - r * D * D * r + r * D * r * D := by noncomm_ring
  rw [comm]
  simp only [map_add, map_sub, e1, e2, e3, e4]
  abel
end Trace

variable {R : Type*} [CommRing R]

/-- The quadratic `c + B θ + A θ²`. -/
def S (c B a θ : R) : R := c + B * θ + a * θ ^ 2

/-- The stationary point `−B / (2a)`, with `a` and `2` units. -/
def θstar (B : R) (a two : Rˣ) : R := -(B * ↑a⁻¹ * ↑two⁻¹)

theorem quadratic_stationary (B : R) (a two : Rˣ) (h2 : (two : R) = 2) :
    B + 2 * (a : R) * θstar B a two = 0 := by
  unfold θstar
  have ha : (a : R) * ↑a⁻¹ = 1 := a.mul_inv
  have ht : (two : R) * ↑two⁻¹ = 1 := two.mul_inv
  rw [h2] at ht
  linear_combination (-(B * ↑two⁻¹ * 2)) * ha - B * ht

theorem quadratic_value (c B : R) (a two : Rˣ) (h2 : (two : R) = 2) :
    S c B a (θstar B a two) = c - B ^ 2 * ↑a⁻¹ * ↑two⁻¹ * ↑two⁻¹ := by
  unfold S θstar
  have ha : (a : R) * ↑a⁻¹ = 1 := a.mul_inv
  have ht : (two : R) * ↑two⁻¹ = 1 := two.mul_inv
  rw [h2] at ht
  linear_combination (B ^ 2 * ↑a⁻¹ * ↑two⁻¹ ^ 2) * ha
    + (B ^ 2 * ↑a⁻¹ * ↑two⁻¹ ^ 2 * 2 - B ^ 2 * ↑a⁻¹ * ↑two⁻¹
        + B ^ 2 * ↑a⁻¹ * ↑two⁻¹ * (2 - 2 * ↑two⁻¹)) * ht

/-- `(u X)² (u² t)⁻¹ = X² t⁻¹`: the factor `h`, and the scale of the one-form, cancel. -/
theorem square_over_square (X : R) (u t : Rˣ) :
    ((u : R) * X) ^ 2 * ↑((u ^ 2 * t)⁻¹) = X ^ 2 * ↑t⁻¹ := by
  have hu : (u : R) * ↑u⁻¹ = 1 := u.mul_inv
  rw [mul_inv_rev, Units.val_mul, ← inv_pow, Units.val_pow_eq_pow_val]
  linear_combination (X ^ 2 * ↑t⁻¹ * ((u : R) * ↑u⁻¹ + 1)) * hu

/-- Three generations of `1 ⊕ 10 ⊕ 5̄`, as (multiplicity, `3Q`) per generation:
`Q_L` up (3, 2), `Q_L` down (3, −1), `u^c` (3, −2), `e^c` (1, 3), `d^c` (3, 1),
`ν` (1, 0), `e` (1, −3). -/
def gen : List (ℤ × ℤ) := [(3, 2), (3, -1), (3, -2), (1, 3), (3, 1), (1, 0), (1, -3)]

theorem sm_charge_sums :
    3 * (gen.map (fun p => p.1 * p.2)).sum = 0 ∧
    3 * (gen.map (fun p => p.1 * p.2 ^ 2)).sum = 144 := by
  decide

end QOU.BraidsAndKnots.TwistedActionContactTerm
