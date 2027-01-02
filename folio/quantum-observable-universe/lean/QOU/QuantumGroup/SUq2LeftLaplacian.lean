/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.QuantumGroup.PodlesFields

/-!
# No Weitzenböck identity with a left-linear Laplacian on quantum `SU(2)` (bean qou-vr0o)

`R` is a commutative ring and `q` a unit. Let `X₊ = raise` and `X₋ = lower` on `O_q(SU(2))`, and
let `E` be the algebra of constant endomorphisms of a free spinor module. A Dirac operator with
Clifford elements `c₊`, `c₋` has the second-order weight-zero part
`X₋X₊ · c₋c₊ + X₊X₋ · c₊c₋`. A Laplacian that contracts the two derivatives with a left-linear
metric has the second-order weight-zero part `g₁ X₋X₊ + g₂ X₊X₋`.

* `clifford_symbol`: if the two differ by a term of order zero, then
  `c₋c₊ + q² c₊c₋ = g₁ + q² g₂`.
* `no_left_laplacian`: if also `c₊² = 0`, then `(q² - 1) (g₁ + q² g₂)² = 0`. So for `q² - 1` not a
  zero divisor in a domain the horizontal Laplacian is zero.

Over a ring, with no division. No measured value appears.
-/

set_option autoImplicit false

namespace QOU.QuantumGroup.SUq2LeftLaplacian

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2
open QOU.QuantumGroup.PodlesStrongGrading QOU.QuantumGroup.PodlesSpinorModule
open QOU.QuantumGroup.PodlesSpinorDirac QOU.QuantumGroup.PodlesFields

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- On weight `0` the two orders of the fields are proportional: `X₊X₋ = q² X₋X₊`. -/
theorem raise_lower_zero {x : OqSU2 R q} (hx : x ∈ F q 0) :
    raise q (lower q x) = ((q ^ 2 : Rˣ) : R) • lower q (raise q x) := by
  have h := commutation q hx
  rw [cw_zero, zero_smul, sub_eq_zero] at h
  rw [← h, smul_smul, ← Units.val_mul]
  simp

theorem beta_gamma_mem : β q * γ q ∈ F (R := R) q 0 :=
  F_mul q (beta_mem q) (gamma_mem q) (by ring)

/-- `X₋X₊ (β γ)` has counit `q⁻¹`. -/
theorem counit_lower_raise_beta_gamma :
    counit q (lower q (raise q (β q * γ q))) = ((q⁻¹ : Rˣ) : R) := by
  rw [raise_mul q _ (gamma_mem (R := R) q), PodlesSpinorDirac.field_beta,
    PodlesSpinorDirac.field_gamma]
  simp only [one_smul, mul_zero, neg_zero, zero_smul, add_zero, map_smul]
  rw [lower_mul q _ (gamma_mem (R := R) q), PodlesSpinorDirac.field_alpha,
    PodlesSpinorDirac.field_gamma]
  simp [counit, diagCharAlgHom]

/-! The operators on spinors live in an `R`-algebra `D` that contains the functions through `i`
and the constant endomorphisms through `j`, with an evaluation `ev` at the counit. The case of
the page is `D = O_q(SU(2)) ⊗ E`. -/

variable {E D : Type*} [Ring E] [Algebra R E] [Ring D] [Algebra R D]

/-- **The Clifford relation that a left-linear Laplacian forces.** If the second-order
weight-zero part of the squared Dirac operator minus that of the Laplacian is multiplication by
an element `C`, then `c₋c₊ + q² c₊c₋ = g₁ + q² g₂`. -/
theorem clifford_symbol {i : OqSU2 R q →ₐ[R] D} {j : E →ₐ[R] D} {ev : D →ₐ[R] E}
    (hi : ∀ x, ev (i x) = counit q x • (1 : E)) (hj : ∀ s, ev (j s) = s)
    {a b : E} {g₁ g₂ : R} {C : D}
    (h : ∀ x ∈ F q 0,
      i (lower q (raise q x)) * j (b * a) + i (raise q (lower q x)) * j (a * b)
          - i (g₁ • lower q (raise q x) + g₂ • raise q (lower q x)) = i x * C) :
    b * a + ((q ^ 2 : Rˣ) : R) • (a * b) = (g₁ + ((q ^ 2 : Rˣ) : R) * g₂) • (1 : E) := by
  have hC : C = 0 := by
    have h1 := h 1 (by simpa [mono, wordWt] using mono_mem (R := R) q [])
    simpa [PodlesSpinorDirac.field_one] using h1.symm
  have h3 := congrArg ev (h _ (beta_gamma_mem q))
  rw [raise_lower_zero q (beta_gamma_mem q), hC, mul_zero] at h3
  simp only [map_sub, map_add, map_mul, hi, hj, map_smul, counit_lower_raise_beta_gamma,
    map_zero, smul_mul_assoc, one_mul] at h3
  have h4 := congrArg (fun y => (q : R) • y) h3
  have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := by simp
  simp only [smul_sub, smul_add, smul_smul, smul_zero, sub_eq_zero, ← add_smul] at h4
  have e1 : (q : R) * (((q ^ 2 : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)) = ((q ^ 2 : Rˣ) : R) := by
    linear_combination ((q ^ 2 : Rˣ) : R) * hq
  have e2 : (q : R) * (g₁ * ((q⁻¹ : Rˣ) : R) + g₂ * (((q ^ 2 : Rˣ) : R) * ((q⁻¹ : Rˣ) : R)))
      = g₁ + ((q ^ 2 : Rˣ) : R) * g₂ := by
    linear_combination (g₁ + ((q ^ 2 : Rˣ) : R) * g₂) * hq
  simpa only [hq, one_smul, e1, e2] using h4

/-- **No Weitzenböck identity with a left-linear Laplacian.** With `c₊² = 0`, an identity
`D² = Laplacian + (order zero)` forces `(q² - 1) (g₁ + q² g₂)² = 0`. -/
theorem no_left_laplacian {i : OqSU2 R q →ₐ[R] D} {j : E →ₐ[R] D} {ev : D →ₐ[R] E}
    (hi : ∀ x, ev (i x) = counit q x • (1 : E)) (hj : ∀ s, ev (j s) = s)
    {a b : E} (ha : a * a = 0) {g₁ g₂ : R} {C : D}
    (h : ∀ x ∈ F q 0,
      i (lower q (raise q x)) * j (b * a) + i (raise q (lower q x)) * j (a * b)
          - i (g₁ • lower q (raise q x) + g₂ • raise q (lower q x)) = i x * C) :
    ((((q ^ 2 : Rˣ) : R) - 1) * (g₁ + ((q ^ 2 : Rˣ) : R) * g₂) ^ 2) • (1 : E) = 0 := by
  have hs := clifford_symbol q hi hj h
  set t := ((q ^ 2 : Rˣ) : R)
  set κ := g₁ + t * g₂
  have h1 : a * b * a = κ • a := by
    have := congrArg (a * ·) hs
    simpa [mul_add, ← mul_assoc, ha] using this
  have h2 : t • (a * b * a) = κ • a := by
    have := congrArg (· * a) hs
    simpa [add_mul, mul_assoc, ha] using this
  have h3 : ((t - 1) * κ) • a = 0 := by
    rw [h1, smul_smul] at h2
    rw [sub_mul, sub_smul, h2, one_mul, sub_self]
  calc ((t - 1) * κ ^ 2) • (1 : E) = ((t - 1) * κ) • (κ • (1 : E)) := by
        rw [smul_smul]; congr 1; ring
    _ = b * (((t - 1) * κ) • a) + t • ((((t - 1) * κ) • a) * b) := by
        rw [← hs, smul_add, mul_smul_comm, smul_mul_assoc, smul_comm t]
    _ = 0 := by rw [h3]; simp

end QOU.QuantumGroup.SUq2LeftLaplacian
