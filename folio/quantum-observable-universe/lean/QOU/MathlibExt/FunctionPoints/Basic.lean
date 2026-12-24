/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Data.Finsupp.Weight

set_option autoImplicit false

/-!
# Fields of functions on a set of points

`IsCurveOn k ν` says what the orders `ν p` of the functions at the points `p` of a complete curve have in common. The field `F` may be
larger than the field one starts with; it need not be known to be a function field.

* `finrank_space_le`: the functions with poles bounded by `D` form a space of dimension at most `deg D + 1`. One more pole adds at
  most one dimension, because the quotient of two functions with the same order at a point has a value there.

Everything here is about a field of functions and its field of constants; the quotient of two functions is used in every step, so
the functions form a field. The constants need not be assumed to be a field: `isField` shows that
a commutative ring of constants of a complete curve is one.
-/

namespace FunctionPoints

/-- A field `F ⊇ k` of functions on a complete curve with the set of points `X`: the order `ν p f` of a function at a point is
additive and ultrametric, a function has finitely many poles, a function without poles is a constant, and a function without a pole
at `p` has a value `c ∈ k` at `p`. -/
structure IsCurveOn (k : Type*) {F X : Type*} [CommRing k] [Field F] [Algebra k F] (ν : X → F → ℤ) : Prop where
  mul : ∀ p x y, x ≠ 0 → y ≠ 0 → ν p (x * y) = ν p x + ν p y
  add : ∀ p x y, x ≠ 0 → y ≠ 0 → x + y ≠ 0 → min (ν p x) (ν p y) ≤ ν p (x + y)
  const : ∀ p (c : k), c ≠ 0 → ν p (algebraMap k F c) = 0
  finite : ∀ f, f ≠ 0 → {p | ν p f < 0}.Finite
  regular : ∀ f, f ≠ 0 → (∀ p, 0 ≤ ν p f) → f ∈ Set.range (algebraMap k F)
  value : ∀ p f, f ≠ 0 → 0 ≤ ν p f → ∃ c : k, f - algebraMap k F c = 0 ∨ 1 ≤ ν p (f - algebraMap k F c)

namespace IsCurveOn

/-- The constants of a complete curve form a field. The inverse of a nonzero constant has order `0` everywhere, so it is a constant.
Therefore the theorems below lose nothing by taking `k` to be a field. -/
theorem isField {k F X : Type*} [CommRing k] [Field F] [Algebra k F] [FaithfulSMul k F] {ν : X → F → ℤ} (h : IsCurveOn k ν) :
    IsField k := by
  have hi := FaithfulSMul.algebraMap_injective k F
  haveI : Nontrivial k := nontrivial_iff.2 ⟨0, 1, fun e => zero_ne_one (α := F) (by rw [← map_zero (algebraMap k F), e, map_one])⟩
  refine ⟨⟨0, 1, zero_ne_one⟩, mul_comm, fun {a} ha => ?_⟩
  have h0 : algebraMap k F a ≠ 0 := (map_ne_zero_iff _ hi).2 ha
  have h1 : ∀ p, ν p (algebraMap k F a)⁻¹ = 0 := fun p => by
    have h2 := h.mul p _ _ h0 (inv_ne_zero h0)
    rw [mul_inv_cancel₀ h0, h.const p a ha, ← map_one (algebraMap k F), h.const p 1 one_ne_zero] at h2
    omega
  obtain ⟨b, hb⟩ := h.regular _ (inv_ne_zero h0) fun p => (h1 p).ge
  exact ⟨b, hi (by rw [map_mul, hb, mul_inv_cancel₀ h0, map_one])⟩

variable {k F X : Type*} [Field k] [Field F] [Algebra k F] {ν : X → F → ℤ} (h : IsCurveOn k ν)

include h in
theorem smul (p : X) {c : k} (hc : c ≠ 0) {f : F} (hf : f ≠ 0) : ν p (c • f) = ν p f := by
  rw [Algebra.smul_def, h.mul p _ _ ((map_ne_zero _).2 hc) hf, h.const p c hc, zero_add]

/-- The functions with poles bounded by `D`. -/
def space (D : X →₀ ℕ) : Submodule k F where
  carrier := {f | f = 0 ∨ ∀ p, -(D p : ℤ) ≤ ν p f}
  zero_mem' := .inl rfl
  add_mem' {a b} ha hb := by
    by_cases a0 : a = 0
    · rwa [a0, zero_add]
    by_cases b0 : b = 0
    · rwa [b0, add_zero]
    by_cases ab : a + b = 0
    · exact .inl ab
    exact .inr fun p => (le_min (ha.resolve_left a0 p) (hb.resolve_left b0 p)).trans (h.add p a b a0 b0 ab)
  smul_mem' c f hf := by
    by_cases c0 : c = 0
    · exact .inl (by rw [c0, zero_smul])
    by_cases f0 : f = 0
    · exact .inl (by rw [f0, smul_zero])
    exact .inr fun p => by rw [h.smul p c0 f0]; exact hf.resolve_left f0 p

theorem mem_space {D : X →₀ ℕ} {f : F} : f ∈ h.space D ↔ f = 0 ∨ ∀ p, -(D p : ℤ) ≤ ν p f := Iff.rfl

theorem space_mono {D E : X →₀ ℕ} (hDE : D ≤ E) : h.space D ≤ h.space E := fun _ hf =>
  hf.imp_right fun hf p => (neg_le_neg (by exact_mod_cast hDE p)).trans (hf p)

theorem mul_mem_space {D E : X →₀ ℕ} {f g : F} (hf : f ∈ h.space D) (hg : g ∈ h.space E) : f * g ∈ h.space (D + E) := by
  by_cases f0 : f = 0
  · exact .inl (by rw [f0, zero_mul])
  by_cases g0 : g = 0
  · exact .inl (by rw [g0, mul_zero])
  refine .inr fun p => ?_
  have h1 := hf.resolve_left f0 p
  have h2 := hg.resolve_left g0 p
  rw [h.mul p f g f0 g0, Finsupp.add_apply]
  push_cast
  omega

theorem exists_mem_space (f : F) : ∃ D : X →₀ ℕ, f ∈ h.space D := by
  by_cases f0 : f = 0
  · exact ⟨0, .inl f0⟩
  refine ⟨Finsupp.ofSupportFinite (fun p => (-ν p f).toNat) ((h.finite f f0).subset fun p hp => ?_), .inr fun p => ?_⟩
  · rw [Function.mem_support] at hp
    rw [Set.mem_setOf_eq]
    omega
  · rw [Finsupp.ofSupportFinite_coe]
    omega

theorem one_mem_space (D : X →₀ ℕ) : (1 : F) ∈ h.space D := .inr fun p => by
  have := h.const p 1 one_ne_zero
  rw [map_one] at this
  rw [this]
  omega

/-- One more pole adds at most one dimension. -/
theorem space_step (D : X →₀ ℕ) (p : X) {f₀ : F} (h0 : f₀ ∈ h.space (D + Finsupp.single p 1)) (h1 : f₀ ∉ h.space D) :
    h.space (D + Finsupp.single p 1) ≤ h.space D ⊔ k ∙ f₀ := by
  intro f hf
  have f0 : f₀ ≠ 0 := fun e => h1 (.inl e)
  by_cases hf0 : f = 0
  · rw [hf0]; exact zero_mem _
  have hv := h0.resolve_left f0
  have hw := hf.resolve_left hf0
  have hp : ν p f₀ = -(D p : ℤ) - 1 := by
    by_contra hne
    refine h1 (.inr fun q => ?_)
    have h2 := hv q
    by_cases hq : q = p
    · rw [hq] at h2 ⊢
      rw [Finsupp.add_apply, Finsupp.single_eq_same] at h2
      push_cast at h2
      omega
    · rwa [Finsupp.add_apply, Finsupp.single_eq_of_ne hq, add_zero] at h2
  have hq0 : f / f₀ ≠ 0 := div_ne_zero hf0 f0
  have e0 : f = f₀ * (f / f₀) := (mul_div_cancel₀ f f0).symm
  have h3 : 0 ≤ ν p (f / f₀) := by
    have h4 := h.mul p f₀ (f / f₀) f0 hq0
    rw [← e0] at h4
    have h5 := hw p
    rw [Finsupp.add_apply, Finsupp.single_eq_same] at h5
    push_cast at h5
    omega
  obtain ⟨c, hc⟩ := h.value p _ hq0 h3
  have e1 : f = (f - c • f₀) + c • f₀ := (sub_add_cancel _ _).symm
  rw [e1]
  refine add_mem (Submodule.mem_sup_left ?_) (Submodule.mem_sup_right (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self _)))
  have e2 : f - c • f₀ = f₀ * (f / f₀ - algebraMap k F c) := by
    rw [mul_sub, ← e0, Algebra.smul_def, mul_comm f₀]
  by_cases h6 : f / f₀ - algebraMap k F c = 0
  · exact .inl (by rw [e2, h6, mul_zero])
  have h7 : f - c • f₀ ∈ h.space (D + Finsupp.single p 1) := sub_mem hf (Submodule.smul_mem _ _ h0)
  have h8 : f - c • f₀ ≠ 0 := by rw [e2]; exact mul_ne_zero f0 h6
  refine .inr fun q => ?_
  by_cases hq : q = p
  · have h9 := hc.resolve_left h6
    rw [hq, e2, h.mul p _ _ f0 h6]
    omega
  · have := h7.resolve_left h8 q
    rwa [Finsupp.add_apply, Finsupp.single_eq_of_ne hq, add_zero] at this

/-- **The upper bound in Riemann's inequality:** the functions with poles bounded by `D` form a space of dimension at most
`deg D + 1`. -/
theorem finrank_space_le (D : X →₀ ℕ) : Module.Finite k (h.space D) ∧ Module.finrank k (h.space D) ≤ D.degree + 1 := by
  obtain ⟨n, hn⟩ : ∃ n, D.degree = n := ⟨_, rfl⟩
  induction n generalizing D with
  | zero =>
    have hD : D = 0 := (Finsupp.degree_eq_zero_iff D).1 hn
    have hle : h.space D ≤ k ∙ (1 : F) := by
      intro f hf
      by_cases f0 : f = 0
      · rw [f0]; exact zero_mem _
      obtain ⟨c, rfl⟩ := h.regular f f0 fun p => by
        have := hf.resolve_left f0 p
        rwa [hD, Finsupp.coe_zero, Pi.zero_apply, Nat.cast_zero, neg_zero] at this
      exact Submodule.mem_span_singleton.2 ⟨c, by rw [Algebra.smul_def, mul_one]⟩
    exact ⟨Submodule.finiteDimensional_of_le hle,
      (Submodule.finrank_mono hle).trans ((finrank_span_le_card _).trans (by simp))⟩
  | succ n ih =>
    obtain ⟨p, hp⟩ : ∃ p, D p ≠ 0 := by
      by_contra hne
      push_neg at hne
      rw [(Finsupp.ext hne : D = 0), Finsupp.degree_zero] at hn
      exact absurd hn (Nat.succ_ne_zero n).symm
    have hD : D - Finsupp.single p 1 + Finsupp.single p 1 = D :=
      tsub_add_cancel_of_le (Finsupp.single_le_iff.2 (Nat.one_le_iff_ne_zero.2 hp))
    have hd : (D - Finsupp.single p 1).degree = n := by
      have := congrArg Finsupp.degree hD
      rw [Finsupp.degree_add, Finsupp.degree_single, hn] at this
      omega
    obtain ⟨h1, h2⟩ := ih _ hd
    rw [← hD]
    by_cases hle : h.space (D - Finsupp.single p 1 + Finsupp.single p 1) ≤ h.space (D - Finsupp.single p 1)
    · refine ⟨Submodule.finiteDimensional_of_le hle, (Submodule.finrank_mono hle).trans (h2.trans ?_)⟩
      rw [Finsupp.degree_add, Finsupp.degree_single]
      omega
    · obtain ⟨f₀, h3, h4⟩ := Set.not_subset.1 hle
      have h5 := h.space_step _ p h3 h4
      refine ⟨Submodule.finiteDimensional_of_le h5, (Submodule.finrank_mono h5).trans ((Submodule.finrank_add_le_finrank_add_finrank _ _).trans ?_)⟩
      have h6 : Module.finrank k (k ∙ f₀) ≤ 1 := (finrank_span_le_card _).trans (by simp)
      rw [Finsupp.degree_add, Finsupp.degree_single]
      omega

end IsCurveOn

end FunctionPoints
