import MathlibExt.SlTwoTripleDimensionSeven
import MathlibExt.ThreeSymmetricComplexify
import Mathlib.Algebra.Lie.BaseChange
import Mathlib.LinearAlgebra.Projection

/-!
# Derivations of a Lie algebra of dimension 7 that is spanned by its brackets

Let `L` be a real or complex Lie algebra of dimension 7 that is spanned by its brackets, and let `κ`
be its Killing form. Then `L` has center zero (`center_eq_zero_of_finrank_seven`). If `a` is an
element with `κ(a, a) ≠ 0`, then `L` has a derivation of trace 4 that is zero at `a`
(`exists_derivation_of_finrank_seven`).

Over `ℂ` the algebra is the sum of an `𝔰𝔩(2)`-triple and a commutative ideal `Q` of dimension 4
(`exists_commutative_complement`). The projection to `Q` is a derivation of trace 4. With
`a = s + v`, `v ∈ Q`, the condition `κ(a, a) ≠ 0` says that `s` is not nilpotent. So `v = [s, w]`
with `w ∈ Q`, and the sum of the projection and `ad w` is zero at `a`. Over `ℝ` the derivation is
the real part of a derivation of the complexification.

## References

* J. E. Humphreys, *Introduction to Lie Algebras and Representation Theory*, §§4, 7, 8, 15.
-/

namespace MathlibExt.ThreeSymmetric

open LieAlgebra Module
open LieModule (toEnd traceForm_comm traceForm_apply_lie_apply)
open scoped TensorProduct

section Complex

variable {L : Type*} [LieRing L] [LieAlgebra ℂ L] [Module.Finite ℂ L]

/-- A complex Lie algebra of dimension 7 that is spanned by its brackets has center zero. -/
theorem center_eq_zero_of_finrank_seven (h7 : finrank ℂ L = 7)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) {a : L} (ha : ∀ y : L, ⁅a, y⁆ = 0) :
    a = 0 := by
  obtain ⟨h, e, f, t, hκ, hQ, hs⟩ := exists_commutative_complement h7 hL
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  have ha' : ∀ y : L, ⁅y, a⁆ = 0 := fun y => by rw [← lie_skew, ha, neg_zero]
  obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ a
  obtain ⟨m, em⟩ : ∃ m, m = a - (p • e + q • f + r • h) := ⟨_, rfl⟩
  rw [← em] at hm
  have ea : a = p • e + q • f + r • h + m := by rw [em]; abel
  have k1 : (-2 * p) • e + (2 * q) • f + (0 : ℂ) • h = ⁅h, m⁆ := by
    have := ha' h
    rw [ea] at this
    simp only [lie_add, lie_smul, he, hf, lie_self, smul_zero, add_zero] at this
    linear_combination (norm := module) -this
  have k2 : (2 * r) • e + (0 : ℂ) • f + (-q) • h = ⁅e, m⁆ := by
    have := ha' e
    rw [ea] at this
    simp only [lie_add, lie_smul, eh, ef, lie_self, smul_zero, zero_add] at this
    linear_combination (norm := module) -this
  obtain ⟨p0, q0, -⟩ := triple_disjoint t hκ (k1 ▸ (lie_mem_tripleCompl t hm).2.2)
  obtain ⟨r0, -, -⟩ := triple_disjoint t hκ (k2 ▸ (lie_mem_tripleCompl t hm).1)
  have p0 : p = 0 := by linear_combination (-1 / 2 : ℂ) * p0
  have q0 : q = 0 := by linear_combination (1 / 2 : ℂ) * q0
  have r0 : r = 0 := by linear_combination (1 / 2 : ℂ) * r0
  -- `ad h` is a bijection of the complement
  let T : tripleCompl h e f →ₗ[ℂ] tripleCompl h e f :=
    (toEnd ℂ L L h).restrict fun x hx => (lie_mem_tripleCompl t hx).2.2
  have sT : Function.Surjective T := fun v => by
    obtain ⟨w, hw, e1⟩ := hs 0 0 1 (by norm_num) v v.2
    rw [zero_smul, zero_smul, one_smul, zero_add, zero_add] at e1
    exact ⟨⟨w, hw⟩, Subtype.ext e1⟩
  have m0 : (⟨m, hm⟩ : tripleCompl h e f) = 0 :=
    (LinearMap.injective_iff_surjective.2 sT) (by
      rw [map_zero]
      refine Subtype.ext ?_
      change ⁅h, m⁆ = 0
      rw [← k1, p0, q0]; simp)
  rw [ea, p0, q0, r0, show m = 0 from congrArg Subtype.val m0]; simp

/-- **A complex Lie algebra of dimension 7 that is spanned by its brackets has a derivation of trace
4.** If `κ(a, a) ≠ 0`, it can be chosen to be zero at `a`. -/
theorem exists_derivation_of_finrank_seven (h7 : finrank ℂ L = 7)
    (hL : Submodule.span ℂ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) {a : L}
    (ha : LieModule.traceForm ℂ L L a a ≠ (0 : ℂ)) :
    ∃ D : Module.End ℂ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) ∧ D a = 0 ∧
      LinearMap.trace ℂ L D = 4 := by
  obtain ⟨h, e, f, t, hκ, hQ, hs⟩ := exists_commutative_complement h7 hL
  have he := t.lie_h_e_smul ℂ
  have hf := t.lie_lie_smul_f ℂ
  have ef := t.lie_e_f
  have eh : ⁅e, h⁆ = -((2 : ℂ) • e) := by rw [← lie_skew, he]
  have fh : ⁅f, h⁆ = (2 : ℂ) • f := by rw [← lie_skew, hf, neg_neg]
  have fe : ⁅f, e⁆ = -h := by rw [← lie_skew, ef]
  obtain ⟨a1, a2, a3, a4, a5⟩ := triple_forms t
  have a3' : LieModule.traceForm ℂ L L e h = 0 := by rw [traceForm_comm, a3]
  have a4' : LieModule.traceForm ℂ L L f h = 0 := by rw [traceForm_comm, a4]
  have a6 : LieModule.traceForm ℂ L L f e = LieModule.traceForm ℂ L L e f :=
    traceForm_comm ℂ L L f e
  have h0 : LieModule.traceForm ℂ L L e f ≠ 0 := fun k => hκ (by rw [← a5, k, mul_zero])
  -- the complement is an ideal
  have hI : ∀ m ∈ tripleCompl h e f, ∀ x, ⁅x, m⁆ ∈ tripleCompl h e f := fun m hm x => by
    obtain ⟨p, q, r, hx⟩ := triple_decomp t hκ x
    have k := hQ _ hx m hm
    rw [sub_lie, sub_eq_zero] at k
    obtain ⟨k1, k2, k3⟩ := lie_mem_tripleCompl t hm
    rw [k]
    simp only [add_lie, smul_lie]
    exact Submodule.add_mem _ (Submodule.add_mem _ (Submodule.smul_mem _ _ k1)
      (Submodule.smul_mem _ _ k2)) (Submodule.smul_mem _ _ k3)
  -- the Killing form is zero on the complement
  have hr : ∀ m ∈ tripleCompl h e f, ∀ x, LieModule.traceForm ℂ L L m x = 0 := fun m hm x => by
    obtain ⟨p, q, r, hx⟩ := triple_decomp t hκ x
    obtain ⟨m', em⟩ : ∃ m', m' = x - (p • e + q • f + r • h) := ⟨_, rfl⟩
    rw [← em] at hx
    have ex : x = p • e + q • f + r • h + m' := by rw [em]; abel
    obtain ⟨k1, k2, k3⟩ := mem_tripleCompl.1 hm
    have k4 : LieModule.traceForm ℂ L L m m' = 0 := by
      rw [LieModule.traceForm_apply_apply]
      have : toEnd ℂ L L m ∘ₗ toEnd ℂ L L m' = 0 := LinearMap.ext fun y => by
        change ⁅m, ⁅m', y⁆⁆ = 0
        rw [← lie_skew m', lie_neg, hQ m hm _ (hI m' hx y), neg_zero]
      rw [this, map_zero]
    rw [ex]
    simp only [map_add, map_smul, traceForm_comm ℂ L L m e, traceForm_comm ℂ L L m f,
      traceForm_comm ℂ L L m h, k1, k2, k3, k4, smul_zero, add_zero]
  -- the projection to the complement
  let D₀ : Module.End ℂ L := LinearMap.id -
    ((LieModule.traceForm ℂ L L e f)⁻¹ • (LieModule.traceForm ℂ L L f).smulRight e +
      (LieModule.traceForm ℂ L L e f)⁻¹ • (LieModule.traceForm ℂ L L e).smulRight f +
      (LieModule.traceForm ℂ L L h h)⁻¹ • (LieModule.traceForm ℂ L L h).smulRight h)
  have D₀v : ∀ x, D₀ x = x -
      ((LieModule.traceForm ℂ L L e f)⁻¹ • LieModule.traceForm ℂ L L f x • e +
      (LieModule.traceForm ℂ L L e f)⁻¹ • LieModule.traceForm ℂ L L e x • f +
      (LieModule.traceForm ℂ L L h h)⁻¹ • LieModule.traceForm ℂ L L h x • h) := fun _ => rfl
  have Dm : ∀ m ∈ tripleCompl h e f, D₀ m = m := fun m hm => by
    obtain ⟨k1, k2, k3⟩ := mem_tripleCompl.1 hm
    rw [D₀v, k1, k2, k3]; simp
  have De : D₀ e = 0 := by
    rw [D₀v, a6, a1, a3, smul_smul, inv_mul_cancel₀ h0]; simp
  have Df : D₀ f = 0 := by
    rw [D₀v, a2, a4, smul_smul, smul_smul, inv_mul_cancel₀ h0]; simp
  have Dh : D₀ h = 0 := by
    rw [D₀v, a3', a4', smul_smul, smul_smul, smul_smul, inv_mul_cancel₀ hκ]; simp
  have dec : ∀ x, ∃ p q r : ℂ, ∃ m ∈ tripleCompl h e f, x = p • e + q • f + r • h + m := fun x => by
    obtain ⟨p, q, r, hm⟩ := triple_decomp t hκ x
    exact ⟨p, q, r, _, hm, by abel⟩
  have Ds : ∀ p q r : ℂ, D₀ (p • e + q • f + r • h) = 0 := fun p q r => by
    simp only [map_add, map_smul, De, Df, Dh, smul_zero, add_zero]
  have hD₀ : ∀ x y, D₀ ⁅x, y⁆ = ⁅D₀ x, y⁆ + ⁅x, D₀ y⁆ := fun x y => by
    obtain ⟨p, q, r, m, hm, rfl⟩ := dec x
    obtain ⟨p', q', r', m', hm', rfl⟩ := dec y
    obtain ⟨u, du⟩ : ∃ u, u = p • e + q • f + r • h := ⟨_, rfl⟩
    obtain ⟨u', du'⟩ : ∃ u', u' = p' • e + q' • f + r' • h := ⟨_, rfl⟩
    have uu : ⁅u, u'⁆ = (2 * (r * p' - p * r')) • e + (2 * (q * r' - r * q')) • f +
        (p * q' - q * p') • h := by
      rw [du, du']
      simp only [add_lie, lie_add, smul_lie, lie_smul, lie_self, he, hf, ef, eh, fh, fe]
      module
    have k1 : D₀ ⁅u, u'⁆ = 0 := by rw [uu, Ds]
    have k2 := Dm _ (hI m' hm' u)
    have k3 : D₀ ⁅m, u'⁆ = ⁅m, u'⁆ := by
      rw [← lie_skew, map_neg, Dm _ (hI m hm u')]
    have k4 := hQ m hm m' hm'
    rw [← du, ← du']
    have e1 : D₀ u = 0 := by rw [du, Ds]
    have e2 : D₀ u' = 0 := by rw [du', Ds]
    simp only [map_add, add_lie, lie_add, k1, k2, k3, k4, e1, e2, Dm m hm, Dm m' hm', add_zero,
      zero_add]
  have tD₀ : LinearMap.trace ℂ L D₀ = 4 := by
    have P : LinearMap.IsProj (tripleCompl h e f) D₀ := ⟨fun x => by
      obtain ⟨p, q, r, m, hm, rfl⟩ := dec x
      rwa [map_add, Ds, zero_add, Dm m hm], Dm⟩
    have d := finrank_tripleCompl_add t hκ
    rw [P.trace, show finrank ℂ (tripleCompl h e f) = 4 by omega]
    norm_num
  -- correct it by an inner derivation
  obtain ⟨p, q, r, v, hv, rfl⟩ := dec a
  have c0 : r ^ 2 + p * q ≠ 0 := fun k => ha (by
    have v1 := hr v hv
    have v2 : ∀ x, LieModule.traceForm ℂ L L x v = 0 := fun x => by rw [traceForm_comm, v1]
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, v1, v2, a1, a2, a3, a4,
      a3', a4', a6, smul_eq_mul]
    linear_combination (LieModule.traceForm ℂ L L h h) * k + (p * q) * a5)
  obtain ⟨w, hw, e1⟩ := hs p q r c0 v hv
  refine ⟨D₀ + toEnd ℂ L L w, fun x y => ?_, ?_, ?_⟩
  · simp only [LinearMap.add_apply, LieModule.toEnd_apply_apply, hD₀, leibniz_lie w x y, add_lie,
      lie_add]
    abel
  · rw [LinearMap.add_apply, map_add D₀, Ds, zero_add, Dm v hv]
    change v + ⁅w, _⁆ = 0
    rw [lie_add, hQ w hw v hv, add_zero, ← lie_skew, e1, add_neg_cancel]
  · have : IsNilpotent (toEnd ℂ L L w) := ⟨2, LinearMap.ext fun y => by
      rw [pow_two]
      change ⁅w, ⁅w, y⁆⁆ = 0
      rw [← lie_skew w y, lie_neg, hQ w hw _ (hI w hw y), neg_zero]⟩
    rw [map_add, tD₀, (LinearMap.isNilpotent_trace_of_isNilpotent this).eq_zero, add_zero]

end Complex

section Real

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

omit [FiniteDimensional ℝ L] in
/-- The complexification of a Lie algebra that is spanned by its brackets is spanned by its
brackets. -/
theorem span_brackets_baseChange
    (hL : Submodule.span ℝ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) :
    Submodule.span ℂ {z : ℂ ⊗[ℝ] L | ∃ x y : ℂ ⊗[ℝ] L, ⁅x, y⁆ = z} = ⊤ := by
  obtain ⟨S, hS⟩ : ∃ S, S = Submodule.span ℂ {z : ℂ ⊗[ℝ] L | ∃ x y : ℂ ⊗[ℝ] L, ⁅x, y⁆ = z} :=
    ⟨_, rfl⟩
  have k : ∀ v : L, (1 : ℂ) ⊗ₜ[ℝ] v ∈ S := fun v => by
    have : v ∈ Submodule.span ℝ {z : L | ∃ x y : L, ⁅x, y⁆ = z} := by rw [hL]; trivial
    induction this using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨x, y, rfl⟩ := hx
      rw [hS]
      exact Submodule.subset_span ⟨(1 : ℂ) ⊗ₜ[ℝ] x, (1 : ℂ) ⊗ₜ[ℝ] y, by
        rw [LieAlgebra.ExtendScalars.bracket_tmul, mul_one]⟩
    | zero => rw [TensorProduct.tmul_zero]; exact zero_mem _
    | add x y _ _ hx hy => rw [TensorProduct.tmul_add]; exact add_mem hx hy
    | smul r x _ hx =>
      have : (1 : ℂ) ⊗ₜ[ℝ] (r • x) = (r : ℂ) • ((1 : ℂ) ⊗ₜ[ℝ] x) := by
        rw [TensorProduct.tmul_smul, TensorProduct.smul_tmul', TensorProduct.smul_tmul',
          Complex.real_smul, smul_eq_mul]
      rw [this]; exact Submodule.smul_mem _ _ hx
  rw [← hS, Submodule.eq_top_iff']
  intro x
  induction x using TensorProduct.induction_on with
  | zero => exact zero_mem _
  | add x y hx hy => exact add_mem hx hy
  | tmul c v =>
    have : c ⊗ₜ[ℝ] v = c • ((1 : ℂ) ⊗ₜ[ℝ] v) := by
      rw [TensorProduct.smul_tmul', smul_eq_mul, mul_one]
    rw [this]; exact Submodule.smul_mem _ _ (k v)

/-- A real Lie algebra of dimension 7 that is spanned by its brackets has center zero. -/
theorem center_eq_zero_of_finrank_seven_real (h7 : finrank ℝ L = 7)
    (hL : Submodule.span ℝ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) {a : L}
    (ha : ∀ y : L, ⁅a, y⁆ = 0) : a = 0 := by
  have k := center_eq_zero_of_finrank_seven (L := ℂ ⊗[ℝ] L) (by rw [finrank_baseChange, h7])
    (span_brackets_baseChange hL) (a := (1 : ℂ) ⊗ₜ[ℝ] a) fun y => by
      induction y using TensorProduct.induction_on with
      | zero => rw [lie_zero]
      | add x y hx hy => rw [lie_add, hx, hy, add_zero]
      | tmul c v => rw [LieAlgebra.ExtendScalars.bracket_tmul, ha, TensorProduct.tmul_zero]
  have b := finBasis ℝ L
  refine b.repr.map_eq_zero_iff.1 (Finsupp.ext fun i => ?_)
  have := b.baseChange_repr_tmul ℂ 1 a i
  rw [k, map_zero, Finsupp.zero_apply] at this
  simpa using this.symm

/-- **A real Lie algebra of dimension 7 that is spanned by its brackets has a derivation of
trace 4** that is zero at a given element `a` with `κ(a, a) ≠ 0`. It is the real part of the
complex one. -/
theorem exists_derivation_of_finrank_seven_real (h7 : finrank ℝ L = 7)
    (hL : Submodule.span ℝ {z : L | ∃ x y : L, ⁅x, y⁆ = z} = ⊤) {a : L}
    (ha : LinearMap.trace ℝ L (toEnd ℝ L L a ∘ₗ toEnd ℝ L L a) ≠ 0) :
    ∃ D : Module.End ℝ L, (∀ x y, D ⁅x, y⁆ = ⁅D x, y⁆ + ⁅x, D y⁆) ∧ D a = 0 ∧
      LinearMap.trace ℝ L D = 4 := by
  have ha' : LieModule.traceForm ℂ (ℂ ⊗[ℝ] L) (ℂ ⊗[ℝ] L) ((1 : ℂ) ⊗ₜ[ℝ] a)
      ((1 : ℂ) ⊗ₜ[ℝ] a) ≠ (0 : ℂ) := by
    have e : toEnd ℂ (ℂ ⊗[ℝ] L) (ℂ ⊗[ℝ] L) ((1 : ℂ) ⊗ₜ[ℝ] a) = (toEnd ℝ L L a).baseChange ℂ := by
      refine TensorProduct.AlgebraTensorModule.curry_injective (LinearMap.ext_ring
        (LinearMap.ext fun v => ?_))
      change ⁅(1 : ℂ) ⊗ₜ[ℝ] a, (1 : ℂ) ⊗ₜ[ℝ] v⁆ = (1 : ℂ) ⊗ₜ[ℝ] ⁅a, v⁆
      rw [LieAlgebra.ExtendScalars.bracket_tmul, mul_one]
    rw [LieModule.traceForm_apply_apply, e, ← LinearMap.baseChange_comp, LinearMap.trace_baseChange]
    exact fun k => ha (by simpa using k)
  obtain ⟨D, hD, Da, tD⟩ := exists_derivation_of_finrank_seven (L := ℂ ⊗[ℝ] L)
    (by rw [finrank_baseChange, h7]) (span_brackets_baseChange hL) ha'
  -- the real part
  let ρ : ℂ ⊗[ℝ] L →ₗ[ℝ] L := (TensorProduct.lid ℝ L).toLinearMap ∘ₗ Complex.reLm.rTensor L
  have hρ : ∀ (c : ℂ) (v : L), ρ (c ⊗ₜ[ℝ] v) = c.re • v := fun _ _ => rfl
  have l1 : ∀ (x : L) (w : ℂ ⊗[ℝ] L), ρ ⁅(1 : ℂ) ⊗ₜ[ℝ] x, w⁆ = ⁅x, ρ w⁆ := fun x w => by
    induction w using TensorProduct.induction_on with
    | zero => exact (congrArg ρ (lie_zero ((1 : ℂ) ⊗ₜ[ℝ] x))).trans (by rw [map_zero, lie_zero])
    | add y z hy hz =>
      refine (congrArg ρ (lie_add ((1 : ℂ) ⊗ₜ[ℝ] x) y z)).trans ?_
      rw [map_add, map_add, lie_add, ← hy, ← hz]
    | tmul c v => rw [LieAlgebra.ExtendScalars.bracket_tmul, one_mul, hρ, hρ, lie_smul]
  let D' : Module.End ℝ L := ρ ∘ₗ D.restrictScalars ℝ ∘ₗ TensorProduct.mk ℝ ℂ L 1
  have D'v : ∀ x, D' x = ρ (D ((1 : ℂ) ⊗ₜ[ℝ] x)) := fun _ => rfl
  refine ⟨D', fun x y => ?_, by rw [D'v, Da, map_zero], ?_⟩
  · have : (1 : ℂ) ⊗ₜ[ℝ] ⁅x, y⁆ = ⁅(1 : ℂ) ⊗ₜ[ℝ] x, (1 : ℂ) ⊗ₜ[ℝ] y⁆ := by
      rw [LieAlgebra.ExtendScalars.bracket_tmul, mul_one]
    rw [D'v, D'v, D'v, this, hD, map_add, l1, ← lie_skew _ ((1 : ℂ) ⊗ₜ[ℝ] y), map_neg, l1,
      lie_skew]
  · let b := finBasis ℝ L
    have l2 : ∀ (w : ℂ ⊗[ℝ] L) i, b.repr (ρ w) i = ((b.baseChange ℂ).repr w i).re := fun w i => by
      induction w using TensorProduct.induction_on with
      | zero => simp
      | add x y hx hy =>
        rw [map_add, map_add, map_add, Finsupp.add_apply, Finsupp.add_apply, hx, hy, Complex.add_re]
      | tmul c v =>
        rw [hρ, Basis.baseChange_repr_tmul, map_smul, Finsupp.smul_apply, smul_eq_mul,
          Complex.smul_re, smul_eq_mul, mul_comm]
    have e1 := trace_eq_sum_coord (b.baseChange ℂ) D
    rw [tD] at e1
    have e2 := congrArg Complex.re e1
    rw [Complex.re_sum] at e2
    rw [trace_eq_sum_coord b]
    refine (Finset.sum_congr rfl fun i _ => ?_).trans (e2.symm.trans (by norm_num))
    rw [D'v, l2, Basis.baseChange_apply]

end Real

end MathlibExt.ThreeSymmetric
