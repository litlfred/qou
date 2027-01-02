/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedFusion
import MathlibExt.CategoryTheory.Monoidal.TwistedCommAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Commutative separable algebras in the Temperley–Lieb category away from roots of unity

Let `K` be a commutative ring, `A` a unit of `K`, `δ = A² + A⁻²`, and let `A^{4n} - 1` be invertible for all `n ≥ 1`.

* `isUnit_qint_generic`: all quantum integers are units, so the objects `V_l` exist for all `l`.
* `id_mem_factoring_generic`: the objects `V_l` dominate the category.
* `isUnit_twist_mul_sub_one`: `θ_a θ_b - 1` is invertible for `a, b ≥ 1`, where `θ_l = ι^{l²} A^{l(l+2)}`.
* `isUnit_pow_sub_one_of_one_lt`: the hypothesis holds at real `q = A² > 1`.
* `isIso_one_generic`: a commutative separable algebra whose elements are the multiples of the unit is the unit object.
* `isIso_one_of_isSumOf`: a direct sum of `V_0`, once, and of objects `V_l` with `l ≥ 1` has the structure of a
  commutative separable algebra only when it is `V_0`.

At a root of unity there are more: the algebras of types `D`, `E₆` and `E₈`.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, Theorem 6.1
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory MonObj
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace SeparableAlgebra

section Arithmetic

variable {K : Type*} [CommRing K] {δ A ι : K}

/-- Away from roots of unity every quantum integer is a unit. -/
theorem isUnit_qint_generic (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2)
    (hg : ∀ n, 1 ≤ n → IsUnit (A ^ (4 * n) - 1)) (n : ℕ) : IsUnit (qint δ (n + 1)) := by
  have h : A ^ 2 * Ring.inverse A ^ 2 = 1 := by rw [← mul_pow, Ring.mul_inverse_cancel _ hA, one_pow]
  have h1 := sub_mul_qint h (n + 1)
  have h2 : (A ^ 2) ^ (n + 1) * ((A ^ 2) ^ (n + 1) - (Ring.inverse A ^ 2) ^ (n + 1)) = A ^ (4 * (n + 1)) - 1 := by
    rw [mul_sub, ← mul_pow (A ^ 2) (Ring.inverse A ^ 2), h, one_pow]; ring
  have h3 : IsUnit ((A ^ 2) ^ (n + 1) * ((A ^ 2 - Ring.inverse A ^ 2) * qint δ (n + 1))) := by
    rw [hδ, h1, h2]; exact hg _ (by omega)
  exact isUnit_of_mul_isUnit_right (isUnit_of_mul_isUnit_right h3)

/-- Away from roots of unity the product of two twists `θ_a θ_b` with `a ≥ 1` is not `1`, and stays away from it. -/
theorem isUnit_twist_mul_sub_one (hι : ι ^ 2 = -1) (hg : ∀ n, 1 ≤ n → IsUnit (A ^ (4 * n) - 1)) (a b : ℕ)
    (ha : 1 ≤ a) : IsUnit (ι ^ (a * a) * A ^ (a * (a + 2)) * (ι ^ (b * b) * A ^ (b * (b + 2))) - 1) := by
  have h4 : ι ^ 4 = 1 := by linear_combination (ι ^ 2 - 1) * hι
  have h1 := hg (a * (a + 2) + b * (b + 2)) (by nlinarith)
  set x := ι ^ (a * a) * A ^ (a * (a + 2)) * (ι ^ (b * b) * A ^ (b * (b + 2))) with hx
  have h2 : x ^ 4 = A ^ (4 * (a * (a + 2) + b * (b + 2))) := by
    calc x ^ 4 = (ι ^ 4) ^ (a * a + b * b) * A ^ (4 * (a * (a + 2) + b * (b + 2))) := by rw [hx]; ring
      _ = _ := by rw [h4, one_pow, _root_.one_mul]
  rw [← h2, show x ^ 4 - 1 = (x - 1) * (x ^ 3 + x ^ 2 + x + 1) by ring] at h1
  exact isUnit_of_mul_isUnit_left h1

/-- At `q > 1` in an ordered ring `R`, a square root `A` of `q` in a field `K` that contains `R` is not a root of
unity. -/
theorem isUnit_pow_sub_one_of_one_lt {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {q : R}
    (hq : 1 < q) (hK : IsField K) (φ : R →+* K) (hφ : Function.Injective φ) (hA : A ^ 2 = φ q) (n : ℕ) (hn : 1 ≤ n) :
    IsUnit (A ^ (4 * n) - 1) := by
  have h : A ^ (4 * n) - 1 ≠ 0 := fun h => by
    have h1 : φ (q ^ (2 * n)) = φ 1 := by
      rw [map_pow, ← hA, map_one, ← sub_eq_zero, ← h]; ring
    exact (one_lt_pow₀ hq (by omega)).ne' (hφ h1)
  obtain ⟨b, hb⟩ := hK.mul_inv_cancel h
  exact IsUnit.of_mul_eq_one b hb

end Arithmetic

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1}

variable (T hε) in
/-- The object `V_l`, for every `l`, when all quantum integers are units. -/
noncomputable def genObj (hq : ∀ n, IsUnit (qint δ (n + 1))) (l : ℕ) : TLMonObj T hε :=
  obj T hε (k := l) (fun j _ => hq j) l (by omega)

/-- The object `V_l` does not depend on the bound that is used to construct it. -/
theorem obj_eq_genObj (hq : ∀ n, IsUnit (qint δ (n + 1))) {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (l : ℕ)
    (hl : l ≤ k + 1) : obj T hε hU l hl = genObj T hε hq l := by
  cases l <;> rfl

/-- **The objects `V_l` dominate the category**, when all quantum integers are units. -/
theorem id_mem_factoring_generic (hq : ∀ n, IsUnit (qint δ (n + 1))) (X : TLMonObj T hε) :
    𝟙 X ∈ factoring (genObj T hε hq) X := by
  have hobj : ∀ l, 𝟙 (genObj T hε hq l) ∈ factoring (genObj T hε hq) (genObj T hε hq l) := fun l =>
    id_mem_factoring l
  have hstr : 𝟙 (strand T hε) ∈ factoring (genObj T hε hq) (strand T hε) := by
    have h := hobj 1
    rwa [show genObj T hε hq 1 = strand T hε from obj_one _ _] at h
  have hfus : ∀ i, 𝟙 (genObj T hε hq i ⊗ strand T hε) ∈ factoring (genObj T hε hq) (genObj T hε hq i ⊗ strand T hε) := by
    rintro (_ | m)
    · exact id_mem_factoring_of_retract hstr (λ_ (strand T hε)).hom (λ_ (strand T hε)).inv
        (λ_ (strand T hε)).hom_inv_id
    · have h := isSplit_obj (T := T) (hε := hε) (k := m + 1) (fun j _ => hq j) m le_rfl
      simp only [obj_eq_genObj hq] at h
      exact id_mem_factoring_of_split h (hobj _) (hobj _)
  have hpow : ∀ n, 𝟙 (Vpow T hε n) ∈ factoring (genObj T hε hq) (Vpow T hε n) := by
    intro n
    induction n with
    | zero => exact hstr
    | succ n ih => exact id_mem_factoring_tensor hfus ih
  exact id_mem_factoring_of_retract (hpow _) (retI X) (retR X) (retI_retR X)

variable {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
  (hg : ∀ n, 1 ≤ n → IsUnit (A ^ (4 * n) - 1))
include hg

/-- **Away from roots of unity the only connected commutative separable algebra is the unit object.** Let `B` be a
commutative separable algebra in the Temperley–Lieb category. If every morphism `1 ⟶ B` is a scalar multiple of the unit
of `B`, for exactly one scalar, then the unit of `B` is an isomorphism. -/
theorem isIso_one_generic (B : TLMonObj T hε) [MonObj B] (hB : Separable B)
    (hc : Function.Bijective fun c : K => c • η[B]) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    IsCommMonObj B → IsIso η[B] := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  intro _
  have hq := isUnit_qint_generic hA hδ hg
  refine TwistedCommAlgebra.isIso_one_of_dominates (K := K) hB (id_mem_factoring_generic hq B) (S := {l | 1 ≤ l})
    (t := fun l => ι ^ (l * l) * A ^ (l * (l + 2))) (fun a ha g => ?_)
    (fun l _ => twist_obj hA hδ hι (k := l) (fun j _ => hq j) l le_rfl)
    (fun a ha b _ => isUnit_twist_mul_sub_one hι hg a b ha) fun c d h => ?_
  · obtain rfl : a = 0 := by simpa using ha
    obtain ⟨c, hc'⟩ := hc.2 g
    exact ⟨c • 𝟙 _, by rw [Linear.smul_comp, Category.id_comp]; exact hc'.symm⟩
  · obtain ⟨x, rfl⟩ := end_unit c
    obtain ⟨y, rfl⟩ := end_unit d
    simp only [Linear.smul_comp, Category.id_comp] at h
    rw [hc.1 h]

/-- **No sum of `V_0` and further objects is a commutative separable algebra.** If `B` is the direct sum of `V_0`, once,
and of `n l` copies of `V_l` for `1 ≤ l ≤ k`, and `B` has the structure of a commutative separable algebra, then the unit
`V_0 ⟶ B` is an isomorphism, and over a nonzero ring no other `V_l` occurs. -/
theorem isIso_one_of_isSumOf {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (B : TLMonObj T hε) [MonObj B]
    (hB : Separable B) {n : Fin (k + 1) → ℕ} (hn : n 0 = 1)
    (hs : IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega)) B n) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    IsCommMonObj B → IsIso η[B] ∧ (Nontrivial K → ∀ l, l ≠ 0 → n l = 0) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  intro _
  have key : ∀ (h : IsIso η[B]) (_ : Nontrivial K) (l : Fin (k + 1)), l ≠ 0 → n l = 0 := by
    intro _ _ l hl
    obtain ⟨i, r, h1, -⟩ := hs
    by_contra h
    let a : Fin (n l) := ⟨0, Nat.pos_of_ne_zero h⟩
    have h0 : i l a ≫ inv η[B] = 0 := (TwistedCommAlgebra.hom_unit_eq_zero (twist_obj hA hδ hι hU l (by omega)) (by
      have h2 := isUnit_twist_mul_sub_one hι hg (l : ℕ) 0 (Nat.pos_of_ne_zero fun h => hl (Fin.ext h))
      simpa using h2)).2 _
    have h2 : i l a = 0 := by rw [← Category.comp_id (i l a), ← IsIso.inv_hom_id η[B], reassoc_of% h0, Limits.zero_comp]
    have h3 := h1 l a a
    rw [if_pos rfl, h2, Limits.zero_comp] at h3
    exact one_ne_zero (α := K) ((end_obj hU l (by omega)).1 (by simp only [one_smul, zero_smul]; exact h3.symm))
  suffices h : IsIso η[B] from ⟨h, key h⟩
  obtain ⟨i, r, h1, h2⟩ := hs
  haveI : Unique (Fin (n 0)) := by rw [hn]; infer_instance
  rw [Fin.sum_univ_succ, Fintype.sum_unique] at h2
  exact TwistedCommAlgebra.isIso_one_of_summand (K := K) hB
    (X := fun x : Σ l : Fin k, Fin (n l.succ) => obj T hε hU (x.1.succ : Fin (k + 1)) (by omega))
    (t := fun x => ι ^ ((x.1 + 1) * (x.1 + 1) : ℕ) * A ^ ((x.1 + 1) * (x.1 + 1 + 2) : ℕ))
    (fun x => twist_obj hA hδ hι hU (x.1 + 1) (by omega))
    (fun x y => isUnit_twist_mul_sub_one hι hg _ _ (by omega)) (i 0 default) (r 0 default)
    (fun x => i x.1.succ x.2) (fun x => r x.1.succ x.2) (by rw [h1, if_pos rfl]; rfl)
    (by rw [Fintype.sum_sigma]; exact h2)

end QOU.HeckeTemperleyLieb.TLGluedBraided
