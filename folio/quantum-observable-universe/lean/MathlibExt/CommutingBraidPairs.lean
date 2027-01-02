import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Prod
import Mathlib.Tactic.Module
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Independent braid elements that commute

Independence of two elements of a Hecke algebra does not force a non-zero commutator.

* `jucysMurphy_commute`: in every monoid, `s t s = t s t` gives
  `s² · (t s² t) = (t s² t) · s²`. The two elements share strands.
* `probes_commute`: scaled and shifted by central elements they still commute, so the commutator
  of the two increments is `0`.
* `S`, `T`: the two-dimensional representation of the three-strand Hecke algebra. There the
  generators do not commute (`generators_not_commute`), while `S²` and `T S² T` commute and are
  linearly independent (`jucysMurphy_independent`) as soon as `q - q⁻¹` and `q² + q⁻²` are not
  zero divisors.
-/

set_option autoImplicit false

namespace CommutingBraidPairs

/-- The Jucys–Murphy elements `s²` and `t s² t` commute. -/
theorem jucysMurphy_commute {M : Type*} [Monoid M] {s t : M} (h : s * t * s = t * s * t) :
    Commute (s * s) (t * s * s * t) := by
  have h1 : s * (t * s * s * t) = (t * s * s * t) * s := by
    calc s * (t * s * s * t) = (s * t * s) * (s * t) := by simp only [mul_assoc]
      _ = t * (s * (t * s * t)) := by rw [h]; simp only [mul_assoc]
      _ = t * (s * (s * t * s)) := by rw [h]
      _ = (t * s * s * t) * s := by simp only [mul_assoc]
  exact (show Commute s _ from h1).mul_left h1

/-- Increments built from commuting elements, with central scalars, commute. -/
theorem probes_commute {A : Type*} [Ring A] {x y c a : A} (hxy : Commute x y)
    (hc : ∀ u, Commute c u) (ha : ∀ u, Commute a u) :
    (c * (x + a)) * (c * (y + a)) - (c * (y + a)) * (c * (x + a)) = 0 := by
  have h1 : Commute (x + a) (y + a) :=
    (hxy.add_right (ha x).symm).add_left ((ha y).add_right (ha a))
  have h : Commute (c * (x + a)) (c * (y + a)) :=
    (hc _).mul_left (((hc _).symm).mul_right h1)
  rw [h.eq, sub_self]

section Representation

variable {R : Type*} [CommRing R] {q u : R}

/-- First generator, on `R × R`. -/
def S (q u : R) : Module.End R (R × R) where
  toFun v := (q * v.1, v.1 - u * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

/-- Second generator. -/
def T (q u : R) : Module.End R (R × R) where
  toFun v := (v.2 - u * v.1, q * v.2)
  map_add' v w := by ext <;> simp <;> ring
  map_smul' r v := by ext <;> simp <;> ring

theorem s_apply (v : R × R) : S q u v = (q * v.1, v.1 - u * v.2) := rfl
theorem t_apply (v : R × R) : T q u v = (v.2 - u * v.1, q * v.2) := rfl

theorem braid (h : q * u = 1) : S q u * T q u * S q u = T q u * S q u * T q u := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_
  · simp only [Module.End.mul_apply, s_apply, t_apply]
    linear_combination (-(q + u) * v.1 + v.2) * h
  · simp only [Module.End.mul_apply, s_apply, t_apply]
    linear_combination (-v.1 + (q + u) * v.2) * h

/-- The quadratic relation `S² = (q - q⁻¹) S + 1`. -/
theorem quad (h : q * u = 1) : S q u * S q u = (q - u) • S q u + 1 := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_
  · simp only [Module.End.mul_apply, s_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    linear_combination v.1 * h
  · simp only [Module.End.mul_apply, s_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    linear_combination v.2 * h

/-- The same relation for `T`. -/
theorem quad_second (h : q * u = 1) : T q u * T q u = (q - u) • T q u + 1 := by
  refine LinearMap.ext fun v => Prod.ext ?_ ?_
  · simp only [Module.End.mul_apply, t_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.fst_add, Prod.smul_fst, smul_eq_mul]
    linear_combination v.1 * h
  · simp only [Module.End.mul_apply, t_apply, LinearMap.add_apply, LinearMap.smul_apply,
      Module.End.one_apply, Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    linear_combination v.2 * h

/-- The generators themselves do not commute. -/
theorem generators_not_commute [Nontrivial R] : ¬ Commute (S q u) (T q u) := by
  intro hc
  have := congrArg Prod.fst (LinearMap.congr_fun hc.eq (1, 0))
  simp only [Module.End.mul_apply, s_apply, t_apply] at this
  exact one_ne_zero (α := R) (by linear_combination -this)

/-- **`S²` and `T S² T` are linearly independent**, and they commute by `jucysMurphy_commute`. -/
theorem jucysMurphy_independent (h : q * u = 1) (h1 : q - u ∈ nonZeroDivisors R)
    (h2 : q ^ 2 + u ^ 2 ∈ nonZeroDivisors R) {r s : R}
    (hrs : r • (S q u * S q u) + s • (T q u * S q u * S q u * T q u) = 0) : r = 0 ∧ s = 0 := by
  have hv := LinearMap.congr_fun hrs (1, 0)
  have e0 := congrArg Prod.fst hv
  have e1 := congrArg Prod.snd hv
  simp only [Module.End.mul_apply, s_apply, t_apply, LinearMap.add_apply, LinearMap.smul_apply,
    LinearMap.zero_apply, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, Prod.fst_zero,
    Prod.snd_zero, smul_eq_mul] at e0 e1
  have hr : r = s := by
    refine sub_eq_zero.mp ((mem_nonZeroDivisors_iff_right.mp h1) _ ?_)
    linear_combination e1 + s * (q - u) * h
  subst hr
  have : r = 0 := (mem_nonZeroDivisors_iff_right.mp h2) _
    (by linear_combination e0 - r * (q * u) * h)
  exact ⟨this, this⟩

/-! ### Two probes built from single crossings, in the algebra itself -/

section Criterion

variable {H : Type*} [Ring H] [Algebra R H] (T₁ T₂ : H)

/-- The commutator of two probes `h(aT₁ + bT₂ + c)` in any algebra. -/
theorem probe_commutator (h a b c a' b' c' : R) :
    (h • (a • T₁ + b • T₂ + c • (1 : H))) * (h • (a' • T₁ + b' • T₂ + c' • (1 : H))) -
      (h • (a' • T₁ + b' • T₂ + c' • (1 : H))) * (h • (a • T₁ + b • T₂ + c • (1 : H))) =
      (h ^ 2 * (a * b' - a' * b)) • (T₁ * T₂ - T₂ * T₁) := by
  simp only [smul_mul_assoc, mul_smul_comm, add_mul, mul_add, one_mul, mul_one, smul_add,
    smul_sub, smul_smul, sub_smul, mul_sub]
  module

variable {T₁ T₂}

/-- A scalar kills `[T₁, T₂]` only if it is zero, as soon as the two-dimensional representation
exists. -/
theorem smul_commutator_eq_zero_iff (φ : H →ₐ[R] Module.End R (R × R)) (h1 : φ T₁ = S q u)
    (h2 : φ T₂ = T q u) {r : R} : r • (T₁ * T₂ - T₂ * T₁) = 0 ↔ r = 0 := by
  refine ⟨fun hr => ?_, fun hr => by rw [hr, zero_smul]⟩
  have := congrArg Prod.fst (LinearMap.congr_fun (congrArg φ hr) (1, 0))
  simp only [map_smul, map_sub, map_mul, map_zero, h1, h2, LinearMap.smul_apply,
    LinearMap.sub_apply, Module.End.mul_apply, s_apply, t_apply, LinearMap.zero_apply,
    Prod.smul_fst, Prod.fst_sub, Prod.fst_zero, smul_eq_mul] at this
  linear_combination -this

/-- **The determinant criterion in the algebra.** Over an integral domain with `h ≠ 0`, two probes
commute exactly when `a b' = a' b`. -/
theorem probes_commute_iff [IsDomain R] (φ : H →ₐ[R] Module.End R (R × R)) (h1 : φ T₁ = S q u)
    (h2 : φ T₂ = T q u) {h a b c a' b' c' : R} (hh : h ≠ 0) :
    Commute (h • (a • T₁ + b • T₂ + c • (1 : H))) (h • (a' • T₁ + b' • T₂ + c' • (1 : H))) ↔
      a * b' = a' * b := by
  rw [commute_iff_eq, ← sub_eq_zero, probe_commutator, smul_commutator_eq_zero_iff φ h1 h2,
    mul_eq_zero, sub_eq_zero]
  exact or_iff_right (pow_ne_zero 2 hh)

/-- The commuting pair is independent in the algebra too. -/
theorem jucysMurphy_independent_of_hom (φ : H →ₐ[R] Module.End R (R × R)) (h1 : φ T₁ = S q u)
    (h2 : φ T₂ = T q u) (h : q * u = 1) (hq : q - u ∈ nonZeroDivisors R)
    (hq' : q ^ 2 + u ^ 2 ∈ nonZeroDivisors R) {r s : R}
    (hrs : r • (T₁ * T₁) + s • (T₂ * T₁ * T₁ * T₂) = 0) : r = 0 ∧ s = 0 :=
  jucysMurphy_independent h hq hq' (by simpa [h1, h2] using congrArg φ hrs)

end Criterion

end Representation

end CommutingBraidPairs
