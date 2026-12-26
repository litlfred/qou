import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.Defs

/-!
# The dihedral angle seen from an ideal point: `edgePt_eq`

A step of `FrameOrient.lean`.

Archimedean step: T3 edgePt_eq
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

theorem edgePt_eq (h : Signs x) {a : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) :
    edgePt (vert x) (expNeg x) a =
      (edgePt (vert x) (expNeg x) a).2.2 • liftB (some (idealPt x a)) := by
  obtain ⟨hQ, h0⟩ := edgePt_snd_pos h ha
  set u := edgePt (vert x) (expNeg x) a with hu
  have e : (u.2.2 : ℂ) * idealPt x a = u.2.1 := by
    rw [idealPt, ← hu, mul_div_cancel₀ _ (Complex.ofReal_ne_zero.2 h0.ne')]
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show u.1 = u.2.2 * ‖idealPt x a‖ ^ 2
    have : ‖u.2.1‖ ^ 2 = u.2.2 ^ 2 * ‖idealPt x a‖ ^ 2 := by
      rw [← e, norm_mul, mul_pow, Complex.norm_real, Real.norm_eq_abs, sq_abs]
    rw [Q, Complex.normSq_eq_norm_sq, this] at hQ
    refine mul_left_cancel₀ h0.ne' ?_
    linarith
  · show u.2.1 = u.2.2 • idealPt x a
    rw [Complex.real_smul, e]
  · show u.2.2 = u.2.2 * 1
    rw [mul_one]

end QOU.HyperbolicVolume.TruncatedTetrahedron
