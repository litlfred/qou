import QOU.Transcendental.BraidsAndKnots.ConfigurationSpace.Conjugation
import QOU.Core.BraidHomotopyPositions

/-!
# The straight line from `σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` to the block half-turn stays in `Conf_n(ℂ)`

Audit: `docs/audits/2026-12-08-bridge-a-p1-from-aether.md` §3b (bean `qou-xp08`, open item 4).

`braidMix ν τ` mixes, with weights `1 − ν` and `ν`, the labelled positions of
`σᵢ ⬝ (σᵢ₊₁ ⬝ σᵢ)` at time `τ` (its three segments over `[0, ½]`, `[½, ¾]`, `[¾, 1]`) with those
of the half-turn `Δ` at time `τ`. With `ρ = e^{iπτ}`, the twist parameter of each segment is
`(1 − ρ²)/2`, `(1 − ρ⁴)/2`, `(1 + ρ⁴)/2`. The theorem `braidMix_injective` says the mixed points
stay distinct for all `ν, τ ∈ [0, 1]`: on each segment the signs of `cos πτ`, `sin πτ` and
`sin 4πτ` are those that `QOU.Core.BraidHomotopyPositions` asks for.

Archimedean step: T3 braidMix_injective (signs of `cos`, `sin` on the three time segments).
-/

namespace QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

open Real QOU.Core.HalfTwistPositions QOU.Core.BlockRotationPositions
  QOU.Core.BraidHomotopyPositions

variable {n : ℕ} (i i' i'' : Fin n)

/-- The mixed positions at weight `ν` and time `τ`. -/
noncomputable def braidMix (ν τ : ℝ) : Fin n → ℂ :=
  if τ ≤ 1 / 2 then
    mixPos (1 - ν) ν (twistPos i i' ((1 - (Circle.exp (π * τ) : ℂ) ^ 2) / 2))
      (turnPos i i' i'' (Circle.exp (π * τ)))
  else if τ ≤ 3 / 4 then
    mixPos (1 - ν) ν (seg2Pos i i' i'' ((1 - (Circle.exp (π * τ) : ℂ) ^ 4) / 2))
      (turnPos i i' i'' (Circle.exp (π * τ)))
  else
    mixPos (1 - ν) ν (seg3Pos i i' i'' ((1 + (Circle.exp (π * τ) : ℂ) ^ 4) / 2))
      (turnPos i i' i'' (Circle.exp (π * τ)))

/-- **The straight line stays in the configuration space.** -/
theorem braidMix_injective (hi : (i' : ℕ) = i + 1) (hi' : (i'' : ℕ) = i' + 1) (ν τ : ℝ)
    (hν : 0 ≤ ν ∧ ν ≤ 1) (hτ : 0 ≤ τ ∧ τ ≤ 1) : Function.Injective (braidMix i i' i'' ν τ) := by
  have hre : ((Circle.exp (π * τ) : ℂ)).re = Real.cos (π * τ) := by
    rw [Circle.coe_exp]; exact Complex.exp_ofReal_mul_I_re _
  have him : ((Circle.exp (π * τ) : ℂ)).im = Real.sin (π * τ) := by
    rw [Circle.coe_exp]; exact Complex.exp_ofReal_mul_I_im _
  have hi4 : (((Circle.exp (π * τ) : ℂ)) ^ 4).im = Real.sin (4 * (π * τ)) := by
    rw [Circle.coe_exp, ← Complex.exp_nat_mul]
    have : ((4 : ℕ) : ℂ) * (↑(π * τ) * Complex.I) = ↑(4 * (π * τ)) * Complex.I := by
      push_cast; ring
    rw [this]; exact Complex.exp_ofReal_mul_I_im _
  have hn := Circle.normSq_coe (Circle.exp (π * τ))
  have hπ := Real.pi_pos
  unfold braidMix
  split_ifs with h1 h2
  · refine seg1_mix_injective i i' i'' hi hi' (1 - ν) ν (by linarith) hν.1 (by ring) _ _ hn ?_
      (by ring)
    rw [hre]; apply Real.cos_nonneg_of_mem_Icc; constructor <;> nlinarith
  · refine seg2_mix_injective i i' i'' hi hi' (1 - ν) ν (by linarith) hν.1 (by ring) _ _ hn ?_
      ?_ ?_ (by ring)
    · rw [hre]; apply Real.cos_nonpos_of_pi_div_two_le_of_le <;> nlinarith
    · rw [him]; apply Real.sin_pos_of_pos_of_lt_pi <;> nlinarith
    · rw [hi4, ← Real.sin_sub_two_pi]
      apply Real.sin_nonneg_of_nonneg_of_le_pi <;> nlinarith
  · refine seg3_mix_injective i i' i'' hi hi' (1 - ν) ν (by linarith) hν.1 (by ring) _ _ hn ?_
      ?_ ?_ (by ring)
    · rw [hre]; apply Real.cos_nonpos_of_pi_div_two_le_of_le <;> nlinarith
    · rw [him]; apply Real.sin_nonneg_of_nonneg_of_le_pi <;> nlinarith
    · rw [hi4, ← Real.sin_sub_nat_mul_two_pi _ 2]
      apply Real.sin_nonpos_of_nonpos_of_neg_pi_le <;> push_cast <;> nlinarith

end QOU.Transcendental.BraidsAndKnots.ConfigurationSpace
