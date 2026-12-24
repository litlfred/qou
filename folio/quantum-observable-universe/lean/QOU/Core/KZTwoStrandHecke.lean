/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.KZHolonomyBraidRep
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination

/-!
# The eigenprojections of an involution and the split Hecke quadratic: the ring-level part

**Algebraic part, moved out of `QOU.Transcendental.HeckeTemperleyLieb.KZTwoStrandHecke`**
(per-theorem strangler, `skills/local/qou-lean-rules.md` §7c, §7e). Every declaration keeps its
old name and namespace; the transcendental module imports this one and keeps the explicit
fundamental solution, the two-strand KZ computation and the Hecke factorisation.

Restated from a normed `ℂ`-algebra to an algebra `A` over a commutative ring `R` in which `2` is
a unit (no fractions: `1/2` is `Ring.inverse 2`, equal to `2⁻¹` over a field):

* `eP`, `eM`: `e± = 2⁻¹ (1 ± P)`, the eigenprojections of an involution `P` (`P² = 1`);
  `P_mul_eP`, `P_mul_eM`, `eP_add_eM`, `eP_mul_eP`, `eM_mul_eM`, `eP_mul_eM`, `eM_mul_eP`.
* `split_hecke`: `β = q e₊ − u e₋` satisfies `β² = (q − u) β + q u` for **every** pair `q, u`
  (the old statement is the case `u = q⁻¹`, `q ≠ 0`, over `ℂ`).
* `resid_mul_eP`, `resid_mul_eM`: the KZ residue `θ (P − c)` acts on `e±` by `θ(1 − c)`,
  `−θ(1 + c)`.
* `rho_adjSwap_sq`: `ρ(s₀)² = 1` for `ρ : S₂ →* M` into any monoid.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Mass.KZTwoStrandHecke

section Involution

variable (R : Type*) {A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- `e₊ = 2⁻¹ (1 + P)`. -/
noncomputable def eP (P : A) : A := Ring.inverse (2 : R) • (1 + P)

/-- `e₋ = 2⁻¹ (1 − P)`. -/
noncomputable def eM (P : A) : A := Ring.inverse (2 : R) • (1 - P)

variable {R} {P : A}

lemma P_mul_eP (hP : P * P = 1) : P * eP R P = eP R P := by
  unfold eP
  rw [mul_smul_comm, mul_add, mul_one, hP, add_comm]

lemma P_mul_eM (hP : P * P = 1) : P * eM R P = -eM R P := by
  unfold eM
  rw [mul_smul_comm, mul_sub, mul_one, hP, ← smul_neg, neg_sub]

lemma eP_add_eM (h2 : IsUnit (2 : R)) : eP R P + eM R P = 1 := by
  have hh : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  unfold eP eM
  rw [← smul_add, show (1 + P) + (1 - P) = (2 : R) • (1 : A) by module, smul_smul,
    mul_comm, hh, one_smul]

lemma eP_mul_eP (h2 : IsUnit (2 : R)) (hP : P * P = 1) : eP R P * eP R P = eP R P := by
  have hh : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  unfold eP
  rw [smul_mul_smul_comm, add_mul, mul_add, mul_add, one_mul, mul_one, one_mul, hP]
  match_scalars <;> first
    | linear_combination Ring.inverse (2 : R) * hh
    | linear_combination (-Ring.inverse (2 : R)) * hh
    | linear_combination (2 * Ring.inverse (2 : R)) * hh
    | linear_combination (-2 * Ring.inverse (2 : R)) * hh

lemma eM_mul_eM (h2 : IsUnit (2 : R)) (hP : P * P = 1) : eM R P * eM R P = eM R P := by
  have hh : (2 : R) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  unfold eM
  rw [smul_mul_smul_comm, sub_mul, mul_sub, mul_sub, one_mul, mul_one, one_mul, hP]
  match_scalars <;> first
    | linear_combination Ring.inverse (2 : R) * hh
    | linear_combination (-Ring.inverse (2 : R)) * hh
    | linear_combination (2 * Ring.inverse (2 : R)) * hh
    | linear_combination (-2 * Ring.inverse (2 : R)) * hh

lemma eP_mul_eM (hP : P * P = 1) : eP R P * eM R P = 0 := by
  unfold eP eM
  rw [smul_mul_smul_comm, add_mul, mul_sub, mul_sub, one_mul, mul_one, one_mul, hP]
  module

lemma eM_mul_eP (hP : P * P = 1) : eM R P * eP R P = 0 := by
  unfold eP eM
  rw [smul_mul_smul_comm, sub_mul, mul_add, mul_add, one_mul, mul_one, one_mul, hP]
  module

/-- **The Hecke quadratic on the split involution.** For any `q, u`, `β = q e₊ − u e₋`
satisfies `β² = (q − u)β + q u`. -/
theorem split_hecke (h2 : IsUnit (2 : R)) (hP : P * P = 1) (q u : R) :
    (q • eP R P - u • eM R P) * (q • eP R P - u • eM R P) =
      (q - u) • (q • eP R P - u • eM R P) + (q * u) • (1 : A) := by
  rw [← eP_add_eM (P := P) h2]
  simp only [sub_mul, mul_sub, smul_mul_smul_comm, eP_mul_eP h2 hP, eM_mul_eM h2 hP,
    eP_mul_eM hP, eM_mul_eP hP, smul_zero, sub_zero, zero_sub, sub_neg_eq_add]
  module

/-- The KZ residue `θ (P − c)` acts on `e₊` by `θ(1 − c)`. -/
lemma resid_mul_eP (hP : P * P = 1) (θ c : R) :
    (θ • (P - algebraMap R A c)) * eP R P = (θ * (1 - c)) • eP R P := by
  rw [smul_mul_assoc, sub_mul, P_mul_eP hP, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
    one_mul]
  module

/-- The KZ residue `θ (P − c)` acts on `e₋` by `−θ(1 + c)`. -/
lemma resid_mul_eM (hP : P * P = 1) (θ c : R) :
    (θ • (P - algebraMap R A c)) * eM R P = (-(θ * (1 + c))) • eM R P := by
  rw [smul_mul_assoc, sub_mul, P_mul_eM hP, Algebra.algebraMap_eq_smul_one, smul_mul_assoc,
    one_mul]
  module

end Involution

open _root_.KZHolonomy in
lemma rho_adjSwap_sq {M : Type*} [Monoid M] (ρ : Equiv.Perm (Fin 2) →* M) :
    ρ (adjSwap (0 : Fin 1)) * ρ (adjSwap (0 : Fin 1)) = 1 := by
  rw [← map_mul, adjSwap, Equiv.swap_mul_self, map_one]

end QOU.Mass.KZTwoStrandHecke
