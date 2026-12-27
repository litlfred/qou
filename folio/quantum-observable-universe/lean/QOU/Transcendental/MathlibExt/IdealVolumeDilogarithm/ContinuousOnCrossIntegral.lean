import QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm.CrossIntegralConj

/-!
# The ideal volume integral is a multiple of the Bloch–Wigner function, step 8 of 12: `continuousOn_crossIntegral`

The overview is in `QOU.Transcendental.MathlibExt.IdealVolumeDilogarithm`.

Archimedean step: T3 `MathlibExt.GeneralLinear.continuousOn_crossIntegral`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology

open QOU.Archimedean

/-- The integral is continuous in the cross-ratio, away from zero and one. -/
theorem continuousOn_crossIntegral : ContinuousOn crossIntegral {0, 1}ᶜ := by
  have c : Continuous fun z : ℂ => (![rankOne ![1, 0], rankOne ![0, 1], rankOne ![z, 1], rankOne ![1, 1]] : Fin 4 → Fin 4 → ℝ) := by
    have : Continuous fun z : ℂ => rankOne ![z, 1] := by
      refine continuous_pi fun i => ?_
      fin_cases i <;> simp only [rankOne, Fin.mk_zero, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;>
        first | exact Complex.continuous_normSq | fun_prop
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact continuous_const
    · exact continuous_const
    · exact this
    · exact continuous_const
  have W : Continuous fun x : Fin 4 → Fin 4 → ℝ => 6 * det4 (x 0) (x 1) (x 2) (x 3) := by
    unfold det4; fun_prop
  refine (W.comp c).continuousOn.mul (continuousOn_cubeVolume.comp (continuous_vertexValues.comp c).continuousOn fun z hz => ?_)
  have h0 : z ≠ 0 := fun h => hz (Or.inl h)
  have h1 : z - 1 ≠ 0 := fun h => hz (Or.inr (sub_eq_zero.1 h))
  have pos {v w : Fin 2 → ℂ} (h : area v w ≠ 0) : 0 < polarForm (rankOne v) (rankOne w) := by rw [polarForm_rankOne]; exact Complex.normSq_pos.2 h
  refine ⟨fun i hi => ?_, fun i hi => ?_⟩
  · fin_cases i
    · exact (detForm_rankOne _).ge
    · exact (detForm_rankOne _).ge
    · exact (detForm_rankOne _).ge
    · exact (detForm_rankOne _).ge
    all_goals exact absurd hi (by norm_num)
  · fin_cases i
    iterate 4 exact absurd hi (by norm_num)
    · exact pos (by simp [area])
    · exact pos (by simp [area])
    · exact pos (by simp [area])
    · exact pos (by simpa [area] using h0)
    · exact pos (by simp [area])
    · exact pos (by simpa [area] using h1)

end MathlibExt.GeneralLinear
