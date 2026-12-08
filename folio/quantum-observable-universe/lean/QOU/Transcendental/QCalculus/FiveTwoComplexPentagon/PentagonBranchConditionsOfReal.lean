import QOU.Transcendental.QCalculus.FiveTwoComplexPentagon.HasDerivAtPentagonSum

/-!
# `FiveTwoComplexPentagon`, step 5 of 43: `pentagon_branch_conditions_of_real`

Split from `QOU.Transcendental.QCalculus.FiveTwoComplexPentagon` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoComplexPentagon.lean`.

Archimedean step: T3 pentagon_branch_conditions_of_real
-/

namespace QOU.QBeta.FiveTwoComplexPentagon
open QOU.MathlibExt _root_.FiveTwo

/-! ### The hypotheses are satisfiable: the positive real square

`hasDerivAt_pentagonSum` would be worth nothing if its ten hypotheses could not
hold together — a contradictory hypothesis set proves anything. They all hold on
`0 < x, y < 1`, where every pentagon argument is a positive real in `(0,1)` and
every logarithm is the cast of a real one. That is also the base region for the
continuation that is still owed.

⚠ It is **only** a non-vacuity check plus a base region. The real five-term
identity on `(0,1)` is already proved elsewhere
(`FiveTwoAbelFiveTerm.rogersL_fiveTerm`); what the 5₂ lane needs is the complex
one, off this square, and nothing here reaches it. -/

section RealSquare

variable {x y : ℝ}

/-- **The five branch conditions hold on the positive real square.**

Each side is the cast of a real logarithm of a positive real, so the expansions
are `Real.log_mul` and `Real.log_div` and no branch is chosen. This is what makes
`hasDerivAt_pentagonSum` non-vacuous. -/
theorem pentagon_branch_conditions_of_real
    (hx0 : 0 < x) (hx1 : x < 1) (hy0 : 0 < y) (hy1 : y < 1) :
    Complex.log (((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ)))
        = Complex.log ((1 : ℂ) - (x : ℂ)) - Complex.log (1 - (x : ℂ) * (y : ℂ))
      ∧ Complex.log (1 - ((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ)))
        = Complex.log (x : ℂ) + Complex.log ((1 : ℂ) - (y : ℂ))
          - Complex.log (1 - (x : ℂ) * (y : ℂ))
      ∧ Complex.log (1 - ((1 : ℂ) - (x : ℂ) * (y : ℂ)))
        = Complex.log (x : ℂ) + Complex.log (y : ℂ)
      ∧ Complex.log (((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ)))
        = Complex.log ((1 : ℂ) - (y : ℂ)) - Complex.log (1 - (x : ℂ) * (y : ℂ))
      ∧ Complex.log (1 - ((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ)))
        = Complex.log (y : ℂ) + Complex.log ((1 : ℂ) - (x : ℂ))
          - Complex.log (1 - (x : ℂ) * (y : ℂ)) := by
  obtain ⟨hxy, hd, -, h3p, -, h5p, -⟩ := pentagon_args_mem_Ioo hx0 hx1 hy0 hy1
  have h1x : (0 : ℝ) < 1 - x := by linarith
  have h1y : (0 : ℝ) < 1 - y := by linarith
  have hdC : (1 : ℂ) - (x : ℂ) * (y : ℂ) ≠ 0 := by
    rw [show (1 : ℂ) - (x : ℂ) * (y : ℂ) = ((1 - x * y : ℝ) : ℂ) by push_cast; ring]
    exact_mod_cast hd.ne'
  -- the three casts of `x`, `1−x`, `1−y`, `1−xy` and the two composite arguments
  have cx : ((x : ℝ) : ℂ) = ((x : ℝ) : ℂ) := rfl
  have cA : (1 : ℂ) - (x : ℂ) = ((1 - x : ℝ) : ℂ) := by push_cast; ring
  have cB : (1 : ℂ) - (y : ℂ) = ((1 - y : ℝ) : ℂ) := by push_cast; ring
  have cD : (1 : ℂ) - (x : ℂ) * (y : ℂ) = ((1 - x * y : ℝ) : ℂ) := by push_cast; ring
  have c3 : ((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - x) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  have c5 : ((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = (((1 - y) / (1 - x * y) : ℝ) : ℂ) := by push_cast; ring
  have hdne : (1 : ℝ) - x * y ≠ 0 := hd.ne'
  -- `field_simp` normalises `x * y` to `y * x`, so it needs both orientations
  have hdne' : (1 : ℝ) - y * x ≠ 0 := by rwa [mul_comm y x]
  have c3' : (1 : ℂ) - ((1 : ℂ) - (x : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = ((x * (1 - y) / (1 - x * y) : ℝ) : ℂ) := by
    have hr : (1 : ℝ) - (1 - x) / (1 - x * y) = x * (1 - y) / (1 - x * y) := by
      field_simp; ring
    rw [c3, ← hr]
    push_cast
    ring
  have c5' : (1 : ℂ) - ((1 : ℂ) - (y : ℂ)) / (1 - (x : ℂ) * (y : ℂ))
      = ((y * (1 - x) / (1 - x * y) : ℝ) : ℂ) := by
    have hr : (1 : ℝ) - (1 - y) / (1 - x * y) = y * (1 - x) / (1 - x * y) := by
      field_simp; ring
    rw [c5, ← hr]
    push_cast
    ring
  have c4' : (1 : ℂ) - ((1 : ℂ) - (x : ℂ) * (y : ℂ)) = ((x * y : ℝ) : ℂ) := by
    push_cast; ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · rw [clog_of_eq_ofReal h3p c3, clog_of_eq_ofReal h1x cA, clog_of_eq_ofReal hd cD,
      Real.log_div h1x.ne' hd.ne']
    push_cast; ring
  · rw [clog_of_eq_ofReal (div_pos (mul_pos hx0 h1y) hd) c3',
      clog_of_eq_ofReal hx0 cx, clog_of_eq_ofReal h1y cB, clog_of_eq_ofReal hd cD,
      Real.log_div (mul_pos hx0 h1y).ne' hd.ne', Real.log_mul hx0.ne' h1y.ne']
    push_cast; ring
  · rw [clog_of_eq_ofReal (mul_pos hx0 hy0) c4', clog_of_eq_ofReal hx0 cx,
      clog_of_eq_ofReal hy0 rfl, Real.log_mul hx0.ne' hy0.ne']
    push_cast; ring
  · rw [clog_of_eq_ofReal h5p c5, clog_of_eq_ofReal h1y cB, clog_of_eq_ofReal hd cD,
      Real.log_div h1y.ne' hd.ne']
    push_cast; ring
  · rw [clog_of_eq_ofReal (div_pos (mul_pos hy0 h1x) hd) c5',
      clog_of_eq_ofReal hy0 rfl, clog_of_eq_ofReal h1x cA, clog_of_eq_ofReal hd cD,
      Real.log_div (mul_pos hy0 h1x).ne' hd.ne', Real.log_mul hy0.ne' h1x.ne']
    push_cast; ring

end RealSquare
end QOU.QBeta.FiveTwoComplexPentagon
