import QOU.Transcendental.MathlibExt.QAlien.Joint.Congr

/-!
# Functions which are holomorphic in a parameter and in the variable

Archimedean step: T1 laurentCoeff
-/

set_option autoImplicit false

namespace MathlibExt.QAlien

open Set MathlibExt.QDiffSummation

variable {E F G : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [NormedAddCommGroup F]
  [NormedSpace ℂ F] [NormedAddCommGroup G] [NormedSpace ℂ G]

namespace Joint

variable {D : Set ℂ}

/-- The coefficients of the Laurent series are holomorphic in the parameter. -/
theorem laurentCoeff [CompleteSpace E] (hD : IsOpen D) {f : ℂ → ℂ → E} (hf : Joint D f) (n : ℤ) :
    DifferentiableOn ℂ (fun c => QDiffSummation.laurentCoeff (f c) n) D := by
  have h0 : ∀ t, circleMap 0 1 t ≠ 0 := fun t => circleMap_ne_center one_ne_zero
  refine DifferentiableOn.const_smul (differentiableOn_integral_param (f := fun c t =>
    deriv (circleMap 0 1) t • (circleMap 0 1 t) ^ (-n - 1) • f c (circleMap 0 1 t)) hD
    (by positivity) ?_ fun t => ?_) _
  · have h1 : Continuous fun t => deriv (circleMap 0 1) t • (circleMap 0 1 t) ^ (-n - 1) := by
      simp only [deriv_circleMap]
      exact Continuous.smul (f := fun t => circleMap 0 1 t * Complex.I) (by fun_prop)
        (Continuous.zpow₀ (by fun_prop) _ fun t => Or.inl (h0 t))
    have h2 := (h1.comp_continuousOn (continuousOn_snd (s := D ×ˢ (univ : Set ℝ)))).smul
      (hf.cont.comp (f := fun p : ℂ × ℝ => (p.1, circleMap 0 1 p.2)) (by fun_prop)
        fun p (hp : p ∈ D ×ˢ (univ : Set ℝ)) => ⟨hp.1, h0 _⟩)
    exact h2.congr fun p _ => (smul_assoc _ _ _).symm
  · exact ((hf.left _ (h0 t)).const_smul _).const_smul _

end Joint

end MathlibExt.QAlien
