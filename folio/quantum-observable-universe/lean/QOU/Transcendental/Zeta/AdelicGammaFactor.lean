import QOU.Transcendental.Core.GammaLocatedCut
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-!
# The archimedean place of the adelic functional equation, as a located cut

Adelic functional equation, place by place. The completed zeta function is
`ξ(s) = Γ_ℝ(s) · ∏_p L_p(s)` with archimedean factor `Γ_ℝ(s) = π^(-s/2) Γ(s/2)`. Tate's
local functional equation at the archimedean place has the gamma factor
`γ_∞(s) = Γ_ℝ(1 - s) / Γ_ℝ(s)`. This file normalises that factor: for `0 < s < 1` the
Gauss–Euler sequences of `log Γ` at `s/2`, `(1-s)/2` and `s` combine, by
`GammaLocatedCut.logGamma_shift_convergesTo` at `m = 0`, to a located cut whose limit is an
elementary constant, with no `Γ` left in it:

  `log Γ(s/2) − log Γ((1−s)/2) − log Γ(s) = (1 − s) log 2 − ½ log π + log cos(π s/2)`.

Equivalently `Γ_ℝ(s) / Γ_ℝ(1−s) = 2 (2π)^(-s) cos(π s/2) Γ(s)`, the factor in
`ζ(1−s) = 2 (2π)^(-s) cos(π s/2) Γ(s) ζ(s)`.

The two inputs are Legendre duplication at `s/2` and Euler reflection at `(1+s)/2`; both are
Mathlib's real versions. The convergence is the located cut of the Euler sequences. The finite
places and the assembly are in `AdelicFunctionalEquation`.

Literature: Tate, *Fourier analysis in number fields and Hecke's zeta functions* (1950 thesis,
Cassels–Fröhlich 1967), §2.4 and §3.1, local gamma factors; Iwasawa, *Letter to Dieudonné*
(1952); Riemann (1859). Archimedean step: T2 `adelic_gamma_ratio_convergesTo`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.Zeta.AdelicGammaFactor

open Real QOU.Core.CutLimit QOU.Transcendental.GammaLocatedCut

/-- The archimedean completion factor `Γ_ℝ(s) = π^(-s/2) Γ(s/2)`. -/
noncomputable def gammaR (s : ℝ) : ℝ := π ^ (-s / 2) * Real.Gamma (s / 2)

/-- **The archimedean gamma factor as a located cut.** For `0 < s < 1` the combined Gauss–Euler
sequence `logΓseq(s/2) − logΓseq((1−s)/2) − logΓseq(s)` converges, as a located cut, to the
elementary constant `(1−s) log 2 − ½ log π + log cos(π s/2)`. -/
theorem adelic_gamma_ratio_convergesTo {s : ℝ} (h0 : 0 < s) (h1 : s < 1) :
    ConvergesTo
      (fun n : ℕ => Real.BohrMollerup.logGammaSeq (s / 2) (n + 1)
        - Real.BohrMollerup.logGammaSeq ((1 - s) / 2) (n + 1)
        - Real.BohrMollerup.logGammaSeq s (n + 1))
      ((1 - s) * Real.log 2 - Real.log π / 2 + Real.log (Real.cos (π * s / 2))) := by
  have hid : Real.log (Real.Gamma (s / 2)) - Real.log (Real.Gamma ((1 - s) / 2)) - Real.log (Real.Gamma s)
      = (1 - s) * Real.log 2 - Real.log π / 2 + Real.log (Real.cos (π * s / 2)) := by
    have hcos : 0 < Real.cos (π * s / 2) := by
      apply Real.cos_pos_of_mem_Ioo
      constructor <;> nlinarith [Real.pi_pos]
    have hG1 : 0 < Real.Gamma (s / 2) := Real.Gamma_pos_of_pos (by linarith)
    have hG2 : 0 < Real.Gamma ((1 - s) / 2) := Real.Gamma_pos_of_pos (by linarith)
    have hG3 : 0 < Real.Gamma s := Real.Gamma_pos_of_pos h0
    have hG4 : 0 < Real.Gamma ((1 + s) / 2) := Real.Gamma_pos_of_pos (by linarith)
    -- duplication at s/2
    have hD := Real.Gamma_mul_Gamma_add_half (s / 2)
    have e1 : 2 * (s / 2) = s := by ring
    have e2 : s / 2 + 1 / 2 = (1 + s) / 2 := by ring
    rw [e1, e2] at hD
    -- reflection at (1+s)/2
    have hR := Real.Gamma_mul_Gamma_one_sub ((1 + s) / 2)
    have e3 : 1 - (1 + s) / 2 = (1 - s) / 2 := by ring
    have e4 : π * ((1 + s) / 2) = π * s / 2 + π / 2 := by ring
    rw [e3, e4, Real.sin_add_pi_div_two] at hR
    have h2pos : (0 : ℝ) < 2 ^ (1 - s) := by positivity
    have hsq : 0 < √π := Real.sqrt_pos.2 Real.pi_pos
    -- log of duplication and reflection
    have lD := congrArg Real.log hD
    rw [Real.log_mul hG1.ne' hG4.ne', Real.log_mul (by positivity) hsq.ne',
      Real.log_mul hG3.ne' h2pos.ne', Real.log_rpow (by norm_num)] at lD
    have lR := congrArg Real.log hR
    rw [Real.log_mul hG4.ne' hG2.ne', Real.log_div Real.pi_pos.ne' hcos.ne'] at lR
    rw [Real.log_sqrt Real.pi_pos.le] at lD
    linarith
  have c1 := logGamma_shift_convergesTo (y := s / 2) (by linarith) (by linarith) 0
  have c2 := logGamma_shift_convergesTo (y := (1 - s) / 2) (by linarith) (by linarith) 0
  have c3 := logGamma_shift_convergesTo (y := s) h0 h1.le 0
  simp only [Finset.range_zero, Finset.sum_empty, zero_add, Nat.cast_zero, add_zero] at c1 c2 c3
  rw [← hid]
  rw [convergesTo_iff_tendstoEps] at c1 c2 c3 ⊢
  intro ε hε
  obtain ⟨N1, h1'⟩ := c1 (ε / 3) (by linarith)
  obtain ⟨N2, h2'⟩ := c2 (ε / 3) (by linarith)
  obtain ⟨N3, h3'⟩ := c3 (ε / 3) (by linarith)
  refine ⟨max N1 (max N2 N3), fun n hn => ?_⟩
  have a1 := h1' n (le_trans (le_max_left _ _) hn)
  have a2 := h2' n (le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn)
  have a3 := h3' n (le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn)
  rw [abs_lt] at a1 a2 a3 ⊢
  constructor <;> linarith [a1.1, a1.2, a2.1, a2.2, a3.1, a3.2]

end QOU.Transcendental.Zeta.AdelicGammaFactor
