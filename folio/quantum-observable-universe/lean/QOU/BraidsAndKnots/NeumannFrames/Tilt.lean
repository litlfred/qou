import QOU.BraidsAndKnots.NeumannFrames.Quat
import QOU.Core.SlTwoEntries

/-!
# A path of unitary matrices from the identity to a horizontal frame

`tilt c s u v` has the first row `u c, i u s`, where `u v = 1` are conjugate and `c² + s² = 1`. For `u = c + i s` and `c = s` it turns the vertical
direction of the linear frame into the horizontal direction `x`.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume

/-- The unitary matrix with the first row `(c + i s) c, i (c + i s) s`. -/
def tilt (c s : ℝ) (h : c ^ 2 + s ^ 2 = 1) : SL2C :=
  slMk ((c + s * Complex.I) * c) (Complex.I * (c + s * Complex.I) * s) (Complex.I * (c - s * Complex.I) * s) ((c - s * Complex.I) * c) (by
    have h' : (c : ℂ) ^ 2 + (s : ℂ) ^ 2 = 1 := by exact_mod_cast h
    linear_combination ((c : ℂ) ^ 2 + s ^ 2 + 1) * h' - (s : ℂ) ^ 2 * (2 * (c ^ 2 + s ^ 2) - s ^ 2 * (Complex.I ^ 2 + 1)) * Complex.I_sq)

theorem tilt_entries (c s : ℝ) (h : c ^ 2 + s ^ 2 = 1) : tilt c s h 0 0 = (c + s * Complex.I) * c ∧ tilt c s h 0 1 = Complex.I * (c + s * Complex.I) * s ∧
    tilt c s h 1 0 = Complex.I * (c - s * Complex.I) * s ∧ tilt c s h 1 1 = (c - s * Complex.I) * c := slMk_entries _ _ _ _ _

theorem isUnitary_tilt (c s : ℝ) (h : c ^ 2 + s ^ 2 = 1) : IsUnitary (tilt c s h) := by
  obtain ⟨a0, a1, a2, a3⟩ := tilt_entries c s h
  refine ⟨?_, ?_⟩
  · rw [a1, a2]; simp; exact Or.inl (by ring)
  · rw [a0, a3]; simp; exact Or.inl (by ring)

theorem tilt_one : tilt 1 0 (by norm_num) = 1 := QOU.Core.SlTwoEntries.sl_ext fun i j => by
  obtain ⟨a0, a1, a2, a3⟩ := tilt_entries 1 0 (by norm_num)
  fin_cases i <;> fin_cases j
  exacts [a0.trans (by simp), a1.trans (by simp), a2.trans (by simp), a3.trans (by simp)]

theorem tilt_congr {c s c' s' : ℝ} (h : c ^ 2 + s ^ 2 = 1) (hc : c' = c) (hs : s' = s) : tilt c' s' (by rw [hc, hs, h]) = tilt c s h := by
  subst hc hs; rfl

/-- The horizontal frame: the first vector of the linear frame times `flat` is the direction `x`, the second `y`, the third the vertical. -/
noncomputable def flat : SL2C := slMk ((1 + Complex.I) / 2) ((-1 + Complex.I) / 2) ((1 + Complex.I) / 2) ((1 - Complex.I) / 2) (by
  linear_combination (-(1 : ℂ) / 2) * Complex.I_sq)

theorem flat_entries : flat 0 0 = (1 + Complex.I) / 2 ∧ flat 0 1 = (-1 + Complex.I) / 2 ∧ flat 1 0 = (1 + Complex.I) / 2 ∧
    flat 1 1 = (1 - Complex.I) / 2 := slMk_entries _ _ _ _ _

theorem tilt_eq_flat {c : ℝ} (h : c ^ 2 + c ^ 2 = 1) : tilt c c h = flat := QOU.Core.SlTwoEntries.sl_ext fun i j => by
  have h' : (c : ℂ) ^ 2 + (c : ℂ) ^ 2 = 1 := by exact_mod_cast h
  obtain ⟨a0, a1, a2, a3⟩ := tilt_entries c c h
  obtain ⟨b0, b1, b2, b3⟩ := flat_entries
  fin_cases i <;> fin_cases j
  · exact a0.trans (Eq.trans (by linear_combination (1 + Complex.I) / 2 * h') b0.symm)
  · exact a1.trans (Eq.trans (by linear_combination (-1 + Complex.I) / 2 * h' + c ^ 2 * Complex.I_sq) b1.symm)
  · exact a2.trans (Eq.trans (by linear_combination (1 + Complex.I) / 2 * h' - c ^ 2 * Complex.I_sq) b2.symm)
  · exact a3.trans (Eq.trans (by linear_combination (1 - Complex.I) / 2 * h') b3.symm)

/-- The curve in a cusp: the lines `t = 5 T`, `y ∈ ℤ Y`. -/
def cuspAxis (T Y : ℝ) : Set (Fin 3 → ℝ) := {p | p 2 = 5 * T ∧ ∃ n : ℤ, p 1 = n * Y}

end QOU.HyperbolicVolume.Neumann
