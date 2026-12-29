/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContinuousHankel
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContourAdd
import QOU.Transcendental.MathlibExt.SchlafliBessel.ContourDeriv
import QOU.Transcendental.MathlibExt.SchlafliBessel.HankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.HasDerivAtLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.IntegrableOnHankelLine
import QOU.Transcendental.MathlibExt.SchlafliBessel.IsBigOExpExp
import QOU.Transcendental.MathlibExt.SchlafliBessel.NormHankelLine

/-!
# `contour_hankel_rec`

Part of the proof of Johansson's Lemma 3.9: Hankel's integral, recursion in the exponent. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `contour_hankel_rec`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology Asymptotics

/-- Integration by parts in Hankel's integral. -/
theorem contour_hankel_rec {a : ℝ} (ha : 0 < a) (s : ℝ) :
    a * contour (hankel a (s - 1)) - s * contour (hankel a s) = -(Real.exp a : ℂ) := by
  have hd : ∀ w, HasDerivAt (hankel a s) ((a : ℂ) * hankel a (s - 1) w + (-s : ℂ) * hankel a s w) w :=
    fun w => by
      have h := (((Complex.hasDerivAt_exp w).const_mul (a : ℂ)).sub
        ((hasDerivAt_id w).const_mul (s : ℂ))).cexp
      convert h using 1
      · funext x; rfl
      have e : hankel a (s - 1) w = hankel a s w * cexp w := by
        rw [hankel, hankel, ← Complex.exp_add]
        push_cast
        congr 1
        ring
      rw [e, hankel]
      simp only [Pi.sub_apply, id]
      ring
  have h1 := contour_deriv hd (by fun_prop)
    (((integrableOn_hankel_line ha (s - 1) 0).const_mul _).add
      ((integrableOn_hankel_line ha s 0).const_mul _)) (by
      refine squeeze_zero_norm (fun x => (norm_hankel_line a s x).le) ?_
      refine (isBigO_exp_exp ha s).trans_tendsto ?_
      simpa using Real.tendsto_exp_neg_atTop_nhds_zero)
  rw [contour_add (continuous_hankel a _) (continuous_hankel a _)
    (integrableOn_hankel_line ha _ 0) (integrableOn_hankel_line ha _ 0)] at h1
  have h0 : hankel a s 0 = (Real.exp a : ℂ) := by simp [hankel]
  rw [h0] at h1
  rw [← h1]
  ring

end MathlibExt.BesselAiry
