import QOU.Transcendental.MathlibExt.BostConnes.Bounded
import MathlibExt.BostConnes.HeckeAlgebra
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Data.Real.Sqrt

/-!
# Kernels with a weighted involution as operators on `ℓ²(X)`

Let `A` be an anti-representation of a `*`-algebra `H` on `X →₀ ℚ`, with `A (a*)` the adjoint of `A a` for the form
`Σ w(x) u(x) v(x)`, `w > 0`. Then `a ↦ A (a*)` is a representation. Read through the isometry `x ↦ √w(x) δ_x`, it is a
`*`-representation on `ℓ²(X)` (`exists_rep_weighted`), with the matrix coefficients
`⟨δ_x, π(a) δ_y⟩ = √(w y / w x) · (A a δ_x)(y)`.
-/

set_option autoImplicit false

namespace BostConnes

open Enveloping
open scoped ComplexConjugate

variable {X : Type*} {H : Type*} [Ring H] [StarRing H] [Algebra ℚ H]

/-- `ℓ²(X)`. -/
abbrev L2 (X : Type*) : Type _ := lp (fun _ : X => ℂ) 2

private theorem summable_of_finite_support' {Y : Type*} {f : Y → ℝ} (h : (Function.support f).Finite) :
    Summable f :=
  summable_of_ne_finset_zero (s := h.toFinset) fun y hy => by
    simpa [Set.Finite.mem_toFinset, Function.mem_support] using hy

/-- The unit vector at `x`. -/
noncomputable def pt (x : X) : L2 X := ⟨Set.indicator {x} fun _ => 1, memℓp_gen (summable_of_finite_support'
  ((Set.finite_singleton x).subset fun y hy => by
    by_contra h
    refine hy ?_
    show ‖Set.indicator {x} (fun _ => (1 : ℂ)) y‖ ^ (2 : ENNReal).toReal = 0
    rw [Set.indicator_of_notMem h, norm_zero]
    exact Real.zero_rpow (by norm_num)))⟩

theorem pt_self (x : X) : pt x x = 1 :=
  Set.indicator_of_mem (Set.mem_singleton x) fun _ => (1 : ℂ)

theorem pt_of_ne {x y : X} (h : y ≠ x) : pt x y = 0 :=
  Set.indicator_of_notMem (s := {x}) h fun _ => (1 : ℂ)

theorem inner_pt (x : X) (f : L2 X) : inner ℂ (pt x) f = f x := by
  rw [lp.inner_eq_tsum, tsum_eq_single x]
  · rw [pt_self, RCLike.inner_apply, map_one, mul_one]
  · intro y hy
    rw [pt_of_ne hy, inner_zero_left]

/-- Rational functions of finite support as complex ones. -/
noncomputable def toC : (X →₀ ℚ) →+ (X →₀ ℂ) := Finsupp.mapRange.addMonoidHom (Rat.castHom ℂ).toAddMonoidHom

theorem toC_single (x : X) (q : ℚ) : toC (Finsupp.single x q) = Finsupp.single x (q : ℂ) :=
  Finsupp.mapRange_single (hf := map_zero (Rat.castHom ℂ).toAddMonoidHom)

theorem toC_apply (u : X →₀ ℚ) (x : X) : toC u x = (u x : ℂ) := rfl

/-- `x ↦ √w(x) δ_x`. -/
noncomputable def emb (w : X → ℚ) : (X →₀ ℂ) →ₗ[ℂ] L2 X :=
  Finsupp.linearCombination ℂ fun x => ((√(w x : ℝ) : ℝ) : ℂ) • pt x

theorem emb_single (w : X → ℚ) (x : X) (c : ℂ) :
    emb w (Finsupp.single x c) = c • ((√(w x : ℝ) : ℝ) : ℂ) • pt x := Finsupp.linearCombination_single _ _ _

theorem emb_apply (w : X → ℚ) (u : X →₀ ℂ) (x : X) : emb w u x = (√(w x : ℝ) : ℝ) * u x := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero, Finsupp.zero_apply, mul_zero]; rfl
  | add u v hu hv => rw [map_add, Finsupp.add_apply, mul_add, ← hu, ← hv]; rfl
  | single y c =>
    rw [emb_single]
    show c * ((√(w y : ℝ) : ℝ) * pt y x) = _
    rcases eq_or_ne x y with rfl | h
    · rw [pt_self, Finsupp.single_eq_same]; ring
    · rw [pt_of_ne h, Finsupp.single_eq_of_ne h]; ring

theorem inner_emb_single {w : X → ℚ} (hw : ∀ x, 0 < w x) (x : X) (v : X →₀ ℂ) :
    inner ℂ (emb w (Finsupp.single x 1)) (emb w v) = (w x : ℂ) * v x := by
  rw [emb_single, one_smul, inner_smul_left, inner_pt, emb_apply, Complex.conj_ofReal, ← mul_assoc,
    ← Complex.ofReal_mul, Real.mul_self_sqrt (by exact_mod_cast (hw x).le), Complex.ofReal_ratCast]

theorem inner_emb {w : X → ℚ} (hw : ∀ x, 0 < w x) (u v : X →₀ ℚ) :
    inner ℂ (emb w (toC u)) (emb w (toC v)) = (form w u v : ℂ) := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, inner_zero_left, map_zero, LinearMap.zero_apply, Rat.cast_zero]
  | add u u' hu hu' =>
    rw [map_add, map_add, inner_add_left, hu, hu', map_add, LinearMap.add_apply, Rat.cast_add]
  | single x q =>
    have h1 : toC (Finsupp.single x q) = (q : ℂ) • Finsupp.single x 1 := by
      rw [toC_single, Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [h1, map_smul, inner_smul_left, inner_emb_single hw, form_single, toC_apply, map_ratCast]
    push_cast; ring

theorem denseRange_emb {w : X → ℚ} (hw : ∀ x, 0 < w x) : DenseRange (emb w) := by
  have h1 : (LinearMap.range (emb w)).topologicalClosure = ⊤ := by
    rw [Submodule.topologicalClosure_eq_top_iff, Submodule.eq_bot_iff]
    intro f hf
    refine lp.ext (funext fun x => ?_)
    have h2 := (Submodule.mem_orthogonal _ _).1 hf (emb w (Finsupp.single x 1)) ⟨_, rfl⟩
    rw [emb_single, one_smul, inner_smul_left, inner_pt, Complex.conj_ofReal] at h2
    refine (mul_eq_zero.1 h2).resolve_left ?_
    exact_mod_cast (Real.sqrt_pos.2 (by exact_mod_cast hw x : (0 : ℝ) < w x)).ne'
  have h2 := (Submodule.dense_iff_topologicalClosure_eq_top (s := LinearMap.range (emb w))).2 h1
  exact h2

section

variable {A : H → Module.End ℚ (X →₀ ℚ)}

/-- The complex-linear extension of `A a`. -/
noncomputable def cext (T : Module.End ℚ (X →₀ ℚ)) : Module.End ℂ (X →₀ ℂ) :=
  Finsupp.linearCombination ℂ fun x => toC (T (Finsupp.single x 1))

theorem cext_single (T : Module.End ℚ (X →₀ ℚ)) (x : X) :
    cext T (Finsupp.single x 1) = toC (T (Finsupp.single x 1)) := by
  rw [cext, Finsupp.linearCombination_single, one_smul]

theorem toC_smul (q : ℚ) (u : X →₀ ℚ) : toC (q • u) = (q : ℂ) • toC u := Finsupp.ext fun x => by
  rw [toC_apply, Finsupp.smul_apply, Finsupp.smul_apply, toC_apply, smul_eq_mul, smul_eq_mul, Rat.cast_mul]

theorem cext_toC (T : Module.End ℚ (X →₀ ℚ)) (u : X →₀ ℚ) : cext T (toC u) = toC (T u) := by
  induction u using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero, map_zero]
  | add u v hu hv => rw [map_add, map_add, map_add, map_add, hu, hv]
  | single x q =>
    have h1 : Finsupp.single x q = q • Finsupp.single x (1 : ℚ) := by
      rw [Finsupp.smul_single, smul_eq_mul, mul_one]
    rw [h1, toC_smul, map_smul, map_smul, toC_smul, toC_single, Rat.cast_one, cext_single]

theorem cext_ext {S T : Module.End ℂ (X →₀ ℂ)} (h : ∀ x, S (Finsupp.single x 1) = T (Finsupp.single x 1)) : S = T :=
  Finsupp.lhom_ext' fun x => LinearMap.ext_ring (h x)

/-- `a ↦ A (a*)` over the complex numbers. -/
noncomputable def preRep (h1 : A 1 = 1) (ha : ∀ a b, A (a + b) = A a + A b) (hm : ∀ a b, A (a * b) = A b * A a) :
    H →+* Module.End ℂ (X →₀ ℂ) where
  toFun a := cext (A (star a))
  map_one' := cext_ext fun x => by rw [cext_single, star_one, h1, Module.End.one_apply, toC_single, Rat.cast_one]; rfl
  map_mul' a b := cext_ext fun x => by
    rw [cext_single, star_mul, hm, Module.End.mul_apply, Module.End.mul_apply, cext_single, cext_toC]
  map_zero' := cext_ext fun x => by
    have h0 : A 0 = 0 := by have := ha 0 0; rwa [add_zero, left_eq_add] at this
    rw [cext_single, star_zero, h0, LinearMap.zero_apply, map_zero]; rfl
  map_add' a b := cext_ext fun x => by
    rw [cext_single, star_add, ha, LinearMap.add_apply, map_add, LinearMap.add_apply, cext_single, cext_single]

/-- **The representation on `ℓ²(X)`.** -/
theorem exists_rep_weighted (hb : ∀ a : H, IsBdd a) {w : X → ℚ} (hw : ∀ x, 0 < w x) (h1 : A 1 = 1)
    (ha : ∀ a b, A (a + b) = A a + A b) (hm : ∀ a b, A (a * b) = A b * A a)
    (hadj : ∀ a u v, form w (A a u) v = form w u (A (star a) v)) :
    ∃ π : H →+* (L2 X →L[ℂ] L2 X), (∀ a, π (star a) = star (π a)) ∧
      ∀ a x y, π a (pt y) x = (√((w y : ℝ) / w x) : ℝ) * (A a (Finsupp.single x 1) y : ℂ) := by
  have hp : ∀ (a : H) u v, inner ℂ (emb w (preRep h1 ha hm a u)) (emb w v) =
      inner ℂ (emb w u) (emb w (preRep h1 ha hm (star a) v)) := fun a u v => by
    have h2 : ∀ x y, inner ℂ (emb w (preRep h1 ha hm a (Finsupp.single x 1))) (emb w (Finsupp.single y 1)) =
        inner ℂ (emb w (Finsupp.single x 1)) (emb w (preRep h1 ha hm (star a) (Finsupp.single y 1))) := fun x y => by
      have h3 : ∀ x : X, (Finsupp.single x 1 : X →₀ ℂ) = toC (Finsupp.single x 1) := fun x => by
        rw [toC_single, Rat.cast_one]
      show inner ℂ (emb w (cext (A (star a)) _)) _ = inner ℂ _ (emb w (cext (A (star (star a))) _))
      rw [h3, h3, cext_toC, cext_toC, inner_emb hw, inner_emb hw, hadj]
    have hs : ∀ (x : X) (c : ℂ), Finsupp.single x c = c • Finsupp.single x (1 : ℂ) := fun x c => by
      rw [Finsupp.smul_single, smul_eq_mul, mul_one]
    induction u using Finsupp.induction_linear with
    | zero => rw [map_zero, map_zero, inner_zero_left, inner_zero_left]
    | add u u' hu hu' => rw [map_add, map_add, map_add, inner_add_left, inner_add_left, hu, hu']
    | single x c =>
      induction v using Finsupp.induction_linear with
      | zero => rw [map_zero, map_zero, map_zero, inner_zero_right, inner_zero_right]
      | add u u' hu hu' => rw [map_add, map_add, map_add, inner_add_right, inner_add_right, hu, hu']
      | single y d =>
        rw [hs x c, hs y d]
        simp only [map_smul, inner_smul_left, inner_smul_right, h2]
  obtain ⟨π, hs, hπ⟩ := exists_rep_of_dense hb hp (denseRange_emb hw)
  refine ⟨π, hs, fun a x y => ?_⟩
  have hr : ∀ x : X, (0 : ℝ) < w x := fun x => by exact_mod_cast hw x
  have hr' : ∀ x : X, ((√(w x : ℝ) : ℝ) : ℂ) ≠ 0 := fun x => by exact_mod_cast (Real.sqrt_pos.2 (hr x)).ne'
  have h2 : inner ℂ (emb w (Finsupp.single x 1)) (π a (emb w (Finsupp.single y 1))) =
      (w y : ℂ) * (A a (Finsupp.single x 1) y : ℂ) := by
    rw [hπ]
    have h3 := hp (star a) (Finsupp.single x 1) (Finsupp.single y 1)
    rw [star_star] at h3
    rw [← h3, ← inner_conj_symm, inner_emb_single hw, map_mul, map_ratCast]
    show _ * conj (cext (A (star (star a))) (Finsupp.single x 1) y) = _
    rw [star_star, cext_single, toC_apply, map_ratCast]
  rw [emb_single, emb_single, one_smul, one_smul, map_smul, inner_smul_left, inner_smul_right, inner_pt,
    Complex.conj_ofReal] at h2
  have h4 : ((w y : ℚ) : ℂ) = (√(w y : ℝ) : ℝ) * (√(w y : ℝ) : ℝ) := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt (hr y).le, Complex.ofReal_ratCast]
  rw [h4] at h2
  rw [Real.sqrt_div (hr y).le, Complex.ofReal_div, div_mul_eq_mul_div, eq_div_iff (hr' x)]
  refine mul_left_cancel₀ (hr' y) ?_
  linear_combination h2

end

end BostConnes
