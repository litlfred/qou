import Mathlib.RingTheory.LocalRing.MaximalIdeal.Basic
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic

/-!
# Bring's curve: exact zero profiles of holomorphic differentials (N12 / O1, round 2)

Probe file (branch `claude/n12-bring-differentials-exact-2026-12-18`, no content block).
Bring's curve `C : p₁ = p₂ = p₃ = 0` in `ℙ⁴` (`p_m = Σ x_kᵐ`) is canonical of genus 4, so a
holomorphic differential is a linear form and its divisor is a hyperplane section (degree 6).
This file formalises the finite, ring-level facts behind three exact results; the geometric
inputs that are not formalised are named in each section.

* **A. `C₅`-eigenforms.** With `x_k = Σ_b u_b ζ^{bk}`, Bring's curve is
  `G₂ = u₁u₄ + u₂u₃ = 0`, `G₃ = u₁²u₃ + u₁u₂² + u₂u₄² + u₃²u₄ = 0` (`u_model_p1/p2/p3`,
  over any commutative ring with `Φ₅(ζ) = 0`), the eigenform `ω_j` is `5 u_j`
  (`u_model_omega1..4`) and the fixed point `P_a` is the coordinate point `e_a`.
  Near `e₁` the curve forces `u₃ = -u₂²·w`, `u₄ = u₂³·w` with `w` a unit of the local ring
  (`local_orders_at_e1`), so `ord u₁, u₂, u₃, u₄ = 0, 1, 2, 3`; the multiplicative
  automorphisms `u_b ↦ u_{2b}` (`mult_automorphism_G2/G3`) carry this to every `P_a`.
  Independently, residues mod 5 plus `deg K = 6` pin the orders
  (`c5_eigen_orders_exact`): `ord_{P_a} ω_j = (j·a⁻¹ mod 5) - 1`.
* **B. Weierstrass points.** The τ = (12)-fixed points are `W = (1,1,b,c,d)` with `b, c, d` the
  roots of `t³ + 2t² + 3t + 4` (`W_on_C_p1/p2/p3`); the osculating plane `H_W = 2W - W²`
  passes through `W` (`H_W_through_W`) and through none of the other five τ-fixed points
  (`H_W_ne_at_*`, ring certificates, any commutative ring of characteristic 0). Counting:
  `three_even_orders_reach_four`, `weight_one_sequence`, `weight_pigeonhole`,
  `distinct_profile_of_no_four`.
  Not formalised: contact order 4 of `H_W` at `W` (exact series, probe B), the Plücker total
  weight `g³ - g = 60` (Farkas–Kra III.5.10), smoothness (probe B, Singular).
* **C. Completeness** (computer algebra, probe C) is not formalised; it is recorded only in
  the docstring of `section C`.

Ring-first, integer coefficients only (no fractions), Mathlib only, no `sorry`, no axiom.
-/

namespace QOU.StandardModel.EWBringDifferentialsExact

open Finset

/-! ## A. The `C₅`-eigendifferentials -/

/-- Bring, u-model: `Σ x_k = 0` for `x_k = Σ_b u_b ζ^{bk}`. -/
theorem u_model_p1 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    (u1 + u2 + u3 + u4) + (u1*z + u2*z^2 + u3*z^3 + u4*z^4) + (u1*z^2 + u2*z^4 + u3*z + u4*z^3) + (u1*z^3 + u2*z + u3*z^4 + u4*z^2) + (u1*z^4 + u2*z^3 + u3*z^2 + u4*z) = 0 := by
  linear_combination (u1 + u2 + u3 + u4) * hz

/-- Bring, u-model: `Σ x_k² = 10 G₂(u)`. -/
theorem u_model_p2 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    (u1 + u2 + u3 + u4)^2 + (u1*z + u2*z^2 + u3*z^3 + u4*z^4)^2 + (u1*z^2 + u2*z^4 + u3*z + u4*z^3)^2 + (u1*z^3 + u2*z + u3*z^4 + u4*z^2)^2 + (u1*z^4 + u2*z^3 + u3*z^2 + u4*z)^2 = 10 * (u1*u4 + u2*u3) := by
  linear_combination (u1^2*z^4 - u1^2*z^3 + u1^2*z^2 - u1^2*z + u1^2 + 2*u1*u2*z^3 - 2*u1*u2*z + 2*u1*u2 + 2*u1*u3*z^3 - 2*u1*u3*z + 2*u1*u3 + 8*u1*u4*z - 8*u1*u4 + u2^2*z^4 - u2^2*z^3 + u2^2*z^2 - u2^2*z + u2^2 + 8*u2*u3*z - 8*u2*u3 + 2*u2*u4*z^3 - 2*u2*u4*z + 2*u2*u4 + u3^2*z^4 - u3^2*z^3 + u3^2*z^2 - u3^2*z + u3^2 + 2*u3*u4*z^3 - 2*u3*u4*z + 2*u3*u4 + u4^2*z^4 - u4^2*z^3 + u4^2*z^2 - u4^2*z + u4^2) * hz

/-- Bring, u-model: `Σ x_k³ = 15 G₃(u)`. -/
theorem u_model_p3 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    (u1 + u2 + u3 + u4)^3 + (u1*z + u2*z^2 + u3*z^3 + u4*z^4)^3 + (u1*z^2 + u2*z^4 + u3*z + u4*z^3)^3 + (u1*z^3 + u2*z + u3*z^4 + u4*z^2)^3 + (u1*z^4 + u2*z^3 + u3*z^2 + u4*z)^3 = 15 * (u1^2*u3 + u1*u2^2 + u2*u4^2 + u3^2*u4) := by
  linear_combination (u1^3*z^8 - u1^3*z^7 + u1^3*z^5 - u1^3*z^4 + u1^3*z^3 - u1^3*z + u1^3 + 3*u1^2*u2*z^7 - 3*u1^2*u2*z^6 + 3*u1^2*u2*z^4 - 3*u1^2*u2*z + 3*u1^2*u2 + 6*u1^2*u3*z^6 - 6*u1^2*u3*z^5 + 12*u1^2*u3*z - 12*u1^2*u3 + 3*u1^2*u4*z^5 - 3*u1^2*u4*z + 3*u1^2*u4 + 6*u1*u2^2*z^6 - 6*u1*u2^2*z^5 + 12*u1*u2^2*z - 12*u1*u2^2 + 6*u1*u2*u3*z^5 - 6*u1*u2*u3*z + 6*u1*u2*u3 + 6*u1*u2*u4*z^5 - 6*u1*u2*u4*z + 6*u1*u2*u4 + 3*u1*u3^2*z^7 - 3*u1*u3^2*z^6 + 3*u1*u3^2*z^4 - 3*u1*u3^2*z + 3*u1*u3^2 + 6*u1*u3*u4*z^5 - 6*u1*u3*u4*z + 6*u1*u3*u4 + 3*u1*u4^2*z^5 - 3*u1*u4^2*z + 3*u1*u4^2 + u2^3*z^8 - u2^3*z^7 + u2^3*z^5 - u2^3*z^4 + u2^3*z^3 - u2^3*z + u2^3 + 3*u2^2*u3*z^5 - 3*u2^2*u3*z + 3*u2^2*u3 + 3*u2^2*u4*z^7 - 3*u2^2*u4*z^6 + 3*u2^2*u4*z^4 - 3*u2^2*u4*z + 3*u2^2*u4 + 3*u2*u3^2*z^5 - 3*u2*u3^2*z + 3*u2*u3^2 + 6*u2*u3*u4*z^5 - 6*u2*u3*u4*z + 6*u2*u3*u4 + 6*u2*u4^2*z^6 - 6*u2*u4^2*z^5 + 12*u2*u4^2*z - 12*u2*u4^2 + u3^3*z^8 - u3^3*z^7 + u3^3*z^5 - u3^3*z^4 + u3^3*z^3 - u3^3*z + u3^3 + 6*u3^2*u4*z^6 - 6*u3^2*u4*z^5 + 12*u3^2*u4*z - 12*u3^2*u4 + 3*u3*u4^2*z^7 - 3*u3*u4^2*z^6 + 3*u3*u4^2*z^4 - 3*u3*u4^2*z + 3*u3*u4^2 + u4^3*z^8 - u4^3*z^7 + u4^3*z^5 - u4^3*z^4 + u4^3*z^3 - u4^3*z + u4^3) * hz

/-- Bring, u-model: the eigenform `ω_1 = Σ_k ζ^(-1k) x_k` equals `5 u_1`. -/
theorem u_model_omega1 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    z^0 * (u1 + u2 + u3 + u4) + z^4 * (u1*z + u2*z^2 + u3*z^3 + u4*z^4) + z^3 * (u1*z^2 + u2*z^4 + u3*z + u4*z^3) + z^2 * (u1*z^3 + u2*z + u3*z^4 + u4*z^2) + z^1 * (u1*z^4 + u2*z^3 + u3*z^2 + u4*z) = 5 * u1 := by
  linear_combination (4*u1*z - 4*u1 + u2*z^3 - u2*z + u2 + u3*z^3 - u3*z + u3 + u4*z^4 - u4*z^3 + u4*z^2 - u4*z + u4) * hz

/-- Bring, u-model: the eigenform `ω_2 = Σ_k ζ^(-2k) x_k` equals `5 u_2`. -/
theorem u_model_omega2 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    z^0 * (u1 + u2 + u3 + u4) + z^3 * (u1*z + u2*z^2 + u3*z^3 + u4*z^4) + z^1 * (u1*z^2 + u2*z^4 + u3*z + u4*z^3) + z^4 * (u1*z^3 + u2*z + u3*z^4 + u4*z^2) + z^2 * (u1*z^4 + u2*z^3 + u3*z^2 + u4*z) = 5 * u2 := by
  linear_combination (u1*z^3 - u1*z + u1 + 4*u2*z - 4*u2 + u3*z^4 - u3*z^3 + u3*z^2 - u3*z + u3 + u4*z^3 - u4*z + u4) * hz

/-- Bring, u-model: the eigenform `ω_3 = Σ_k ζ^(-3k) x_k` equals `5 u_3`. -/
theorem u_model_omega3 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    z^0 * (u1 + u2 + u3 + u4) + z^2 * (u1*z + u2*z^2 + u3*z^3 + u4*z^4) + z^4 * (u1*z^2 + u2*z^4 + u3*z + u4*z^3) + z^1 * (u1*z^3 + u2*z + u3*z^4 + u4*z^2) + z^3 * (u1*z^4 + u2*z^3 + u3*z^2 + u4*z) = 5 * u3 := by
  linear_combination (u1*z^3 - u1*z + u1 + u2*z^4 - u2*z^3 + u2*z^2 - u2*z + u2 + 4*u3*z - 4*u3 + u4*z^3 - u4*z + u4) * hz

/-- Bring, u-model: the eigenform `ω_4 = Σ_k ζ^(-4k) x_k` equals `5 u_4`. -/
theorem u_model_omega4 {R : Type*} [CommRing R] (z u1 u2 u3 u4 : R)
    (hz : z^4 + z^3 + z^2 + z + 1 = 0) :
    z^0 * (u1 + u2 + u3 + u4) + z^1 * (u1*z + u2*z^2 + u3*z^3 + u4*z^4) + z^2 * (u1*z^2 + u2*z^4 + u3*z + u4*z^3) + z^3 * (u1*z^3 + u2*z + u3*z^4 + u4*z^2) + z^4 * (u1*z^4 + u2*z^3 + u3*z^2 + u4*z) = 5 * u4 := by
  linear_combination (u1*z^4 - u1*z^3 + u1*z^2 - u1*z + u1 + u2*z^3 - u2*z + u2 + u3*z^3 - u3*z + u3 + 4*u4*z - 4*u4) * hz


/-- The multiplicative automorphism `u_b ↦ u_{2b}` of `(ℤ/5)ˣ` (generator) preserves `G₂`. -/
theorem mult_automorphism_G2 {R : Type*} [CommRing R] (u1 u2 u3 u4 : R) :
    u3 * u2 + u1 * u4 = u1 * u4 + u2 * u3 := by ring

/-- ... and `G₃`: substituting `(u₁,u₂,u₃,u₄) ↦ (u₃,u₁,u₄,u₂)`. -/
theorem mult_automorphism_G3 {R : Type*} [CommRing R] (u1 u2 u3 u4 : R) :
    u3^2 * u4 + u3 * u1^2 + u1 * u2^2 + u4^2 * u2 =
      u1^2 * u3 + u1 * u2^2 + u2 * u4^2 + u3^2 * u4 := by ring

/-- **Exact local orders at `P₁ = e₁`.** In the local ring `A` of the curve at `e₁`
(chart `u₁ = 1`), if `u₂, u₃` vanish at the point then `u₃ = -u₂² w` and `u₄ = u₂³ w`
for a unit `w`. With `u₂` a local parameter this is `ord u₃ = 2`, `ord u₄ = 3`. -/
theorem local_orders_at_e1 {A : Type*} [CommRing A] [IsLocalRing A] (u2 u3 u4 : A)
    (h2 : u4 + u2 * u3 = 0) (h3 : u3 + u2^2 + u2 * u4^2 + u3^2 * u4 = 0)
    (hm2 : u2 ∈ IsLocalRing.maximalIdeal A) (hm3 : u3 ∈ IsLocalRing.maximalIdeal A) :
    ∃ w : Aˣ, u3 = -(u2^2) * w ∧ u4 = u2^3 * w := by
  set s := u2^3 * u3 - u2 * u3^2 with hs_def
  have hs : s ∈ IsLocalRing.maximalIdeal A :=
    Ideal.sub_mem _ (Ideal.mul_mem_left _ _ hm3) (Ideal.mul_mem_right _ _ hm2)
  have hu : IsUnit (1 + s) := by
    by_contra hnu
    have h1 : 1 + s ∈ IsLocalRing.maximalIdeal A := (IsLocalRing.mem_maximalIdeal _).2 hnu
    have : (1 : A) ∈ IsLocalRing.maximalIdeal A := by
      have := Ideal.sub_mem _ h1 hs
      rwa [add_sub_cancel_right] at this
    exact (IsLocalRing.maximalIdeal.isMaximal A).ne_top ((Ideal.eq_top_iff_one _).2 this)
  have hrel : u3 * (1 + s) = -(u2^2) := by
    rw [hs_def]; linear_combination h3 + (-(u2 * u4) + u2^2 * u3 - u3^2) * h2
  refine ⟨hu.unit⁻¹, ?_, ?_⟩
  · calc u3 = u3 * (1 + s) * ↑hu.unit⁻¹ := by
          rw [mul_assoc, IsUnit.mul_val_inv, mul_one]
      _ = -(u2^2) * ↑hu.unit⁻¹ := by rw [hrel]
  · have hu3 : u3 = -(u2^2) * ↑hu.unit⁻¹ := by
      calc u3 = u3 * (1 + s) * ↑hu.unit⁻¹ := by
            rw [mul_assoc, IsUnit.mul_val_inv, mul_one]
        _ = -(u2^2) * ↑hu.unit⁻¹ := by rw [hrel]
    calc u4 = -(u2 * u3) := by linear_combination h2
      _ = u2^3 * ↑hu.unit⁻¹ := by rw [hu3]; ring

/-- **Residues plus degree pin the orders.** If `n_i ≡ r_i (mod 5)` with `r_i < 5` and
`Σ n_i ≤ Σ r_i`, then `n_i = r_i`. -/
theorem orders_eq_residues {ι : Type*} (s : Finset ι) (n r : ι → ℕ)
    (hr : ∀ i ∈ s, r i < 5) (hmod : ∀ i ∈ s, n i % 5 = r i % 5)
    (hsum : ∑ i ∈ s, n i ≤ ∑ i ∈ s, r i) : ∀ i ∈ s, n i = r i := by
  have hle : ∀ i ∈ s, r i ≤ n i := by
    intro i hi
    have h1 := hmod i hi
    rw [Nat.mod_eq_of_lt (hr i hi)] at h1
    rw [← h1]; exact Nat.mod_le _ _
  have heq : ∑ i ∈ s, r i = ∑ i ∈ s, n i := le_antisymm (sum_le_sum hle) hsum
  have := (Finset.sum_eq_sum_iff_of_le hle).1 heq
  intro i hi; exact (this i hi).symm

theorem c5_residue_pos : ∀ j ∈ Icc 1 4, ∀ a ∈ Icc 1 4, 1 ≤ j * a ^ 3 % 5 := by decide

theorem c5_residue_sum : ∀ j ∈ Icc 1 4, ∑ a ∈ Icc 1 4, (j * a ^ 3 % 5 - 1) = 6 := by decide

/-- **(A), the arithmetic half.** The tangent multiplier of the 5-cycle at `P_a` is `ζ^a` and
`ω_j/ω_a` has eigenvalue `ζ^{j-a}`, so `ζ^{a·n} = ζ^{j-a}` for `n = ord_{P_a} ω_j`, i.e.
`(n + 1) ≡ j·a⁻¹ = j·a³ (mod 5)`. With `Σ_a n_a ≤ deg K = 6` this forces
`n_a = (j·a³ mod 5) - 1` exactly, and the divisor of `ω_j` lies on the four fixed points. -/
theorem c5_eigen_orders_exact : ∀ j ∈ Icc 1 4, ∀ n : ℕ → ℕ,
    (∀ a ∈ Icc 1 4, (n a + 1) % 5 = j * a ^ 3 % 5) → (∑ a ∈ Icc 1 4, n a ≤ 6) →
    ∀ a ∈ Icc 1 4, n a = j * a ^ 3 % 5 - 1 := by
  intro j hj n hn hs
  apply orders_eq_residues (Icc 1 4) n (fun a => j * a ^ 3 % 5 - 1)
  · intro a _; have := Nat.mod_lt (j * a ^ 3) (by norm_num : 5 > 0)
    show j * a ^ 3 % 5 - 1 < 5; omega
  · intro a ha
    have h1 := hn a ha
    have h2 := c5_residue_pos j hj a ha
    have h3 := Nat.mod_lt (j * a ^ 3) (by norm_num : 5 > 0)
    show n a % 5 = (j * a ^ 3 % 5 - 1) % 5
    omega
  · simpa [c5_residue_sum j hj] using hs

/-! ## B. Weierstrass points and the osculating plane `H_W` -/

/-- `W = (1,1,b,c,d)` lies on `p₁ = 0`. -/
theorem W_on_C_p1 {R : Type*} [CommRing R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + b + c + d = 0 := by
  subst hd
  linear_combination (0) * hc + (0) * hb

/-- `W` lies on `p₂ = 0`. -/
theorem W_on_C_p2 {R : Type*} [CommRing R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + b^2 + c^2 + d^2 = 0 := by
  subst hd
  linear_combination (2) * hc + (0) * hb

/-- `W` lies on `p₃ = 0`. -/
theorem W_on_C_p3 {R : Type*} [CommRing R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + b^3 + c^3 + d^3 = 0 := by
  subst hd
  linear_combination (-3*b - 6) * hc + (3) * hb

/-- The plane `H_W = 2W - W²` passes through `W`. -/
theorem H_W_through_W {R : Type*} [CommRing R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    (2-1)*1 + (2-1)*1 + (2*b-b^2)*b + (2*c-c^2)*c + (2*d-d^2)*d = 0 := by
  subst hd
  linear_combination (3*b + 10) * hc + (-3) * hb

/-- `H_W` does not pass through the τ-fixed point `(1,1,b,d,c)` (certificate: `320 = A·V + B·f(b) + C·q(b,c)`). -/
theorem H_W_ne_at_bdc {R : Type*} [CommRing R] [CharZero R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + (2*b-b^2)*b + (2*c-c^2)*d + (2*d-d^2)*c ≠ 0 := by
  intro h
  subst hd
  have h320 : (320 : R) = 0 := by
    linear_combination (b^2 - 10*b - 5) * h + (105 - 10*b) * hb + (b^3 - 4*b^2 - 65*b - 30) * hc
  norm_num at h320

/-- `H_W` does not pass through the τ-fixed point `(1,1,c,b,d)` (certificate: `320 = A·V + B·f(b) + C·q(b,c)`). -/
theorem H_W_ne_at_cbd {R : Type*} [CommRing R] [CharZero R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + (2*b-b^2)*c + (2*c-c^2)*b + (2*d-d^2)*d ≠ 0 := by
  intro h
  subst hd
  have h320 : (320 : R) = 0 := by
    linear_combination (b^2 + 2*b*c + 14*b + c^2 + 14*c + 19) * h + (10*b + 10*c + 125) * hb + (-b^3 - 3*b^2*c - 30*b^2 - 3*b*c^2 - 50*b*c - 233*b - c^3 - 20*c^2 - 108*c - 174) * hc
  norm_num at h320

/-- `H_W` does not pass through the τ-fixed point `(1,1,c,d,b)` (certificate: `600 = A·V + B·f(b) + C·q(b,c)`). -/
theorem H_W_ne_at_cdb {R : Type*} [CommRing R] [CharZero R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + (2*b-b^2)*c + (2*c-c^2)*d + (2*d-d^2)*b ≠ 0 := by
  intro h
  subst hd
  have h600 : (600 : R) = 0 := by
    linear_combination (-2*b^4*c - 2*b^4 - 10*b^3*c - 11*b^3 + 6*b^2*c - 4*b^2 + 6*b*c - 21*b - 12) * h + (-6*b^3*c^2 - 10*b^3*c - 4*b^3 - 26*b^2*c^2 - 43*b^2*c - 16*b^2 + 42*b*c^2 + 72*b*c + 81*b + 30*c^2 + 51*c + 264) * hb + (-2*b^5*c - 2*b^5 + 2*b^4*c^2 - 12*b^4*c - 15*b^4 + 10*b^3*c^2 - 3*b^3*c - 26*b^3 - 6*b^2*c^2 + 22*b^2*c - 69*b^2 - 6*b*c^2 + 33*b*c - 294*b + 12*c - 144) * hc
  norm_num at h600

/-- `H_W` does not pass through the τ-fixed point `(1,1,d,b,c)` (certificate: `600 = A·V + B·f(b) + C·q(b,c)`). -/
theorem H_W_ne_at_dbc {R : Type*} [CommRing R] [CharZero R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + (2*b-b^2)*d + (2*c-c^2)*b + (2*d-d^2)*c ≠ 0 := by
  intro h
  subst hd
  have h600 : (600 : R) = 0 := by
    linear_combination (2*b^4*c - 4*b^4 + 10*b^3*c - 33*b^3 - 6*b^2*c - 78*b^2 - 6*b*c - 99*b - 36) * h + (-6*b^4*c + 12*b^4 - 6*b^3*c^2 - 22*b^3*c + 107*b^3 - 26*b^2*c^2 + 95*b^2*c + 288*b^2 + 42*b*c^2 + 216*b*c + 402*b + 30*c^2 + 87*c + 366) * hb + (4*b^5*c - 8*b^5 + 2*b^4*c^2 + 24*b^4*c - 82*b^4 + 10*b^3*c^2 - 5*b^3*c - 288*b^3 - 6*b^2*c^2 - 114*b^2*c - 550*b^2 - 6*b*c^2 - 123*b*c - 708*b - 36*c - 264) * hc
  norm_num at h600

/-- `H_W` does not pass through the τ-fixed point `(1,1,d,c,b)` (certificate: `320 = A·V + B·f(b) + C·q(b,c)`). -/
theorem H_W_ne_at_dcb {R : Type*} [CommRing R] [CharZero R] (b c d : R) (hb : b^3 + 2*b^2 + 3*b + 4 = 0) (hc : c^2 + (b + 2)*c + b^2 + 2*b + 3 = 0)
    (hd : d = -2 - b - c) :
    1 + 1 + (2*b-b^2)*d + (2*c-c^2)*c + (2*d-d^2)*b ≠ 0 := by
  intro h
  subst hd
  have h320 : (320 : R) = 0 := by
    linear_combination (c^2 - 10*c - 5) * h + (105 - 10*c) * hb + (10*b*c - 105*b + c^3 - 14*c^2 + 40*c - 30) * hc
  norm_num at h320

/-- At a τ-fixed point the τ-invariant forms (a 3-dimensional space) have even orders,
pairwise distinct in an adapted basis: three distinct even orders include one `≥ 4`.
So every τ-fixed point is a Weierstrass point. -/
theorem three_even_orders_reach_four (S : Finset ℕ) (hS : S.card = 3)
    (hev : ∀ x ∈ S, Even x) : ∃ x ∈ S, 4 ≤ x := by
  by_contra h
  push_neg at h
  have hsub : S ⊆ {0, 2} := by
    intro x hx
    have h4 := h x hx
    obtain ⟨k, hk⟩ := hev x hx
    simp only [mem_insert, mem_singleton]
    omega
  have := card_le_card hsub
  rw [hS] at this
  exact absurd this (by decide)

/-- Gap sequences of genus 4 (orders `≤ 6 = deg K`): weight `Σ (a_i - i) = 0` is only
`{0,1,2,3}` and weight 1 is only `{0,1,2,4}`. -/
theorem weight_one_sequence :
    ∀ S ∈ (range 7).powerset, S.card = 4 →
      (∑ x ∈ S, x = 6 → S = {0, 1, 2, 3}) ∧ (∑ x ∈ S, x = 7 → S = {0, 1, 2, 4}) := by
  decide +kernel

/-- **Weight pigeonhole.** If the total Weierstrass weight over a set `t` of points is
`card s` (here `g³ - g = 60`) and each of the points of `s ⊆ t` (the 60 τ-fixed points) has
weight `≥ 1`, then each has weight exactly 1 and every other point has weight 0. -/
theorem weight_pigeonhole {ι : Type*} [DecidableEq ι] (s t : Finset ι) (w : ι → ℕ)
    (hst : s ⊆ t) (h1 : ∀ i ∈ s, 1 ≤ w i) (htot : ∑ i ∈ t, w i = s.card) :
    (∀ i ∈ s, w i = 1) ∧ (∀ i ∈ t \ s, w i = 0) := by
  have hsplit : ∑ i ∈ t, w i = ∑ i ∈ s, w i + ∑ i ∈ t \ s, w i := by
    rw [← sum_sdiff hst]; ring
  have hge : s.card ≤ ∑ i ∈ s, w i := by
    have := sum_le_sum h1; simpa using this
  have hs_eq : ∑ i ∈ s, w i = s.card := by omega
  have hrest : ∑ i ∈ t \ s, w i = 0 := by omega
  refine ⟨?_, fun i hi => (sum_eq_zero_iff.1 hrest) i hi⟩
  have hcard : ∑ i ∈ s, (1 : ℕ) = ∑ i ∈ s, w i := by simpa using hs_eq.symm
  intro i hi
  exact ((sum_eq_sum_iff_of_le h1).1 hcard i hi).symm

/-- **(B) ⇒ distinct-order profile.** Every contact order is `≤ 4` (weights `≤ 1`), and an
order-4 zero only occurs as `4W + Q + τQ` (residual reduced, `H_W_ne_at_*`), never with
pairwise distinct orders. So a canonical divisor of Bring with pairwise distinct orders has
orders exactly `{1,2,3}`. -/
theorem distinct_profile_of_no_four :
    ∀ S ∈ (Icc 1 4).powerset, ∑ x ∈ S, x = 6 → 4 ∉ S → S = {1, 2, 3} := by
  decide

/-! ## C. Completeness (not formalised)

Probe C (`computations/probes/n12_bring_exact/bring_123_completeness.py`, msolve over `ℚ`):
the ordered pairs `(R, Q)`, `R ≠ Q`, whose osculating plane at `R` is tangent at `Q` form a
reduced-count set of 174 points; 150 of them have the same osculating plane at `Q`
(profile `{3,3}`, 75 planes), and the other 24 are the `C₅`-eigenforms. Hence the
`{1,2,3}` canonical divisors of Bring are exactly the 24 `C₅`-eigendifferentials. -/

theorem completeness_count_arithmetic : 174 = 24 + 2 * 75 ∧ 24 = 6 * 4 := by norm_num

end QOU.StandardModel.EWBringDifferentialsExact
