import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.LinearCombination

/-!
# Maps of determinant one between triples of vectors in the plane

Over a commutative ring, let `[u, v] = u₀ v₁ - u₁ v₀`. If `[a, b]` is a unit and the three areas of
`a, b, c` are those of `α a', β b', γ c'`, then an element of `SL(2)` sends `a, b, c` to
`α a', β b', γ c'`.

`signScalar u` is the scalar `u = 1` or `-1` in `SL(2)`, and `eq_one_of_mulVec` says that an element
which fixes two independent vectors is `1`.
-/

set_option autoImplicit false

namespace MathlibExt.Plane

open Matrix

theorem exists_sl_triple {R : Type*} [CommRing R] {a b c a' b' c' : Fin 2 → R} {α β γ u : R}
    (hu : u * (a 0 * b 1 - a 1 * b 0) = 1)
    (h1 : α * β * (a' 0 * b' 1 - a' 1 * b' 0) = a 0 * b 1 - a 1 * b 0)
    (h2 : β * γ * (b' 0 * c' 1 - b' 1 * c' 0) = b 0 * c 1 - b 1 * c 0)
    (h3 : α * γ * (a' 0 * c' 1 - a' 1 * c' 0) = a 0 * c 1 - a 1 * c 0) :
    ∃ g : SpecialLinearGroup (Fin 2) R,
      g.1.mulVec a = α • a' ∧ g.1.mulVec b = β • b' ∧ g.1.mulVec c = γ • c' := by
  refine ⟨⟨!![u * (b 1 * α * a' 0 - a 1 * β * b' 0), u * (a 0 * β * b' 0 - b 0 * α * a' 0);
    u * (b 1 * α * a' 1 - a 1 * β * b' 1), u * (a 0 * β * b' 1 - b 0 * α * a' 1)], ?_⟩, ?_, ?_, ?_⟩
  · rw [det_fin_two_of]
    linear_combination u ^ 2 * (a 0 * b 1 - a 1 * b 0) * h1 +
      (u * (a 0 * b 1 - a 1 * b 0) + 1) * hu
  · ext j
    fin_cases j
    · simp [mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination α * a' 0 * hu
    · simp [mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination α * a' 1 * hu
  · ext j
    fin_cases j
    · simp [mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination β * b' 0 * hu
    · simp [mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination β * b' 1 * hu
  · ext j
    fin_cases j
    · simp [mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination γ * c' 0 * hu + u * γ * c' 0 * h1 + u * α * a' 0 * h2 - u * β * b' 0 * h3
    · simp [mulVec, dotProduct, Fin.sum_univ_two]
      linear_combination γ * c' 1 * hu + u * γ * c' 1 * h1 + u * α * a' 1 * h2 - u * β * b' 1 * h3

theorem inv_mulVec {R : Type*} [CommRing R] {g : SpecialLinearGroup (Fin 2) R} {v w : Fin 2 → R}
    {c c' : R} (hc : c' * c = 1) (h : g.1.mulVec v = c • w) : g⁻¹.1.mulVec w = c' • v := by
  have e : g⁻¹.1 * g.1 = 1 := congrArg Subtype.val (inv_mul_cancel g)
  have : w = c' • g.1.mulVec v := by rw [h, smul_smul, hc, one_smul]
  rw [this, mulVec_smul, mulVec_mulVec, e, one_mulVec]

/-- The group `SL(2, R)`. -/
abbrev SL2 (R : Type*) [CommRing R] := SpecialLinearGroup (Fin 2) R

/-- The scalars `1` and `-1`. -/
def signScalar (R : Type*) [CommRing R] (u : ℤˣ) : SL2 R :=
  ⟨!![((u : ℤ) : R), 0; 0, ((u : ℤ) : R)], by
    rw [det_fin_two_of, ← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]
    simp⟩

theorem signScalar_mulVec {R : Type*} [CommRing R] (u : ℤˣ) (v : Fin 2 → R) :
    (signScalar R u).1.mulVec v = ((u : ℤ) : R) • v := by
  ext j
  fin_cases j <;> simp [signScalar, mulVec, dotProduct, Fin.sum_univ_two]

theorem mul_mulVec {R : Type*} [CommRing R] (g h : SL2 R) (v : Fin 2 → R) :
    (g * h).1.mulVec v = g.1.mulVec (h.1.mulVec v) := (mulVec_mulVec _ _ _).symm

theorem one_mulVec' {R : Type*} [CommRing R] (v : Fin 2 → R) : (1 : SL2 R).1.mulVec v = v :=
  one_mulVec v

theorem mulVec_smul' {R : Type*} [CommRing R] (g : SL2 R) (c : R) (v : Fin 2 → R) :
    g.1.mulVec (c • v) = c • g.1.mulVec v := mulVec_smul _ _ _

theorem signScalar_comm {R : Type*} [CommRing R] (u : ℤˣ) (g : SL2 R) :
    signScalar R u * g = g * signScalar R u := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [signScalar, mul_apply, Fin.sum_univ_two, mul_comm]

theorem signScalar_inv {R : Type*} [CommRing R] (u : ℤˣ) :
    (signScalar R u)⁻¹ = signScalar R u := by
  rw [inv_eq_iff_mul_eq_one]
  have : ((u : ℤ) : R) * ((u : ℤ) : R) = 1 := by
    rw [← Int.cast_mul, ← Units.val_mul, Int.units_mul_self]
    simp
  ext i j
  fin_cases i <;> fin_cases j <;> simp [signScalar, mul_apply, Fin.sum_univ_two, this]

theorem area_mulVec {R : Type*} [CommRing R] (g : SL2 R) (v w : Fin 2 → R) :
    g.1.mulVec v 0 * g.1.mulVec w 1 - g.1.mulVec v 1 * g.1.mulVec w 0 = v 0 * w 1 - v 1 * w 0 := by
  have h := g.2
  rw [det_fin_two] at h
  simp only [mulVec, dotProduct, Fin.sum_univ_two]
  linear_combination (v 0 * w 1 - v 1 * w 0) * h

theorem eq_one_of_mulVec {R : Type*} [CommRing R] {g : SL2 R} {v w : Fin 2 → R}
    (hu : IsUnit (v 0 * w 1 - v 1 * w 0)) (hv : g.1.mulVec v = v) (hw : g.1.mulVec w = w) :
    g = 1 := by
  obtain ⟨u, hu⟩ := hu
  have key : ∀ x : R, u * x = 0 → x = 0 := fun x hx => by
    rwa [Units.mul_right_eq_zero] at hx
  have v0 := congrFun hv 0
  have v1 := congrFun hv 1
  have w0 := congrFun hw 0
  have w1 := congrFun hw 1
  simp only [mulVec, dotProduct, Fin.sum_univ_two] at v0 v1 w0 w1
  ext i j
  fin_cases i <;> fin_cases j
  · refine sub_eq_zero.1 (key _ ?_)
    simp only [hu, Fin.zero_eta, SpecialLinearGroup.coe_one, one_apply_eq]
    linear_combination w 1 * v0 - v 1 * w0
  · refine sub_eq_zero.1 (key _ ?_)
    simp [hu]
    linear_combination v 0 * w0 - w 0 * v0
  · refine sub_eq_zero.1 (key _ ?_)
    simp [hu]
    linear_combination w 1 * v1 - v 1 * w1
  · refine sub_eq_zero.1 (key _ ?_)
    simp only [hu, Fin.mk_one, SpecialLinearGroup.coe_one, one_apply_eq]
    linear_combination v 0 * w1 - w 0 * v1

end MathlibExt.Plane
