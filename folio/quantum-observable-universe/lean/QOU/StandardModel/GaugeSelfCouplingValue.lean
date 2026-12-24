import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Set
import QOU.StandardModel.GaugeSelfCouplingBracket

/-!
# One number carries every three-strand gauge self-coupling (Reading B)

Beans `qou-cr2v` (W W γ, W W Z), `qou-v1me` (W W W W), `qou-5e3y` (g g g g on three strands).

`GaugeSelfCouplingBracket` reduces the bracket couplings of single-pair gauge words to brackets of the
two crossings `s = σ₀`, `t = σ₁`, and leaves the remaining factor `τ (V * [s, t])`, `V = s t⁻¹`, as a
computed value in the two-dimensional block. This file proves the value, for **every** cyclic linear
trace `τ` on the three-strand Hecke relations over a commutative ring, with no representation:

    τ (V * [s, t]) = Θ,    Θ = τ (s t) - h τ (s) - τ (1),    h = q - q⁻¹.

The other three-strand couplings are multiples of the same `Θ`:

* `wwgamma_value`: `τ (V * [s⁴, t⁴]) = f₄² Θ`;
* `comm_sq_trace`, `wwww_value`: `τ ([s, t]²) = 2 Θ` and `τ ([sᵐ, tⁿ]²) = 2 (f_m f_n)² Θ`, so the
  quartics W W W W (`m = n = 4`) and g g g g (`m = n = 2`) are `2 f₄⁴ Θ` and `2 f₂⁴ Θ`;
* `wwz_sandwich_value`: with the W's taken as the chirality sandwiches `E = Π_L t⁴ Π_R`,
  `F = Π_R t⁴ Π_L` and `Z = s⁶`, `τ (Z * [E, F]) = - f₆ f₄² (q + q⁻¹)³ Θ`.

Why one number suffices: the commutator ideal of the three-strand algebra is its two-dimensional
block, and on that block a cyclic trace is fixed by one scalar. As a linear form in
`(τ (1), τ (s), τ (s t))`, `Θ` is the one that vanishes on both one-dimensional characters.

Two readings of `Θ`:

* `theta_block`: for the character of the two-dimensional block, `Θ = -(h² + 3) = -(q² + 1 + q⁻²)`;
* `theta_markov`: for a Markov trace with parameter `z`, `Θ = (z - q)(z + q⁻¹)`, so over a domain the
  couplings vanish exactly when `z` is one of the two eigenvalues of a crossing
  (`theta_markov_eq_zero_iff`).

The particle–word assignments and Reading B itself (a gauge word acts by its bracket) are readings,
as in `GaugeSelfCouplingBracket`; nothing here derives them. No measured value enters.
-/

namespace QOU.StandardModel.GaugeSelfCouplingBracket

section Value

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The trace number `Θ = τ (s t) - h τ (s) - τ (1)`. -/
def theta (τ : A → R) (h : R) (s t : A) : R := τ (s * t) - h * τ s - τ 1

variable (h : R) (s t : A) (hs : s * s = h • s + 1) (ht : t * t = h • t + 1)
  (hb : t * (s * t) = s * (t * s))

include hs ht hb

/-- Reduction of `V * [s, t]`, `V = s (t - h)`, to the standard basis. -/
theorem photon_mul_comm :
    s * (t - h • (1 : A)) * (s * t - t * s)
      = h • (s * (t * s)) + t * s - (h * h) • (s * t) - h • s - h • t - 1 := by
  have hs' : ∀ x : A, s * (s * x) = h • (s * x) + x := fun x => by
    rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  have ht' : ∀ x : A, t * (t * x) = h • (t * x) + x := fun x => by
    rw [← mul_assoc, ht, add_mul, smul_mul_assoc, one_mul]
  simp only [mul_add, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc, mul_one,
    smul_add, smul_smul, hs, hs', ht', hb]
  module

/-- **The square of the generator bracket** is `s t + t s - h s - h t - 2`. -/
theorem comm_sq :
    (s * t - t * s) * (s * t - t * s) = s * t + t * s - h • s - h • t - (2 : R) • (1 : A) := by
  have hs' : ∀ x : A, s * (s * x) = h • (s * x) + x := fun x => by
    rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  have ht' : ∀ x : A, t * (t * x) = h • (t * x) + x := fun x => by
    rw [← mul_assoc, ht, add_mul, smul_mul_assoc, one_mul]
  have hb' : ∀ x : A, t * (s * (t * x)) = s * (t * (s * x)) := fun x => by
    have := congrArg (· * x) hb
    simpa only [mul_assoc] using this
  simp only [mul_add, mul_sub, sub_mul, mul_smul_comm, mul_assoc, mul_one,
    hs, hs', ht, ht', hb, hb']
  module

variable (τ : A → R) (hadd : ∀ x y : A, τ (x + y) = τ x + τ y)
  (hsmul : ∀ (c : R) (x : A), τ (c • x) = c * τ x) (hτ : ∀ x y : A, τ (x * y) = τ (y * x))

include hadd hsmul hτ

omit ht hb in
/-- `τ (s t s) = h τ (s t) + τ (t)`. -/
theorem trace_word : τ (s * (t * s)) = h * τ (s * t) + τ t := by
  rw [hτ, mul_assoc, hs, mul_add, mul_smul_comm, mul_one, hadd, hsmul, hτ t s]

/-- The two crossings have the same trace. -/
theorem trace_crossing : τ s = τ t := by
  have e1 := trace_word h s t hs τ hadd hsmul hτ
  have e2 := trace_word h t s ht τ hadd hsmul hτ
  rw [hb, hτ t s] at e2
  linear_combination e1 - e2

/-- **The generator triple.** `τ (V * [s, t]) = Θ` for every cyclic trace. -/
theorem generator_triple :
    τ (s * (t - h • (1 : A)) * (s * t - t * s)) = theta τ h s t := by
  have e1 := trace_word h s t hs τ hadd hsmul hτ
  have e2 := hτ t s
  have hneg : ∀ x y : A, τ (x - y) = τ x - τ y := fun x y => by
    have := hadd (x - y) y
    rw [sub_add_cancel] at this
    linear_combination -this
  rw [photon_mul_comm h s t hs ht hb, theta]
  simp only [hneg, hadd, hsmul]
  linear_combination h * e1 + e2

/-- **W W γ in closed form**: `τ (V * [s⁴, t⁴]) = f₄² Θ`. -/
theorem wwgamma_value :
    τ (s * (t - h • (1 : A)) * (s ^ 4 * t ^ 4 - t ^ 4 * s ^ 4))
      = (coeffF h 4 * coeffF h 4) * theta τ h s t := by
  rw [wwgamma_reduces τ hsmul h s t _ hs ht,
    generator_triple h s t hs ht hb τ hadd hsmul hτ]

/-- `τ ([s, t]²) = 2 Θ`. -/
theorem comm_sq_trace : τ ((s * t - t * s) * (s * t - t * s)) = 2 * theta τ h s t := by
  have e2 := hτ t s
  have e3 := trace_crossing h s t hs ht hb τ hadd hsmul hτ
  have hneg : ∀ x y : A, τ (x - y) = τ x - τ y := fun x y => by
    have := hadd (x - y) y
    rw [sub_add_cancel] at this
    linear_combination -this
  rw [comm_sq h s t hs ht hb, theta]
  simp only [hneg, hadd, hsmul]
  linear_combination e2 + h * e3

/-- **Quartics of single-pair words**: `τ ([sᵐ⁺¹, tⁿ⁺¹]²) = 2 (f_{m+1} f_{n+1})² Θ`.
`m = n = 3` is W W W W, `m = n = 1` is g g g g on three strands. -/
theorem wwww_value (m n : ℕ) :
    τ ((s ^ (m + 1) * t ^ (n + 1) - t ^ (n + 1) * s ^ (m + 1))
        * (s ^ (m + 1) * t ^ (n + 1) - t ^ (n + 1) * s ^ (m + 1)))
      = 2 * (coeffF h (m + 1) * coeffF h (n + 1)) ^ 2 * theta τ h s t := by
  rw [bracket_pow h s t hs ht m n, smul_mul_assoc, mul_smul_comm, hsmul, hsmul,
    comm_sq_trace h s t hs ht hb τ hadd hsmul hτ]
  ring

end Value

section SandwichValue

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
  (q qi : R) (hqq : q * qi = 1) (s t : A) (hs : s * s = (q - qi) • s + 1)
  (ht : t * t = (q - qi) • t + 1) (hb : t * (s * t) = s * (t * s))
  (τ : A → R) (hadd : ∀ x y : A, τ (x + y) = τ x + τ y)
  (hsmul : ∀ (c : R) (x : A), τ (c • x) = c * τ x) (hτ : ∀ x y : A, τ (x * y) = τ (y * x))

include hqq hs

theorem piL_sq : piL qi s * piL qi s = (q + qi) • piL qi s := by
  have h1 := s_mul_piL q qi hqq s hs
  calc piL qi s * piL qi s = s * piL qi s + qi • piL qi s := by
        conv_lhs => rw [show piL qi s = s + qi • (1 : A) from rfl]
        rw [add_mul, smul_mul_assoc, one_mul]; rfl
    _ = _ := by rw [h1]; module

theorem piR_sq : piR q s * piR q s = (q + qi) • piR q s := by
  have h1 := piR_mul_s q qi hqq s hs
  calc piR q s * piR q s = q • piR q s - piR q s * s := by
        conv_lhs => rw [show piR q s = q • (1 : A) - s from rfl]
        rw [mul_sub, mul_smul_comm, mul_one]; rfl
    _ = _ := by rw [h1]; module

include ht hb hadd hsmul hτ

/-- `τ (Π_L t Π_R t) = -Θ`. -/
theorem trace_piL_piR :
    τ (piL qi s * t * piR q s * t) = -theta τ (q - qi) s t := by
  have hs' : ∀ x : A, s * (s * x) = (q - qi) • (s * x) + x := fun x => by
    rw [← mul_assoc, hs, add_mul, smul_mul_assoc, one_mul]
  have hneg : ∀ x y : A, τ (x - y) = τ x - τ y := fun x y => by
    have := hadd (x - y) y
    rw [sub_add_cancel] at this
    linear_combination -this
  have key : piL qi s * t * piR q s * t
      = (q * (q - qi)) • (s * t) + q • s - (q - qi) • (s * (t * s)) - t * s
        + (q * qi * (q - qi)) • t + (q * qi) • (1 : A) - qi • (s * (t * s)) := by
    simp only [piL, piR, add_mul, mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, mul_assoc,
      mul_one, one_mul, ht, hb, hs', mul_add, smul_add, smul_smul]
    module
  have e1 := trace_word (q - qi) s t hs τ hadd hsmul hτ
  have e2 := hτ t s
  have e3 := trace_crossing (q - qi) s t hs ht hb τ hadd hsmul hτ
  rw [key, theta]
  simp only [hneg, hadd, hsmul]
  linear_combination -q * e1 - e2 + qi * e3 + ((q - qi) * τ t + τ 1) * hqq

/-- **W W Z on chirality sandwiches.** With `E = Π_L t⁴ Π_R`, `F = Π_R t⁴ Π_L`,
`τ (s⁶ * [E, F]) = -f₆ f₄² (q + q⁻¹)³ Θ`. -/
theorem wwz_sandwich_value :
    τ (s ^ 6 * ((piL qi s * t ^ 4 * piR q s) * (piR q s * t ^ 4 * piL qi s)
        - (piR q s * t ^ 4 * piL qi s) * (piL qi s * t ^ 4 * piR q s)))
      = -(coeffF (q - qi) 6 * coeffF (q - qi) 4 ^ 2 * (q + qi) ^ 3) * theta τ (q - qi) s t := by
  have hneg : ∀ x y : A, τ (x - y) = τ x - τ y := fun x y => by
    have := hadd (x - y) y
    rw [sub_add_cancel] at this
    linear_combination -this
  have hLR : piR q s * piL qi s = 0 := piR_mul_piL q qi hqq s hs
  -- a sandwich sees `t⁴` only through `f₄ t`, because `Π_L Π_R = 0`
  have hRL : piL qi s * piR q s = 0 := by
    have : piL qi s * piR q s = piR q s * piL qi s := by
      simp only [piL, piR, add_mul, mul_add, sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm,
        one_mul, mul_one]
      module
    rw [this, hLR]
  set c := coeffF (q - qi) 4 with hc
  have ht4 : t ^ 4 = c • t + algebraMap R A (coeffF (q - qi) 3) := pow_succ_eq (q - qi) t ht 3
  have hE : piL qi s * t ^ 4 * piR q s = c • (piL qi s * t * piR q s) := by
    rw [ht4, Algebra.algebraMap_eq_smul_one, mul_add, add_mul, mul_smul_comm, mul_smul_comm,
      mul_one, smul_mul_assoc, smul_mul_assoc, hRL, smul_zero, add_zero]
  have hF : piR q s * t ^ 4 * piL qi s = c • (piR q s * t * piL qi s) := by
    rw [ht4, Algebra.algebraMap_eq_smul_one, mul_add, add_mul, mul_smul_comm, mul_smul_comm,
      mul_one, smul_mul_assoc, smul_mul_assoc, hLR, smul_zero, add_zero]
  rw [hE, hF]
  set E := piL qi s * t * piR q s with hEd
  set G := piR q s * t * piL qi s with hGd
  -- the central part of `s⁶` drops out, and `[s, E] = (q + q⁻¹) E`
  have hs6 : s ^ 6 = coeffF (q - qi) 6 • s + algebraMap R A (coeffF (q - qi) 5) :=
    pow_succ_eq (q - qi) s hs 5
  have hEG : τ (E * G) = -(q + qi) ^ 2 * theta τ (q - qi) s t := by
    have e : E * G = (q + qi) • (piL qi s * t * piR q s * t * piL qi s) := by
      rw [hEd, hGd]
      calc _ = piL qi s * t * (piR q s * piR q s) * t * piL qi s := by simp only [mul_assoc]
        _ = _ := by rw [piR_sq q qi hqq s hs]; simp only [mul_smul_comm, smul_mul_assoc]
    rw [e, hsmul, hτ, ← mul_assoc, ← mul_assoc, ← mul_assoc, piL_sq q qi hqq s hs]
    simp only [smul_mul_assoc]
    rw [hsmul, trace_piL_piR q qi hqq s t hs ht hb τ hadd hsmul hτ]
    ring
  have hsE : s * E - E * s = (q + qi) • E := sandwich_ad q qi hqq s hs t
  have h1 : τ (s * (E * G - G * E)) = (q + qi) * τ (E * G) := by
    have e1 : τ (s * (G * E)) = τ (E * s * G) := by
      rw [← mul_assoc, hτ, ← mul_assoc]
    rw [mul_sub, hneg, e1, ← mul_assoc, ← hneg, ← sub_mul, hsE, smul_mul_assoc, hsmul]
  have h0 : τ (E * G - G * E) = 0 := by rw [hneg, hτ, sub_self]
  have hsm : c • E * c • G - c • G * c • E = (c * c) • (E * G - G * E) := by
    simp only [smul_mul_assoc, mul_smul_comm, smul_sub, smul_smul]
  rw [hsm, hs6, mul_smul_comm, hsmul, add_mul, hadd, smul_mul_assoc, hsmul,
    Algebra.algebraMap_eq_smul_one, smul_mul_assoc, one_mul, hsmul, h0, h1, hEG]
  ring

end SandwichValue

section Readings

variable {R : Type*} [CommRing R]

/-- **The two-dimensional block.** With `τ (1) = 2`, `τ (s) = h`, `τ (s t) = -1` (the character of the
block), `Θ = -(q² + 1 + q⁻²)`. -/
theorem theta_block {A : Type*} [Ring A] (τ : A → R) (q qi : R) (hqq : q * qi = 1) (s t : A)
    (h1 : τ 1 = 2) (hs : τ s = q - qi) (hst : τ (s * t) = -1) :
    theta τ (q - qi) s t = -(q ^ 2 + 1 + qi ^ 2) := by
  rw [theta, h1, hs, hst]
  linear_combination 2 * hqq

/-- **Markov traces.** With `τ (1) = 1`, `τ (s) = z`, `τ (s t) = z²`, `Θ = (z - q)(z + q⁻¹)`. -/
theorem theta_markov {A : Type*} [Ring A] (τ : A → R) (q qi z : R) (hqq : q * qi = 1) (s t : A)
    (h1 : τ 1 = 1) (hs : τ s = z) (hst : τ (s * t) = z ^ 2) :
    theta τ (q - qi) s t = (z - q) * (z + qi) := by
  rw [theta, h1, hs, hst]
  linear_combination hqq

/-- Over a domain, a Markov trace kills every three-strand self-coupling exactly when its parameter is
an eigenvalue of a crossing. -/
theorem theta_markov_eq_zero_iff [IsDomain R] {A : Type*} [Ring A] (τ : A → R) (q qi z : R)
    (hqq : q * qi = 1) (s t : A) (h1 : τ 1 = 1) (hs : τ s = z) (hst : τ (s * t) = z ^ 2) :
    theta τ (q - qi) s t = 0 ↔ z = q ∨ z = -qi := by
  rw [theta_markov τ q qi z hqq s t h1 hs hst, mul_eq_zero, sub_eq_zero, add_eq_zero_iff_eq_neg]

end Readings

end QOU.StandardModel.GaugeSelfCouplingBracket
