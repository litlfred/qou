/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.BringsSurface.CurveTriangulation.ChamberBasis
import QOU.Core.SurfaceCurveReverse
import QOU.Transcendental.BringsSurface.BringForms.ChamberPath
import QOU.Transcendental.BringsSurface.BringForms.PeriodGroup

/-!
# The integrals over the eight curves on Bring's curve

`BringSetup.triangulation` is the triangulation of Bring's curve by the images of the fundamental
triangle and its mirror image. For the form with the coefficients `a`, the integral over the closed
path of the curve `loop o false k` is `β (a k - a 4)`, and over `loop o true k` it is
`± α (5 a k - Σ a)`.

Archimedean step: T2 `ChamberIntegrals.hasIntegral_loop`
-/

set_option autoImplicit false

open Finset

open scoped Manifold

open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected
    CompactSurface

open QOU.Brings.CurveChambers QOU.Brings.ChamberTable QOU.Brings.TriangleSides

open QOU.Core.AngledGluing MathlibExt.FormPrimitive

namespace RiemannSurfaceField

variable {X : CompactRiemannSurface}

/-- The triangulation of Bring's curve. -/
noncomputable def BringSetup.triangulation (B : BringSetup X) : ChamberTriangulation X.X where
  T i := ⟨fun t => B.S.curvePoint B.s i t, B.continuous_curvePoint i⟩
  surj x := by
    obtain ⟨i, t, ht, e⟩ := B.model.exists_curvePoint B.S B.tri x
    exact ⟨i, ⟨t, ht⟩, e⟩
  eq_iff i j t u := by
    refine (B.model.curvePoint_eq_iff B.S B.tri B.std t.2 u.2).trans ?_
    rw [Subtype.ext_iff]

variable {B : BringSetup X} (I : ChamberIntegrals B)

theorem ChamberIntegrals.hasIntegral_loop (a : Fin 5 → ℂ) (s o t : Bool) (k : Fin 4) :
    HasIntegral (form B.F B.r a) (B.triangulation.path ((loop o t k).withSign s))
      ((if s then -1 else 1) * if t then (if o then -1 else 1) * I.α * (5 * a k.castSucc - ∑ c, a c)
        else I.β * (a k.castSucc - a 4)) := by
  have h1 := B.triangulation.hasIntegral_path (exists_isPrim (B.hol a)) (v := I.val a)
    (fun i => I.isPrimAlong_val a i) ((loop o t k).withSign s)
  have hJ : ∑ j ∈ range (len t), I.jmp a (leave o t k j).1 (leave o t k j).2 = _ :=
    sum_across (mul_div_cancel₀ I.α three_ne_zero) (mul_div_cancel₀ I.β (by norm_num)) a o t k
  have h2 : (loop o t k).eval ((sides o).diff fun d => I.val a d.1 (midT d.2)) =
      if t then (if o then -1 else 1) * I.α * (5 * a k.castSucc - ∑ c, a c)
        else I.β * (a k.castSucc - a 4) := by
    rw [Sides.Curve.eval_diff, neg_eq_iff_eq_neg, ← hJ]
    refine sum_congr rfl fun j hj => ?_
    have hj' := mem_range.1 hj
    change (sides o).change _ ((sides o).exit (turn o t k j)
      (walk (sides o).move (enter o t k 0) (turn o t k) j)) = _
    rw [walk_eq o t k hj'.le, exit_eq o t k j hj']
    have h3 := I.val_nb a (leave o t k j).1 (midT_self (leave o t k j).2)
    change I.val a (nb (leave o t k j).2 (leave o t k j).1) (midT (leave o t k j).2) -
      I.val a (leave o t k j).1 (midT (leave o t k j).2) = _
    rw [h3, add_sub_cancel_left]
  rw [Sides.Curve.eval_withSign, h2] at h1
  convert h1 using 1
  cases s
  · rw [if_neg Bool.false_ne_true, if_neg Bool.false_ne_true, one_mul]
  · rw [if_pos rfl, if_pos rfl, neg_one_mul]

end RiemannSurfaceField
