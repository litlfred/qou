import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# The points of Bring's curve fixed by an automorphism of order 4 or 5

Bring's curve is `Σ xₖ = Σ xₖ² = Σ xₖ³ = 0` in `ℙ⁴`, and its automorphisms are the permutations of
the five coordinates. A permutation `σ` fixes the point `[x]` when `x ∘ σ = c • x` for a scalar
`c`. This file finds all fixed points of the permutations of order 4 and of order 5.

* `fixed_order_four_iff`: they are the permutations of `[1 : i : -1 : -i : 0]`, with `i² = -1`;
* `fixed_order_five_iff`: they are the permutations of `[1 : ζ : ζ² : ζ³ : ζ⁴]`, with `ζ` a
  primitive fifth root of unity.

Why: a permutation of order 4 is a 4-cycle, so after renaming the coordinates
`x = (a, ca, c²a, c³a, b)` with `c⁴a = a` and `cb = b`. If `b ≠ 0` then `c = 1`, and the first two
equations read `4a + b = 0` and `4a² + b² = 0`, which force `20a² = 0`. So `b = 0`, `a ≠ 0`, and
`Σ xₖ² = 0` gives `2(1 + c²) = 0`. For a 5-cycle `x = a (1, c, c², c³, c⁴)` with `c⁵ = 1`, and
`Σ xₖ = 0` excludes `c = 1`.

The vertices of the tessellation of Bring's curve by pentagons, four at each vertex, are the
points with a rotation of order 4, and the face centres are those with a rotation of order 5.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §3.2.
-/

set_option autoImplicit false

namespace BringCyclicFixedPoints

open Equiv Finset

variable {K : Type*} [CommRing K]

/-- The equations of Bring's curve. -/
def OnBring (x : Fin 5 → K) : Prop :=
  ∑ k, x k = 0 ∧ ∑ k, x k ^ 2 = 0 ∧ ∑ k, x k ^ 3 = 0

/-- The permutation `σ` of the coordinates fixes the point `[x]` of `ℙ⁴`. -/
def FixesPoint (σ : Perm (Fin 5)) (x : Fin 5 → K) : Prop := ∃ c : K, ∀ k, x (σ k) = c * x k

theorem OnBring.comp {x : Fin 5 → K} (h : OnBring x) (τ : Perm (Fin 5)) :
    OnBring fun k => x (τ k) :=
  ⟨(Equiv.sum_comp τ x).trans h.1, (Equiv.sum_comp τ fun k => x k ^ 2).trans h.2.1,
    (Equiv.sum_comp τ fun k => x k ^ 3).trans h.2.2⟩

theorem OnBring.smul {x : Fin 5 → K} (h : OnBring x) (a : K) : OnBring fun k => a * x k := by
  obtain ⟨h1, h2, h3⟩ := h
  refine ⟨?_, ?_, ?_⟩
  · rw [← mul_sum, h1, mul_zero]
  · simp only [mul_pow]; rw [← mul_sum, h2, mul_zero]
  · simp only [mul_pow]; rw [← mul_sum, h3, mul_zero]

/-- The 4-cycle `(0 1 2 3)`. -/
def fourCycle : Perm (Fin 5) := swap 0 1 * swap 1 2 * swap 2 3

theorem fourCycle_apply : fourCycle 0 = 1 ∧ fourCycle 1 = 2 ∧ fourCycle 2 = 3 ∧
    fourCycle 3 = 0 ∧ fourCycle 4 = 4 := by decide

theorem orderOf_fourCycle : orderOf fourCycle = 4 :=
  orderOf_eq_prime_pow (p := 2) (n := 1) (by decide) (by decide)

set_option maxRecDepth 100000 in
theorem exists_four : ∀ σ : Perm (Fin 5), σ ^ 4 = 1 → σ ^ 2 ≠ 1 → ∃ a e : Fin 5,
    Function.Injective ![a, σ a, σ (σ a), σ (σ (σ a)), e] ∧ σ e = e ∧
      σ (σ (σ (σ a))) = a := by decide

set_option maxRecDepth 100000 in
theorem five_cycle : ∀ σ : Perm (Fin 5), σ ^ 5 = 1 → σ ≠ 1 →
    Function.Injective ![0, σ 0, σ (σ 0), σ (σ (σ 0)), σ (σ (σ (σ 0)))] ∧
      σ (σ (σ (σ (σ 0)))) = 0 := by decide

/-- An injective list of five indices, as a permutation. -/
noncomputable def ofInjective {f : Fin 5 → Fin 5} (hf : Function.Injective f) : Perm (Fin 5) :=
  Equiv.ofBijective f (Finite.injective_iff_bijective.1 hf)

/-- The point `[1 : i : -1 : -i : 0]`. -/
def vertex (i : K) : Fin 5 → K := ![1, i, -1, -i, 0]

/-- The point `[1 : ζ : ζ² : ζ³ : ζ⁴]`. -/
def faceCentre (z : K) : Fin 5 → K := fun k => z ^ (k : ℕ)

theorem onBring_vertex {i : K} (hi : i ^ 2 = -1) : OnBring (vertex i) := by
  refine ⟨?_, ?_, ?_⟩ <;> rw [Fin.sum_univ_five] <;> simp [vertex]
  · linear_combination 2 * hi
  · ring

theorem onBring_faceCentre {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0) :
    OnBring (faceCentre z) := by
  have h5 : z ^ 5 = 1 := by linear_combination (z - 1) * hz
  refine ⟨?_, ?_, ?_⟩ <;> rw [Fin.sum_univ_five] <;> simp [faceCentre] <;> grind

variable [IsDomain K]

/-- **The points of Bring's curve fixed by an automorphism of order 4** are the permutations of
`[1 : i : -1 : -i : 0]`.

Every automorphism of the function field of the curve is a permutation of the coordinates
(`RiemannRoch.IsBring.automorphism` in `QOU.MathlibExt.BringGenus`).

Cited result: s40879-023-00706-0#proposition:3.9 (part; the rest, that these points are the
vertices of the tessellation, is `vertices` in `MathlibExt.BringTessellationCentres`) -/
theorem fixed_order_four_iff (h10 : (10 : K) ≠ 0) {x : Fin 5 → K} (hx : x ≠ 0) :
    (OnBring x ∧ ∃ σ : Perm (Fin 5), orderOf σ = 4 ∧ FixesPoint σ x) ↔
      ∃ (i a : K) (τ : Perm (Fin 5)), i ^ 2 = -1 ∧ a ≠ 0 ∧ ∀ k, x (τ k) = a * vertex i k := by
  have h2 : (2 : K) ≠ 0 := fun h => h10 (by linear_combination 5 * h)
  constructor
  · rintro ⟨hB, σ, hσ, c, hc⟩
    have hσ2 : σ ^ 2 ≠ 1 := fun h => by
      have := Nat.le_of_dvd two_pos (orderOf_dvd_of_pow_eq_one h)
      omega
    obtain ⟨p, e, hinj, he, hp⟩ := exists_four σ (orderOf_dvd_iff_pow_eq_one.1 hσ.dvd) hσ2
    have hB' := hB.comp (ofInjective hinj)
    obtain ⟨s1, s2, -⟩ := hB'
    have v : ∀ k, x (ofInjective hinj k) = ![x p, c * x p, c * (c * x p), c * (c * (c * x p)),
        x e] k := by
      intro k; fin_cases k <;> simp [ofInjective, hc]
    have c4 : x p = c * (c * (c * (c * x p))) := by rw [← hc, ← hc, ← hc, ← hc, hp]
    have ce : x e = c * x e := by rw [← hc, he]
    simp only [v, Fin.sum_univ_five, Matrix.cons_val] at s1 s2
    have he0 : x e = 0 := by
      by_contra h
      have c1 : c = 1 := mul_right_cancel₀ h (by rw [← ce, one_mul])
      rw [c1] at s1 s2
      have a0 : x p = 0 := by
        have : (2 : K) * 10 * x p ^ 2 = 0 := by
          linear_combination s2 - (x e - 4 * x p) * s1
        exact (pow_eq_zero_iff two_ne_zero).1
          ((mul_eq_zero.1 this).resolve_left (mul_ne_zero h2 h10))
      exact h (by rw [a0] at s1; linear_combination s1)
    have hp0 : x p ≠ 0 := by
      intro h
      refine hx (funext fun k => ?_)
      obtain ⟨j, rfl⟩ := (ofInjective hinj).surjective k
      rw [v]; fin_cases j <;> simp [h, he0]
    have hc2 : c ^ 2 = -1 := by
      have e4 : c ^ 4 = 1 := mul_right_cancel₀ hp0 (by linear_combination -c4)
      have : (2 * x p ^ 2) * (c ^ 2 + 1) = 0 := by
        rw [he0] at s2; linear_combination s2 - x p ^ 2 * (1 + c ^ 2) * e4
      have := (mul_eq_zero.1 this).resolve_left (mul_ne_zero h2 (pow_ne_zero _ hp0))
      linear_combination this
    refine ⟨c, x p, ofInjective hinj, hc2, hp0, fun k => ?_⟩
    rw [v]
    fin_cases k <;> simp [vertex, he0]
    · ring
    · linear_combination x p * hc2
    · linear_combination c * x p * hc2
  · rintro ⟨i, a, τ, hi, ha, h⟩
    have hx' : x = fun k => a * vertex i (τ⁻¹ k) := by
      funext k; rw [← h, Perm.inv_def, Equiv.apply_symm_apply]
    refine ⟨?_, τ * fourCycle * τ⁻¹, ?_, i, fun k => ?_⟩
    · rw [hx']; exact ((onBring_vertex hi).smul a).comp τ⁻¹
    · rw [← orderOf_fourCycle]
      exact (MulAut.conj τ).orderOf_eq fourCycle
    · obtain ⟨j, rfl⟩ := τ.surjective k
      obtain ⟨e0, e1, e2, e3, e4⟩ := fourCycle_apply
      rw [Perm.mul_apply, Perm.mul_apply, Perm.inv_def, Equiv.symm_apply_apply, h, h]
      fin_cases j <;> simp [vertex, e0, e1, e2, e3, e4]
      · ring
      · linear_combination -a * hi
      · ring
      · linear_combination a * hi

/-- **The points of Bring's curve fixed by an automorphism of order 5** are the permutations of
`[1 : ζ : ζ² : ζ³ : ζ⁴]`.

Every automorphism of the function field of the curve is a permutation of the coordinates
(`RiemannRoch.IsBring.automorphism` in `QOU.MathlibExt.BringGenus`).

Cited result: s40879-023-00706-0#proposition:3.8 (part; the rest, that these points are the face
centres of the tessellation, and their coordinates in the plane model, is `face_centres` in
`MathlibExt.BringTessellationCentres`) -/
theorem fixed_order_five_iff {x : Fin 5 → K} (hx : x ≠ 0) :
    (OnBring x ∧ ∃ σ : Perm (Fin 5), orderOf σ = 5 ∧ FixesPoint σ x) ↔
      ∃ (z a : K) (τ : Perm (Fin 5)), z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0 ∧ a ≠ 0 ∧
        ∀ k, x (τ k) = a * faceCentre z k := by
  constructor
  · rintro ⟨hB, σ, hσ, c, hc⟩
    obtain ⟨hinj, hp⟩ := five_cycle σ (orderOf_dvd_iff_pow_eq_one.1 hσ.dvd) fun h => by
      rw [h, orderOf_one] at hσ; omega
    obtain ⟨s1, -, -⟩ := hB.comp (ofInjective hinj)
    have v : ∀ k, x (ofInjective hinj k) = x 0 * faceCentre c k := by
      intro k; fin_cases k <;> simp [ofInjective, hc, faceCentre] <;> ring
    have hp0 : x 0 ≠ 0 := by
      intro h
      refine hx (funext fun k => ?_)
      obtain ⟨j, rfl⟩ := (ofInjective hinj).surjective k
      rw [v, h, zero_mul]; rfl
    refine ⟨c, x 0, ofInjective hinj, ?_, hp0, v⟩
    simp only [v, Fin.sum_univ_five, faceCentre] at s1
    apply mul_left_cancel₀ hp0
    simp at s1
    linear_combination s1
  · rintro ⟨z, a, τ, hz, ha, h⟩
    have h5' : z ^ 5 = 1 := by linear_combination (z - 1) * hz
    have hx' : x = fun k => a * faceCentre z (τ⁻¹ k) := by
      funext k; rw [← h, Perm.inv_def, Equiv.apply_symm_apply]
    refine ⟨?_, τ * finRotate 5 * τ⁻¹, ?_, z, fun k => ?_⟩
    · rw [hx']; exact ((onBring_faceCentre hz).smul a).comp τ⁻¹
    · haveI : Fact (Nat.Prime 5) := ⟨Nat.prime_five⟩
      exact ((MulAut.conj τ).orderOf_eq (finRotate 5)).trans
        (orderOf_eq_prime (by decide) (by decide))
    · obtain ⟨j, rfl⟩ := τ.surjective k
      rw [Perm.mul_apply, Perm.mul_apply, Perm.inv_def, Equiv.symm_apply_apply, h, h]
      fin_cases j <;> simp [faceCentre, finRotate_apply]
      · ring
      · ring
      · ring
      · ring
      · linear_combination -a * h5'

end BringCyclicFixedPoints
