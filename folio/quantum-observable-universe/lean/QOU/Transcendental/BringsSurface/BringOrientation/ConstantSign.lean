/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.ChamberValues
import QOU.Transcendental.BringsSurface.BringForms.ZeroSet
import QOU.Transcendental.BringsSurface.BringOrientation.GrowTogether
import QOU.Transcendental.BringsSurface.BringOrientation.PrimitiveConj
import QOU.Transcendental.BringsSurface.BringOrientation.SideCoordinates

/-!
# The sign of an integral along a side of the fundamental triangle

The integral of the form of `x₁` is real along the third side of the fundamental triangle. If the
real part of the ratio of a linear form to `x₁` has no zero on this side, then its sign at the first
corner is the sign of the product of the two integrals along the side.

Archimedean step: T3 `ChamberIntegrals.sign_of_ratio`
-/

set_option autoImplicit false

open Filter Topology Set ComplexConjugate MathlibExt.BringResidueForm

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable MathlibExt.FormPrimitive
    QOU.Brings.TriangleSides

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

theorem ChamberIntegrals.Q_eq (j : Fin 5) (t : Tri) : I.Q j t = conj (I.P j t) := by
  haveI : PreconnectedSpace Tri :=
    isPreconnected_iff_preconnectedSpace.1 (convex_stdSimplex ℝ (Fin 3)).isPreconnected
  have hk : Continuous fun t : Tri => B.S.kappa (B.s t) :=
    (B.model.continuous_symmetries B.S).2.comp B.cont
  have h := (I.hQ j).sub_eq hk (B.isPrimAlong_conj (I.hP j)) t (cor 0)
  rw [(I.zero j).1, (I.zero j).2, map_zero, sub_zero] at h
  exact sub_eq_zero.1 h

/-- The third side, from the first corner to the second. -/
noncomputable def sideT (u : ℝ) : Tri :=
  ⟨AffineMap.lineMap (corner ℝ 0) (corner ℝ 1) (projIcc 0 1 zero_le_one u : ℝ),
    (convex_stdSimplex ℝ (Fin 3)).lineMap_mem (corner_mem 0) (corner_mem 1)
        (projIcc 0 1 zero_le_one u).2⟩

theorem sideT_apply {u : ℝ} (hu : u ∈ Icc (0 : ℝ) 1) :
    (sideT u).1 0 = 1 - u ∧ (sideT u).1 2 = 0 := by
  simp [sideT, projIcc_of_mem zero_le_one hu, AffineMap.lineMap_apply, corner]
  ring

theorem continuous_sideT : Continuous sideT :=
  Continuous.subtype_mk (AffineMap.lineMap_continuous.comp
    (continuous_subtype_val.comp continuous_projIcc)) _

theorem sideT_zero : sideT 0 = cor 0 := Subtype.ext (by simp [sideT, cor])

theorem sideT_one : sideT 1 = cor 1 := Subtype.ext (by simp [sideT, cor])

theorem ChamberIntegrals.sign_of_ratio (a : Fin 5 → ℂ)
    (ha : ∀ u ∈ Ico (0 : ℝ) 1, ((∑ j, a j * B.F (B.s (sideT u)) (B.s (sideT u)) j) /
      B.F (B.s (sideT u)) (B.s (sideT u)) 1).re ≠ 0) :
    0 < ((∑ j, a j * B.F (B.s (cor 0)) (B.s (cor 0)) j) / B.F (B.s (cor 0)) (B.s (cor 0)) 1).re *
      ((I.P 1 (cor 1)).re * (∑ j, a j * I.P j (cor 1)).re) := by
  have hf : Continuous fun u => B.s (sideT u) := B.cont.comp continuous_sideT
  have hx : ∀ u ∈ Ico (0 : ℝ) 1, B.F (B.s (sideT u)) (B.s (sideT u)) 1 ≠ 0 := fun u hu =>
    B.coord_one_ne (sideT u).2 (sideT_apply (Ico_subset_Icc_self hu)).2 fun h =>
      (sub_pos.2 hu.2).ne' ((sideT_apply (Ico_subset_Icc_self hu)).1.symm.trans h)
  have hinj : InjOn (fun u => B.s (sideT u)) (Icc 0 1) := fun u hu v hv e => by
    have h1 := (B.tri (sideT u) (sideT u).2).1
    have h2 := (B.tri (sideT v) (sideT v).2).1
    have e' : B.s (sideT u) = B.s (sideT v) := e
    rw [e', h2] at h1
    have h3 := (sideT_apply hv).1.symm.trans ((congrFun h1 0).trans (sideT_apply hu).1)
    linarith
  have hre : ∀ u ∈ Icc (0 : ℝ) 1, (I.P 1 (sideT u)).im = 0 := fun u hu => by
    have h1 := I.side2 (sideT u) (sideT_apply hu).2 1
    rw [I.Q_eq] at h1
    exact Complex.conj_eq_iff_im.1 h1
  -- the statement for a positive ratio
  have key : ∀ b : Fin 5 → ℂ, (∀ u ∈ Ico (0 : ℝ) 1,
      0 < ((∑ j, b j * B.F (B.s (sideT u)) (B.s (sideT u)) j) /
        B.F (B.s (sideT u)) (B.s (sideT u)) 1).re) →
      0 < (I.P 1 (cor 1)).re * (∑ j, b j * I.P j (cor 1)).re := fun b hb => by
    have h1 := IsPrimAlong.sum I.hP b
    rw [← B.form_eq_sum b] at h1
    have h2 := B.grow_together hf hinj (h1.comp continuous_sideT) ((I.hP 1).comp continuous_sideT)
        hre hx hb
    simpa [sideT_zero, sideT_one, (I.zero _).1] using h2
  have hcont : ContinuousOn (fun u => ((∑ j, a j * B.F (B.s (sideT u)) (B.s (sideT u)) j) /
      B.F (B.s (sideT u)) (B.s (sideT u)) 1).re) (Ico 0 1) := fun u hu => by
    have h1 := (hasMFDerivAt_ratio B.emb (lin a) (LinearMap.proj 1) (p :=
        B.s (sideT u)) (hx u hu)).continuousAt
    exact (Complex.continuous_re.continuousAt.comp
      (ContinuousAt.comp (f := fun u => B.s (sideT u)) h1 hf.continuousAt)).continuousWithinAt
  have h0 : (0 : ℝ) ∈ Ico (0 : ℝ) 1 := ⟨le_rfl, zero_lt_one⟩
  have hs : ∀ u ∈ Ico (0 : ℝ) 1, ∀ v ∈ Ico (0 : ℝ) 1,
      ((∑ j, a j * B.F (B.s (sideT u)) (B.s (sideT u)) j) / B.F (B.s (sideT u)) (B.s (sideT u))
          1).re < 0 →
      ¬ 0 < ((∑ j, a j * B.F (B.s (sideT v)) (B.s (sideT v)) j) /
        B.F (B.s (sideT v)) (B.s (sideT v)) 1).re := fun u hu v hv h1 h2 => by
    obtain ⟨w, hw, e⟩ := isPreconnected_Ico.intermediate_value hu hv hcont ⟨h1.le, h2.le⟩
    exact ha w hw e
  rw [← sideT_zero]
  rcases lt_or_gt_of_ne (ha 0 h0) with h1 | h1
  · refine mul_pos_of_neg_of_neg h1 ?_
    have h2 := key (fun j => -a j) fun u hu => by
      have h3 := lt_of_le_of_ne (not_lt.1 (hs 0 h0 u hu h1)) (ha u hu)
      simp only [neg_mul, Finset.sum_neg_distrib, neg_div, Complex.neg_re]
      exact neg_pos.2 h3
    simp only [neg_mul, Finset.sum_neg_distrib, Complex.neg_re, mul_neg] at h2
    exact neg_pos.1 h2
  · exact mul_pos h1 (key a fun u hu =>
      lt_of_le_of_ne (not_lt.1 fun h3 => hs u hu 0 h0 h3 h1) (ha u hu).symm)

end RiemannSurfaceField
