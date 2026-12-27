/-
Copyright (c) 2026 The QOU project contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The orthogonal part of a vector, over an ordered commutative ring

Let `B` be a symmetric bilinear form with `B x x > 0` for `x ≠ 0`, over a linearly ordered
commutative ring. For a finitely spanned submodule `N` and a vector `x`, some positive multiple
`d x` is the sum of a vector of `N` and a vector orthogonal to `N`
(`exists_smul_sub_orthogonal`). Over a field one divides by `d` and gets the orthogonal
projection; here the denominator `d` stays in the statement.

The proof is the Gram–Schmidt step without division, by induction on the spanning list.
-/

namespace QOU.MathlibExt

variable {R M : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] [AddCommGroup M]
  [Module R M]

/-- **The orthogonal part without division**: `d x − y ⊥ N` for some `d > 0` and `y ∈ N`. -/
theorem exists_smul_sub_orthogonal (B : M →ₗ[R] M →ₗ[R] R) (symm : ∀ x y, B x y = B y x)
    (pos : ∀ x, x ≠ 0 → 0 < B x x) (l : List M) (x : M) :
    ∃ d : R, 0 < d ∧ ∃ y ∈ Submodule.span R {m | m ∈ l},
      ∀ z ∈ Submodule.span R {m | m ∈ l}, B (d • x - y) z = 0 := by
  induction l generalizing x with
  | nil =>
    refine ⟨1, one_pos, 0, Submodule.zero_mem _, fun z hz => ?_⟩
    have h0 : {m : M | m ∈ ([] : List M)} = ∅ := by simp
    rw [h0, Submodule.span_empty, Submodule.mem_bot] at hz
    rw [hz, map_zero]
  | cons b l ih =>
    have hle : Submodule.span R {m | m ∈ l} ≤ Submodule.span R {m | m ∈ b :: l} :=
      Submodule.span_mono fun _ h => List.mem_cons_of_mem b h
    have hb : b ∈ Submodule.span R {m | m ∈ b :: l} :=
      Submodule.subset_span List.mem_cons_self
    obtain ⟨e, he, n, hn, hu⟩ := ih b
    obtain ⟨d, hd, y, hy, hv⟩ := ih x
    -- a vector orthogonal to `l` and to `b` is orthogonal to the span
    have ext : ∀ w : M, (∀ z ∈ Submodule.span R {m | m ∈ l}, B w z = 0) → B w b = 0 →
        ∀ z ∈ Submodule.span R {m | m ∈ b :: l}, B w z = 0 := by
      intro w hw hwb z hz
      have hins : {m | m ∈ b :: l} = insert b {m | m ∈ l} := by ext; simp
      rw [hins, Submodule.mem_span_insert] at hz
      obtain ⟨a, z', hz', rfl⟩ := hz
      rw [map_add, map_smul, hwb, smul_zero, zero_add, hw z' hz']
    set u := e • b - n with hudef
    set v := d • x - y with hvdef
    -- `e (w, b) = (w, u)` for `w` orthogonal to `l`
    have key : ∀ w : M, (∀ z ∈ Submodule.span R {m | m ∈ l}, B w z = 0) → B w u = e * B w b := by
      intro w hw
      rw [hudef, map_sub, map_smul, hw n hn, sub_zero, smul_eq_mul]
    have hu' : u ∈ Submodule.span R {m | m ∈ b :: l} :=
      sub_mem (Submodule.smul_mem _ _ hb) (hle hn)
    clear_value u v
    by_cases h0 : u = 0
    · refine ⟨d, hd, y, hle hy, hvdef ▸ ext v hv ?_⟩
      have h := key v hv
      rw [h0, map_zero] at h
      exact (mul_eq_zero.1 h.symm).resolve_left he.ne'
    · have hg := pos u h0
      refine ⟨B u u * d, mul_pos hg hd, B u u • y + B v u • u,
        add_mem (Submodule.smul_mem _ _ (hle hy)) (Submodule.smul_mem _ _ hu'), ?_⟩
      have hw : (B u u * d) • x - (B u u • y + B v u • u) = B u u • v - B v u • u := by
        rw [← sub_sub, mul_smul, ← smul_sub, ← hvdef]
      show ∀ z ∈ _, B ((B u u * d) • x - (B u u • y + B v u • u)) z = 0
      rw [hw]
      have ho : ∀ z ∈ Submodule.span R {m | m ∈ l}, B (B u u • v - B v u • u) z = 0 := by
        intro z hz
        rw [map_sub, map_smul, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
          LinearMap.smul_apply, hv z hz, hu z hz, smul_zero, smul_zero, sub_zero]
      refine ext _ ho ?_
      have h0' : B (B u u • v - B v u • u) u = 0 := by
        rw [map_sub, map_smul, map_smul, LinearMap.sub_apply, LinearMap.smul_apply,
          LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, mul_comm (B v u), sub_self]
      have h := key _ ho
      rw [h0'] at h
      exact (mul_eq_zero.1 h.symm).resolve_left he.ne'

end QOU.MathlibExt
