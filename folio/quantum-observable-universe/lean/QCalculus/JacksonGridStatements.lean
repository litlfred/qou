/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.ThomaeJacksonCalculus
import QCalculus.QDifferenceOperator

/-!
# Jackson calculus on a geometric grid: the full statement

`jackson_calculus_geometric_grid` states every item of the page of the same name.
-/

set_option autoImplicit false

namespace QOU.MathlibInfra.ThomaeJacksonCalculus

open QOU.MathlibExt.QDifferenceOperator

/-- **Jackson calculus on a geometric grid.** (1) The three forms of the fundamental theorem.
(2) The backward sum is `r⁻¹` times the forward sum. (3) The product rules. (4) The numerator form,
which needs no unit, and its relation to the derivative. (5) There is no naive chain rule, neither
for the numerators nor for the derivative. -/
theorem jackson_calculus_geometric_grid {R : Type*} [CommRing R] :
    (∀ (r : Rˣ) (t₀ : R), IsUnit t₀ → IsUnit ((r : R) - 1) → ∀ (F : R → R) (N : ℕ),
      qIntegralFwd t₀ (r : R) N (qDerivFwd (r : R) F) = F (t₀ * (r : R) ^ N) - F t₀ ∧
      qIntegralBwd (r * t₀) r N (qDerivBwd r F) = F (t₀ * (r : R) ^ N) - F t₀ ∧
      qIntegralBwd t₀ r (N + 1) (qDerivBwd r F) = F (t₀ * (r : R) ^ N) - F (↑r⁻¹ * t₀)) ∧
    (∀ (r : Rˣ) (t₀ : R) (N : ℕ) (f : R → R),
      qIntegralBwd t₀ r N f = ↑r⁻¹ * qIntegralFwd t₀ (r : R) N f) ∧
    (∀ (r : Rˣ) (F G : R → R) (x : R),
      qDerivFwd (r : R) (fun y => F y * G y) x =
        qDerivFwd (r : R) F x * G x + F (r * x) * qDerivFwd (r : R) G x ∧
      qDerivFwd (r : R) (fun y => F y * G y) x =
        F x * qDerivFwd (r : R) G x + qDerivFwd (r : R) F x * G (r * x) ∧
      qDerivBwd r (fun y => F y * G y) x =
        qDerivBwd r F x * G x + F (↑r⁻¹ * x) * qDerivBwd r G x) ∧
    (∀ (q : R) (f g : R → R) (c x : R),
      qDiff q (f + g) x = qDiff q f x + qDiff q g x ∧
      qDiff q (fun y => c * f y) x = c * qDiff q f x ∧
      qDiff q (fun y => f y * g y) x = qDiff q f x * g x + f (q * x) * qDiff q g x ∧
      (∀ n : ℕ, qDiff q (fun y => y ^ n) x = (q ^ n - 1) * x ^ n) ∧
      (∀ m : ℕ, qDiff q (fun y => f (y ^ m)) x = qDiff (q ^ m) f (x ^ m)) ∧
      (IsUnit ((q - 1) * x) → qDiff q f x = (q - 1) * x * qDerivFwd q f x)) ∧
    (qDiff (2 : ℚ) (fun y => (y ^ 2) ^ 2) 1 = 15 ∧
      qDiff (2 : ℚ) (fun y => y ^ 2) (1 ^ 2) * qDiff (2 : ℚ) (fun y => y ^ 2) 1 = 9 ∧
      qDerivFwd (2 : ℚ) (fun y => (y ^ 2) ^ 2) 1 = 15 ∧
      qDerivFwd (2 : ℚ) (fun y => y ^ 2) (1 ^ 2) * qDerivFwd (2 : ℚ) (fun y => y ^ 2) 1 = 9) :=
  ⟨fun _ _ h h' F N => ⟨qIntegral_fwd_qDeriv_fwd h h' N F, qIntegral_bwd_qDeriv_bwd h h' N F,
      qIntegral_bwd_qDeriv_bwd_succ h h' N F⟩,
    fun r t₀ N f => qIntegral_bwd_eq_inv_mul_fwd t₀ r N f,
    fun r F G x => ⟨qDeriv_fwd_mul _ F G x, qDeriv_fwd_mul_symm _ F G x, qDeriv_bwd_mul r F G x⟩,
    fun q f g c x => ⟨qDiff_add q f g x, qDiff_const_mul q c f x, qDiff_mul q f g x,
      fun n => by simp only [qDiff, mul_pow]; ring, fun m => qDiff_comp_monomial q x m f, fun h => by
        rw [qDerivFwd, mul_left_comm, Ring.mul_inverse_cancel _ h, mul_one, qDiff_apply]⟩,
    by norm_num [qDiff], by norm_num [qDiff], by norm_num [qDerivFwd], by norm_num [qDerivFwd]⟩

end QOU.MathlibInfra.ThomaeJacksonCalculus
