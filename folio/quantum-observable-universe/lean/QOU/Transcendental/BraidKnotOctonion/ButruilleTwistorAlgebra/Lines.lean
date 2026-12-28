import QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra.CoordMaps

/-!
# The derivatives of the action of `Sp(2)` at the identity

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTwistorAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Twistor.line_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Twistor

open scoped Quaternion ContDiff Topology
open Filter MathlibExt.TwistorFrame
open MathlibExt.FlagFrame (funext3)
open Flag (C3 line_div)

/-- **The derivatives of the action at the identity.** -/
theorem line_coord (a : End4) :
    HasDerivAt (fun t : ℝ => mvPt (1 + t • a)) ![a e0 1, a e0 2, a e0 3] 0 ∧
    ∀ w : C3, HasDerivAt (fun t : ℝ => mvDiff (1 + t • a) w)
      ![a (dZ w) 1 - a e0 0 * w 0, a (dZ w) 2 - a e0 0 * w 1, a (dZ w) 3 - a e0 0 * w 2] 0 := by
  have ev (x : C4) (i : Fin 4) : HasDerivAt (fun t : ℝ => (1 + t • a : End4) x i) (a x i) 0 := by
    have h1 : HasDerivAt (fun t : ℝ => (t : ℂ) * a x i) (1 * a x i) 0 :=
      (Complex.ofRealCLM.hasDerivAt (x := (0 : ℝ))).mul_const _
    have h2 := h1.const_add (x i)
    rw [one_mul] at h2
    exact h2
  have at0 (x : C4) (i : Fin 4) : (1 + (0 : ℝ) • a : End4) x i = x i := by
    change x i + ((0 : ℝ) : ℂ) * a x i = x i
    rw [Complex.ofReal_zero, zero_mul, add_zero]
  have ne : (1 + (0 : ℝ) • a : End4) e0 0 ≠ 0 := by rw [at0]; exact one_ne_zero
  have pt (i : Fin 4) (hi : e0 i = 0) :
      HasDerivAt (fun t : ℝ => ((1 + t • a : End4) e0 0)⁻¹ * (1 + t • a : End4) e0 i)
        (a e0 i) 0 := by
    refine (line_div (ev e0 i) (ev e0 0) ne).congr_deriv ?_
    rw [at0, at0, hi]
    simp [e0]
  have df (w : C3) (i : Fin 4) (hi : e0 i = 0) :
      HasDerivAt (fun t : ℝ => ((1 + t • a : End4) e0 0)⁻¹ * ((1 + t • a : End4) (dZ w) i -
        ((1 + t • a : End4) e0 0)⁻¹ * (1 + t • a : End4) e0 i * (1 + t • a : End4) (dZ w) 0))
        (a (dZ w) i - a e0 0 * dZ w i) 0 := by
    refine (line_div ((ev (dZ w) i).sub ((pt i hi).mul (ev (dZ w) 0))) (ev e0 0) ne).congr_deriv ?_
    simp only [at0, hi]
    simp [e0, dZ]
    ring
  refine ⟨hasDerivAt_pi.mpr fun i => ?_, fun w => hasDerivAt_pi.mpr fun i => ?_⟩
  · fin_cases i
    exacts [pt 1 rfl, pt 2 rfl, pt 3 rfl]
  · fin_cases i
    exacts [df w 1 rfl, df w 2 rfl, df w 3 rfl]

end QOU.Eightfold.ButruilleNK.Twistor
