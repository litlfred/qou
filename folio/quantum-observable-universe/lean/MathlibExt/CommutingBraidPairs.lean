import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Prod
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

end Representation

end CommutingBraidPairs
