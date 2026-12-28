/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.BringsSurface.BringForms.LoopIntegral
import QOU.Transcendental.BringsSurface.BringOrientation.FixedPointDerivative
import QOU.Transcendental.BringsSurface.BringOrientation.OrientationSign

/-!
# The orientation of the chambers

`K.IsClockwise o` says that in the orientation `o` the sides of the triangles follow one another
clockwise on the complex curve. It is stated at the corners of order 5: two steps around the corner
are a holomorphic map that fixes the corner with the derivative `exp (-2πi/5)`. The intersection
number of `Sides.crossing` then counts a crossing from left to right as `+1`, as for the coordinate
axes of the complex plane.

For Bring's curve this is the orientation `o` for which `± α/β` lies in the upper half plane.

Archimedean step: T3 `ChamberIntegrals.isClockwise`
-/

set_option autoImplicit false

open Equiv ComplexConjugate

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.TriangleSides QOU.Core.AngledGluing

namespace RiemannSurfaceField

/-- **The sides of the triangles follow one another clockwise.** Two steps around a corner of order
5 are a rotation by `-2π/5`. -/
def ChamberTriangulation.IsClockwise {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]
    (K : ChamberTriangulation X) (o : Bool) : Prop :=
  ∀ i, ∃ φ : X → X, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ ∧
    (∀ t, φ (K.T i t) = K.T ((sides o).around ((sides o).around (i, 0))).1 t) ∧
    φ (K.T i (cor 0)) = K.T i (cor 0) ∧
    HasMFDerivAt 𝓘(ℂ) 𝓘(ℂ) φ (K.T i (cor 0))
      (Complex.exp (-(2 * Real.pi * Complex.I / 5)) • ContinuousLinearMap.id ℂ ℂ : ℂ →L[ℂ] ℂ)

theorem around_around (o : Bool) (i : Fin 240) : ((sides o).around ((sides o).around (i, 0))).1 =
    if sg i = o then nb 2 (nb 1 i) else nb 1 (nb 2 i) := by
  cases o <;> cases h : sg i <;>
    simp [Sides.around, sides, sg_nb, h]

variable {X : CompactRiemannSurface} {B : BringSetup X} (I : ChamberIntegrals B)

theorem ChamberIntegrals.isClockwise {o : Bool}
    (ho : 0 < ((if o then -1 else 1) * I.α / I.β).im) : B.triangulation.IsClockwise o := by
  obtain ⟨l, ⟨c, hc, hF⟩, hl⟩ := I.sign_im_ratio
  have hlo : (if o then conj l else l) = Complex.exp (-(2 * Real.pi * Complex.I / 5)) := by
    have hconj : conj (Complex.exp (2 * Real.pi * Complex.I / 5)) =
        Complex.exp (-(2 * Real.pi * Complex.I / 5)) := by
      rw [← Complex.exp_conj, show (2 * Real.pi * Complex.I / 5 : ℂ) = ((2 * Real.pi / 5 : ℝ) : ℂ) *
          Complex.I by
        push_cast; ring, map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]
    cases o
    · simp only [Bool.false_eq_true, if_false, one_mul] at ho ⊢
      rcases hl with ⟨-, h⟩ | ⟨e, -⟩
      · exact absurd ho (not_lt.2 h.le)
      · exact e
    · simp only [if_true, neg_mul, one_mul, neg_div, Complex.neg_im] at ho ⊢
      rcases hl with ⟨e, -⟩ | ⟨-, h⟩
      · rw [e, hconj]
      · exact absurd ho (not_lt.2 (neg_nonpos.2 h.le))
  have hl5 : l ^ 5 = 1 := by
    have h0 : Complex.exp (2 * Real.pi * Complex.I / 5) ^ 5 = 1 := by
      rw [← Complex.exp_nat_mul, ← Complex.exp_two_pi_mul_I]; congr 1; push_cast; ring
    rcases hl with ⟨e, -⟩ | ⟨e, -⟩
    · rw [e, h0]
    · rw [e, Complex.exp_neg, inv_pow, h0, inv_one]
  have hll : conj l = l ^ 4 := by
    have h1 : l * conj l = 1 := by
      rw [Complex.mul_conj, Complex.normSq_eq_norm_sq,
        Complex.norm_eq_one_of_pow_eq_one hl5 (by norm_num)]
      simp
    linear_combination (norm := ring_nf) l ^ 4 * h1 - conj l * hl5
  intro i
  set l' := if sg i then conj l else l with hl'
  have hl5' : l' ^ 5 = 1 := by
    rw [hl']
    split
    · rw [← map_pow, hl5, map_one]
    · exact hl5
  -- the coordinates at the corner of the chamber
  obtain ⟨d, hq⟩ : ∃ d : ℂ, ∀ j,
      B.F (B.triangulation.T i (cor 0)) (B.triangulation.T i (cor 0)) (pm i j) =
        d * ![l' ^ 2, 1, l' ^ 4, l' ^ 3, l'] j := by
    have hT : B.triangulation.T i (cor 0) =
        B.S.act (pm i) (if sg i then B.S.kappa (B.s (cor 0)) else B.s (cor 0)) := by
      show B.S.curvePoint B.s i (cor 0) = _
      rw [Symmetries.curvePoint]
    have hw : ∃ d : ℂ, B.F (if sg i then B.S.kappa (B.s (cor 0)) else B.s (cor 0))
        (if sg i then B.S.kappa (B.s (cor 0)) else B.s (cor 0)) =
        d • ![l' ^ 2, 1, l' ^ 4, l' ^ 3, l'] := by
      rw [hl']
      cases sg i
      · exact ⟨c, hF⟩
      · obtain ⟨d, -, h⟩ := B.S.kappa_spec (B.s (cor 0))
        refine ⟨d * conj c, h.trans ?_⟩
        rw [hF]
        funext j
        fin_cases j <;> simp [conjugate, mul_assoc]
    obtain ⟨d, hw⟩ := hw
    obtain ⟨d', -, h⟩ := B.S.act_spec (pm i) (if sg i then B.S.kappa (B.s (cor 0)) else B.s (cor 0))
    refine ⟨d' * d, fun j => ?_⟩
    rw [hT]
    refine (congrFun h (pm i j)).trans ?_
    rw [hw]
    show d' * (d * (![l' ^ 2, 1, l' ^ 4, l' ^ 3, l'] : Fin 5 → ℂ) ((pm i)⁻¹ (pm i j))) = _
    rw [Perm.inv_apply_self, mul_assoc]
  set m := ((sides o).around ((sides o).around (i, 0))).1 with hm
  set e : Perm (Fin 5) := if sg i = o then s4 * s2 else s2 * s4 with he
  have hpm : pm m = pm i * e := by
    rw [hm, around_around, he]
    split
    · rw [pm_nb, pm_nb, mul_assoc]; rfl
    · rw [pm_nb, pm_nb, mul_assoc]; rfl
  have hsg : sg m = sg i := by
    rw [hm, around_around]
    split <;> rw [sg_nb, sg_nb, Bool.not_not]
  have hwt : wt 0 m = wt 0 i := by
    rw [hm, around_around]
    split <;> rw [wt_nb _ _ (by decide), wt_nb _ _ (by decide)]
  have hact : ∀ t, B.S.act (pm i * e * (pm i)⁻¹) (B.triangulation.T i t) = B.triangulation.T m t :=
    fun t => by
      show B.S.act _ (B.S.curvePoint B.s i t) = B.S.curvePoint B.s m t
      rw [Symmetries.curvePoint, Symmetries.curvePoint, ← (B.model.act_laws B.S).2.1, hpm, hsg,
        inv_mul_cancel_right]
  have hfix : B.S.act (pm i * e * (pm i)⁻¹) (B.triangulation.T i (cor 0)) =
      B.triangulation.T i (cor 0) := by
    rw [hact]
    refine (B.triangulation.eq_iff _ _ _ _).2 ⟨rfl, fun k hk => ?_⟩
    obtain rfl : k = 0 := by
      by_contra h
      exact hk.ne' (corner_ne (R := ℝ) (k := 0) h)
    exact hwt
  refine ⟨_, B.diff _, hact, hfix, ?_⟩
  rw [← hlo]
  refine B.hasMFDerivAt_act ?_ hfix fun j => ?_
  · rw [Perm.sign_mul, Perm.sign_mul, Perm.sign_inv, mul_right_comm, Int.units_mul_self, one_mul,
      he]
    split <;> decide
  · obtain ⟨j, rfl⟩ := (pm i).surjective j
    have h1 : (pm i * e * (pm i)⁻¹)⁻¹ (pm i j) = pm i (e⁻¹ j) := by
      simp [mul_inv_rev]
    rw [h1, hq, hq]
    have h2 : (sg i = o ∧ (if o then conj l else l) = l') ∨
        (sg i ≠ o ∧ (if o then conj l else l) = l' ^ 4) := by
      rw [hl']
      cases o <;> cases sg i
      · exact Or.inl ⟨rfl, rfl⟩
      · refine Or.inr ⟨by decide, ?_⟩
        simp only [Bool.false_eq_true, if_false, if_true]
        rw [hll]
        linear_combination (-l * (l ^ 10 + l ^ 5 + 1)) * hl5
      · exact Or.inr ⟨by decide, hll⟩
      · exact Or.inl ⟨rfl, rfl⟩
    rcases h2 with ⟨h, e1⟩ | ⟨h, e1⟩
    · rw [e1, he, if_pos h]
      have k : ∀ j : Fin 5, (s4 * s2)⁻¹ j = ![3, 4, 1, 2, 0] j := by decide
      rw [k]
      fin_cases j
      · show d * l' ^ 3 = l' * (d * l' ^ 2); ring
      · show d * l' = l' * (d * 1); ring
      · show d * 1 = l' * (d * l' ^ 4); linear_combination -d * hl5'
      · show d * l' ^ 4 = l' * (d * l' ^ 3); ring
      · show d * l' ^ 2 = l' * (d * l'); ring
    · rw [e1, he, if_neg h]
      have k : ∀ j : Fin 5, (s2 * s4)⁻¹ j = ![4, 2, 3, 0, 1] j := by decide
      rw [k]
      fin_cases j
      · show d * l' = l' ^ 4 * (d * l' ^ 2); linear_combination -(d * l') * hl5'
      · show d * l' ^ 4 = l' ^ 4 * (d * 1); ring
      · show d * l' ^ 3 = l' ^ 4 * (d * l' ^ 4); linear_combination -(d * l' ^ 3) * hl5'
      · show d * l' ^ 2 = l' ^ 4 * (d * l' ^ 3); linear_combination -(d * l' ^ 2) * hl5'
      · show d * 1 = l' ^ 4 * (d * l'); linear_combination -d * hl5'

end RiemannSurfaceField
