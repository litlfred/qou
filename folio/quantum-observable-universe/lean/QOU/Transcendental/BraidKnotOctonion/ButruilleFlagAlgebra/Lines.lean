import QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra.CoordMaps

/-!
# The derivatives of the action of `SU(3)` at the identity

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleFlagAlgebra`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.Flag.line_coord`
-/

namespace QOU.Eightfold.ButruilleNK.Flag

open scoped ContDiff Topology
open Filter MathlibExt.FlagFrame

/-- **The derivatives of the action at the identity.** -/
theorem line_coord (a : End3) :
    HasDerivAt (fun t : ℝ => mvPt (1 + t • a)) ![a b0 1, a b0 2, -conj3 a b2 1] 0 ∧
    ∀ w : C3, HasDerivAt (fun t : ℝ => mvDiff (1 + t • a) w)
      ![a (dP w) 1 - a b0 0 * w 0, a (dP w) 2 - a b0 0 * w 1,
        -(conj3 a (dQ 0 w) 1 + w 2 * conj3 a b2 2)] 0 := by
  have ev (x : C3) (i : Fin 3) : HasDerivAt (fun t : ℝ => (1 + t • a : End3) x i) (a x i) 0 := by
    have h1 : HasDerivAt (fun t : ℝ => (t : ℂ) * a x i) (1 * a x i) 0 :=
      (Complex.ofRealCLM.hasDerivAt (x := (0 : ℝ))).mul_const _
    have h2 := h1.const_add (x i)
    rw [one_mul] at h2
    exact h2
  have ev' (x : C3) (i : Fin 3) :
      HasDerivAt (fun t : ℝ => conj3 (1 + t • a : End3) x i) (conj3 a x i) 0 :=
    Complex.conjCLE.hasFDerivAt.comp_hasDerivAt (0 : ℝ) (ev (star x) i)
  have at0 (x : C3) (i : Fin 3) : (1 + (0 : ℝ) • a : End3) x i = x i := by
    change x i + ((0 : ℝ) : ℂ) * a x i = x i
    rw [Complex.ofReal_zero, zero_mul, add_zero]
  have at0' (x : C3) (i : Fin 3) : conj3 (1 + (0 : ℝ) • a : End3) x i = x i := by
    rw [conj3_apply, at0, Pi.star_apply, star_star]
  have ne : (1 + (0 : ℝ) • a : End3) b0 0 ≠ 0 := by rw [at0]; exact one_ne_zero
  have ne' : conj3 (1 + (0 : ℝ) • a : End3) b2 2 ≠ 0 := by rw [at0']; exact one_ne_zero
  have pt (i : Fin 3) (hi : b0 i = 0) :
      HasDerivAt (fun t : ℝ => ((1 + t • a : End3) b0 0)⁻¹ * (1 + t • a : End3) b0 i)
        (a b0 i) 0 := by
    refine (line_div (ev b0 i) (ev b0 0) ne).congr_deriv ?_
    rw [at0, at0, hi]
    simp [b0]
  have pt' : HasDerivAt (fun t : ℝ => -((conj3 (1 + t • a : End3) b2 2)⁻¹ *
      conj3 (1 + t • a : End3) b2 1)) (-conj3 a b2 1) 0 := by
    refine (line_div (ev' b2 1) (ev' b2 2) ne').neg.congr_deriv ?_
    rw [at0', at0']
    simp [b2]
  have df (w : C3) (i : Fin 3) (hi : b0 i = 0) :
      HasDerivAt (fun t : ℝ => ((1 + t • a : End3) b0 0)⁻¹ * ((1 + t • a : End3) (dP w) i -
        ((1 + t • a : End3) b0 0)⁻¹ * (1 + t • a : End3) b0 i * (1 + t • a : End3) (dP w) 0))
        (a (dP w) i - a b0 0 * dP w i) 0 := by
    refine (line_div ((ev (dP w) i).sub ((pt i hi).mul (ev (dP w) 0))) (ev b0 0) ne).congr_deriv ?_
    simp only [at0, hi]
    simp [b0, dP]
    ring
  have df' (w : C3) : HasDerivAt (fun t : ℝ => -((conj3 (1 + t • a : End3) b2 2)⁻¹ *
      (conj3 (1 + t • a : End3) (dQ 0 w) 1 + -((conj3 (1 + t • a : End3) b2 2)⁻¹ *
        conj3 (1 + t • a : End3) b2 1) * conj3 (1 + t • a : End3) (dQ 0 w) 2)))
      (-(conj3 a (dQ 0 w) 1 + w 2 * conj3 a b2 2)) 0 := by
    refine (line_div ((ev' (dQ 0 w) 1).add (pt'.mul (ev' (dQ 0 w) 2))) (ev' b2 2)
      ne').neg.congr_deriv ?_
    simp only [at0', Pi.add_apply, Pi.mul_apply]
    simp [b2, dQ]
  refine ⟨hasDerivAt_pi.mpr fun i => ?_, fun w => hasDerivAt_pi.mpr fun i => ?_⟩
  · simp only [mvPt, act, ptQ_zero, ptP_zero]
    fin_cases i
    exacts [pt 1 rfl, pt 2 rfl, pt']
  · change HasDerivAt (fun t : ℝ => dact _ _ _ _ 0 w i) _ 0
    simp only [dact, act, ptQ_zero, ptP_zero]
    fin_cases i
    exacts [df w 1 rfl, df w 2 rfl, df' w]

end QOU.Eightfold.ButruilleNK.Flag
