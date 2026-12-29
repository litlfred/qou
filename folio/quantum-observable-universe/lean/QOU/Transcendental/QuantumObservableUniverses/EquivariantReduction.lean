/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Topology.Algebra.ConstMulAction

set_option autoImplicit false

/-!
# The rotation of the sphere about its axis

`u1_equivariant_reduction`: the circle acts on `S² = {(w, z) ∈ ℂ × ℝ : |w|² + z² = 1}` by `u • (w, z) = (u w, z)`. The polar angle
`φ = arccos z` identifies the orbit space with `[0, π]`. Without the poles the sphere is the product of the circle and `(0, π)`, with the
rotation acting on the circle. The invariant continuous functions are the continuous functions of `φ`; those of weight `k ≠ 0` vanish at the
poles, and off the poles they are `e^{ikψ} g(φ)`.

Archimedean step: T3 `u1_equivariant_reduction`
-/

open Set Topology MulAction

namespace QOU.U1Reduction

/-- The sphere in `ℂ × ℝ`. -/
def S2 : Type := {p : ℂ × ℝ // Complex.normSq p.1 + p.2 ^ 2 = 1}

namespace S2

noncomputable instance : TopologicalSpace S2 := instTopologicalSpaceSubtype

instance : T2Space S2 := inferInstanceAs (T2Space {p : ℂ × ℝ // Complex.normSq p.1 + p.2 ^ 2 = 1})

/-- The coordinate `w`. -/
def w (p : S2) : ℂ := p.1.1

/-- The height `z`. -/
def z (p : S2) : ℝ := p.1.2

/-- The rotation `u • (w, z) = (u w, z)`. -/
instance : MulAction Circle S2 where
  smul u p := ⟨(u * p.1.1, p.1.2), by
    have := p.2
    simp only [map_mul, Circle.normSq_coe, one_mul]
    exact this⟩
  one_smul p := Subtype.ext (Prod.ext (one_mul _) rfl)
  mul_smul u v p := Subtype.ext (Prod.ext (by change ((u * v : Circle) : ℂ) * p.1.1 = u * (v * p.1.1); rw [Circle.coe_mul, mul_assoc]) rfl)

/-- The polar angle `φ = arccos z`. -/
noncomputable def polar (p : S2) : Icc (0 : ℝ) Real.pi := ⟨Real.arccos p.z, Real.arccos_nonneg _, Real.arccos_le_pi _⟩

/-- The sphere without its poles. -/
def Off : Type := {p : S2 // p.z ^ 2 < 1}

noncomputable instance : TopologicalSpace Off := instTopologicalSpaceSubtype

end S2

open S2

/-- **`prop:u1-equivariant-reduction`, every item.**
1. The polar angle is a homeomorphism from the orbit space to `[0, π]`.
2. The fixed points are the two poles, and the action is free off the poles.
3. Off the poles, `(w, z) ↦ (w / |w|, arccos z)` is a homeomorphism to the product of the circle and `(0, π)`, and the rotation acts on the
   first factor by multiplication.
4. The invariant continuous functions are the functions `g(φ)` with `g` continuous on `[0, π]`, and `g` is unique.
5. A continuous function of weight `k ≠ 0` vanishes at the poles. Off the poles, the continuous functions of weight `k` are the functions
   `(w / |w|)^k g(φ)` with `g` continuous on `(0, π)`, and `g` is unique. -/
theorem u1_equivariant_reduction :
    (∃ H : orbitRel.Quotient Circle S2 ≃ₜ Icc (0 : ℝ) Real.pi, ∀ p : S2, H (Quotient.mk _ p) = p.polar) ∧
    ((∀ p : S2, (∀ u : Circle, u • p = p) ↔ p.z = 1 ∨ p.z = -1) ∧ ∀ p : S2, p.z ^ 2 < 1 → ∀ u : Circle, u • p = p → u = 1) ∧
    ∃ E : Off ≃ₜ Circle × Ioo (0 : ℝ) Real.pi, (∀ p, ((E p).1 : ℂ) = p.1.w / ‖p.1.w‖ ∧ ((E p).2 : ℝ) = p.1.polar) ∧
      (∀ (u : Circle) (p p' : Off), p'.1 = u • p.1 → E p' = (u * (E p).1, (E p).2)) ∧
      (∀ f : C(S2, ℂ), (∀ (u : Circle) p, f (u • p) = f p) ↔ ∃! g : C(Icc (0 : ℝ) Real.pi, ℂ), ∀ p, f p = g p.polar) ∧
      ∀ k : ℤ, (k ≠ 0 → ∀ f : S2 → ℂ, (∀ (u : Circle) p, f (u • p) = (u : ℂ) ^ k * f p) → ∀ p : S2, p.z = 1 ∨ p.z = -1 → f p = 0) ∧
        ∀ f : C(Off, ℂ), (∀ (u : Circle) (p p' : Off), p'.1 = u • p.1 → f p' = (u : ℂ) ^ k * f p) ↔
          ∃! g : C(Ioo (0 : ℝ) Real.pi, ℂ), ∀ p, f p = ((E p).1 : ℂ) ^ k * g (E p).2 := by
  have hwc : Continuous S2.w := continuous_fst.comp continuous_subtype_val
  have hzc : Continuous S2.z := continuous_snd.comp continuous_subtype_val
  have heq : ∀ p : S2, Complex.normSq p.w + p.z ^ 2 = 1 := fun p => p.2
  have hext : ∀ p q : S2, p.w = q.w → p.z = q.z → p = q := fun p q h1 h2 => Subtype.ext (Prod.ext h1 h2)
  have hsw : ∀ (u : Circle) (p : S2), (u • p).w = u * p.w := fun _ _ => rfl
  have hsz : ∀ (u : Circle) (p : S2), (u • p).z = p.z := fun _ _ => rfl
  have hz1 : ∀ p : S2, -1 ≤ p.z ∧ p.z ≤ 1 := fun p => by
    have h0 := Complex.normSq_nonneg p.w
    have h1 := heq p
    constructor <;> nlinarith
  have hcos : ∀ p : S2, Real.cos p.polar = p.z := fun p => Real.cos_arccos (hz1 p).1 (hz1 p).2
  have hpc : Continuous S2.polar := (Real.continuous_arccos.comp hzc).subtype_mk _
  have hpz : ∀ p q : S2, p.polar = q.polar → p.z = q.z := fun p q h => by rw [← hcos, ← hcos, h]
  -- the orbits are the level sets of the height
  have horb : ∀ p q : S2, p.z = q.z → ∃ u : Circle, u • q = p := fun p q h => by
    have hn : Complex.normSq p.w = Complex.normSq q.w := by
      have h1 := heq p; have h2 := heq q; rw [h] at h1; linarith
    by_cases h0 : q.w = 0
    · refine ⟨1, hext _ _ ?_ h.symm⟩
      rw [h0, map_zero, Complex.normSq_eq_zero] at hn
      rw [hsw, h0, hn, mul_zero]
    · have hq : ‖q.w‖ ≠ 0 := norm_ne_zero_iff.2 h0
      have h3 : ‖p.w / q.w‖ = 1 := by
        rw [norm_div, div_eq_one_iff_eq hq, ← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), ← Complex.normSq_eq_norm_sq, hn,
          Complex.normSq_eq_norm_sq]
      exact ⟨⟨p.w / q.w, mem_sphere_zero_iff_norm.2 h3⟩, hext _ _ (div_mul_cancel₀ _ h0) h.symm⟩
  have hsurj : ∀ φ : Icc (0 : ℝ) Real.pi, ∃ p : S2, p.polar = φ ∧ p.w = (Real.sin φ : ℂ) := fun φ => by
    refine ⟨⟨((Real.sin φ : ℝ), Real.cos φ), ?_⟩, Subtype.ext (Real.arccos_cos φ.2.1 φ.2.2), rfl⟩
    rw [Complex.normSq_ofReal]
    linear_combination Real.sin_sq_add_cos_sq φ
  haveI : CompactSpace S2 := by
    refine isCompact_iff_compactSpace.1 (Metric.isCompact_of_isClosed_isBounded ?_ ?_)
    · exact isClosed_eq ((Complex.continuous_normSq.comp continuous_fst).add (continuous_snd.pow 2)) continuous_const
    · refine (Metric.isBounded_closedBall (x := (0 : ℂ × ℝ)) (r := 1)).subset fun p hp => ?_
      have h1 := hz1 ⟨p, hp⟩
      have h2 : Complex.normSq p.1 ≤ 1 := by
        have : Complex.normSq p.1 + p.2 ^ 2 = 1 := hp
        nlinarith [sq_nonneg p.2]
      rw [mem_closedBall_zero_iff, Prod.norm_def]
      refine max_le ?_ (abs_le.2 h1)
      rw [Complex.normSq_eq_norm_sq] at h2
      exact (sq_le_one_iff₀ (norm_nonneg _)).1 h2
  -- 1. the orbit space
  let h0 : orbitRel.Quotient Circle S2 → Icc (0 : ℝ) Real.pi := Quotient.lift S2.polar fun p q h => by
    obtain ⟨u, rfl⟩ := h
    rfl
  have hbij : Function.Bijective h0 := by
    refine ⟨fun a b => ?_, fun φ => ?_⟩
    · refine Quotient.inductionOn₂ a b fun p q h => Quotient.sound ?_
      obtain ⟨u, hu⟩ := horb p q (hpz p q h)
      exact ⟨u, hu⟩
    · obtain ⟨p, hp, -⟩ := hsurj φ
      exact ⟨Quotient.mk _ p, hp⟩
  let H : orbitRel.Quotient Circle S2 ≃ₜ Icc (0 : ℝ) Real.pi :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective h0 hbij) (hpc.quotient_lift _)
  have hH : ∀ p : S2, H (Quotient.mk _ p) = p.polar := fun _ => rfl
  -- 2. the poles
  have hpole : ∀ p : S2, p.w = 0 ↔ p.z = 1 ∨ p.z = -1 := fun p => by
    have h1 := heq p
    constructor
    · intro h2
      rw [h2, map_zero, zero_add] at h1
      exact sq_eq_one_iff.1 h1
    · intro h2
      have : p.z ^ 2 = 1 := by rcases h2 with h2 | h2 <;> rw [h2] <;> norm_num
      rw [this] at h1
      exact Complex.normSq_eq_zero.1 (by linarith)
  have hoff : ∀ p : Off, p.1.w ≠ 0 := fun p h => by
    have h1 := heq p.1
    have h2 := p.2
    rw [h, map_zero] at h1
    linarith
  have hfree : ∀ p : S2, p.w ≠ 0 → ∀ u : Circle, u • p = p → u = 1 := fun p h u hu => by
    have h1 := congrArg S2.w hu
    rw [hsw] at h1
    exact Circle.ext ((mul_eq_right₀ h).1 h1)
  -- 3. the sphere without its poles
  have hnorm : ∀ p : S2, ‖p.w‖ = Real.sin p.polar := fun p => by
    have h1 := heq p
    have h2 : Real.sin p.polar = Real.sqrt (1 - p.z ^ 2) := Real.sin_arccos _
    rw [h2, ← h1, add_sub_cancel_right, Complex.normSq_eq_norm_sq, Real.sqrt_sq (norm_nonneg _)]
  have hIoo : ∀ p : Off, (p.1.polar : ℝ) ∈ Ioo (0 : ℝ) Real.pi := fun p => by
    have h1 : 0 < Real.sin p.1.polar := by rw [← hnorm]; exact norm_pos_iff.2 (hoff p)
    refine ⟨lt_of_le_of_ne p.1.polar.2.1 fun h => ?_, lt_of_le_of_ne p.1.polar.2.2 fun h => ?_⟩
    · rw [← h, Real.sin_zero] at h1; exact lt_irrefl _ h1
    · rw [h, Real.sin_pi] at h1; exact lt_irrefl _ h1
  have hunit : ∀ p : Off, ‖p.1.w / ‖p.1.w‖‖ = 1 := fun p => by
    rw [norm_div, Complex.norm_real, norm_norm, div_self (norm_ne_zero_iff.2 (hoff p))]
  let g0 : Circle × Ioo (0 : ℝ) Real.pi → Off := fun x => ⟨⟨((Real.sin x.2 : ℝ) * x.1, Real.cos x.2), by
      rw [map_mul, Complex.normSq_ofReal, Circle.normSq_coe]
      linear_combination Real.sin_sq_add_cos_sq x.2⟩, by
      have h1 := Real.sin_pos_of_mem_Ioo x.2.2
      have h2 := Real.sin_sq_add_cos_sq x.2
      show Real.cos x.2 ^ 2 < 1
      nlinarith⟩
  have hg1 : ∀ x, (g0 x).1.polar = ⟨x.2, Ioo_subset_Icc_self x.2.2⟩ := fun x => Subtype.ext (Real.arccos_cos x.2.2.1.le x.2.2.2.le)
  let E : Off ≃ₜ Circle × Ioo (0 : ℝ) Real.pi :=
    { toFun := fun p => (⟨p.1.w / ‖p.1.w‖, mem_sphere_zero_iff_norm.2 (hunit p)⟩, ⟨p.1.polar, hIoo p⟩)
      invFun := g0
      left_inv := fun p => Subtype.ext (hext _ _ (by
        show ((Real.sin p.1.polar : ℝ) : ℂ) * (p.1.w / ‖p.1.w‖) = p.1.w
        rw [← hnorm, mul_div_cancel₀ _ (Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 (hoff p)))]) (hcos p.1))
      right_inv := fun x => Prod.ext (Circle.ext (by
        have h1 := Real.sin_pos_of_mem_Ioo x.2.2
        show ((Real.sin x.2 : ℝ) : ℂ) * x.1 / ‖((Real.sin x.2 : ℝ) : ℂ) * x.1‖ = x.1
        rw [norm_mul, Circle.norm_coe, mul_one, Complex.norm_real, Real.norm_of_nonneg h1.le,
          mul_div_cancel_left₀ _ (Complex.ofReal_ne_zero.2 h1.ne')])) (Subtype.ext (by
        have h1 := congrArg Subtype.val (hg1 x)
        exact h1))
      continuous_toFun := by
        have h1 : Continuous fun p : Off => p.1.w := hwc.comp continuous_subtype_val
        refine Continuous.prodMk (Continuous.subtype_mk (h1.div (Complex.continuous_ofReal.comp h1.norm) fun p =>
          Complex.ofReal_ne_zero.2 (norm_ne_zero_iff.2 (hoff p))) _) (Continuous.subtype_mk ?_ _)
        exact continuous_subtype_val.comp (hpc.comp continuous_subtype_val)
      continuous_invFun := by
        refine Continuous.subtype_mk (Continuous.subtype_mk (Continuous.prodMk ?_ ?_) _) _
        · exact (Complex.continuous_ofReal.comp (Real.continuous_sin.comp (continuous_subtype_val.comp continuous_snd))).mul
            (continuous_subtype_val.comp continuous_fst)
        · exact Real.continuous_cos.comp (continuous_subtype_val.comp continuous_snd) }
  have hE1 : ∀ p, ((E p).1 : ℂ) = p.1.w / ‖p.1.w‖ := fun _ => rfl
  have hE2 : ∀ p, ((E p).2 : ℝ) = p.1.polar := fun _ => rfl
  have hEr : ∀ (u : Circle) (p p' : Off), p'.1 = u • p.1 → E p' = (u * (E p).1, (E p).2) := fun u p p' h => by
    refine Prod.ext (Circle.ext ?_) (Subtype.ext ?_)
    · rw [Circle.coe_mul, hE1, hE1, h, hsw, norm_mul, Circle.norm_coe, one_mul, mul_div_assoc]
    · rw [hE2, hE2, h]; rfl
  refine ⟨⟨H, hH⟩, ⟨fun p => ⟨fun h => (hpole p).1 ?_, fun h u => ?_⟩, fun p hp => hfree p (hoff ⟨p, hp⟩)⟩, E,
    fun p => ⟨hE1 p, hE2 p⟩, hEr, fun f => ⟨fun hf => ?_, fun ⟨g, hg, _⟩ u p => by rw [hg, hg]; rfl⟩,
    fun k => ⟨fun hk f hf p hp => ?_, fun f =>
    ⟨fun hf => ?_, fun ⟨g, hg, _⟩ u p p' h => ?_⟩⟩⟩
  · by_contra h1
    have h2 := hfree p h1 (Circle.exp Real.pi) (h _)
    have h3 := congrArg (fun u : Circle => (u : ℂ)) h2
    simp only [Circle.coe_exp, Complex.exp_pi_mul_I, Circle.coe_one] at h3
    norm_num at h3
  · refine hext _ _ ?_ rfl
    rw [hsw, (hpole p).2 h, mul_zero]
  · -- the invariant functions
    let f0 : orbitRel.Quotient Circle S2 → ℂ := Quotient.lift f fun p q h => by
      obtain ⟨u, rfl⟩ := h
      exact hf u q
    have hf0 : Continuous f0 := f.continuous.quotient_lift _
    refine ⟨⟨f0 ∘ H.symm, hf0.comp H.symm.continuous⟩, fun p => ?_, fun g hg => ContinuousMap.ext fun φ => ?_⟩
    · show f p = f0 (H.symm p.polar)
      rw [← hH, H.symm_apply_apply]
      rfl
    · obtain ⟨p, rfl, -⟩ := hsurj φ
      show g p.polar = f0 (H.symm p.polar)
      rw [← hH, H.symm_apply_apply, hH, ← hg]
      rfl
  · -- a pole is fixed by a rotation `u` with `u ^ k ≠ 1`
    have h1 := hf (Circle.exp (Real.pi / k)) p
    rw [show Circle.exp (Real.pi / k) • p = p from hext _ _ (by rw [hsw, (hpole p).2 hp, mul_zero]) rfl, Circle.coe_exp,
      ← Complex.exp_int_mul] at h1
    have h2 : (k : ℂ) * (((Real.pi / k : ℝ) : ℂ) * Complex.I) = Real.pi * Complex.I := by
      have : (k : ℂ) ≠ 0 := Int.cast_ne_zero.2 hk
      push_cast
      field_simp
    rw [h2, Complex.exp_pi_mul_I] at h1
    linear_combination h1 / 2
  · -- the functions of weight `k`
    refine ⟨⟨fun φ => f (E.symm (1, φ)), f.continuous.comp (E.symm.continuous.comp (Continuous.prodMk continuous_const continuous_id))⟩,
      fun p => ?_, fun g hg => ContinuousMap.ext fun φ => ?_⟩
    · refine hf (E p).1 (E.symm (1, (E p).2)) p (congrArg Subtype.val (E.injective ?_ : p = ⟨(E p).1 • (E.symm (1, (E p).2)).1,
        (E.symm (1, (E p).2)).2⟩))
      erw [hEr (E p).1 (E.symm (1, (E p).2)) ⟨_, _⟩ rfl, E.apply_symm_apply, mul_one]
    · show g φ = f (E.symm (1, φ))
      rw [hg, E.apply_symm_apply, Circle.coe_one, one_zpow, one_mul]
  · rw [hg, hg, hEr u p p' h, Circle.coe_mul, mul_zpow, mul_assoc]

end QOU.U1Reduction
