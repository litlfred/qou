import QOU.Transcendental.Zeta.GammaGaussSpectralDual.IsAlgebraicSinPiRat
import QOU.Transcendental.Zeta.GammaGaussSpectralDual
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.Algebraic.Integral
import Mathlib.NumberTheory.JacobiSum.Basic
import MathlibExt.BetaSystem
import MathlibExt.HasseDavenportTwo
import QOU.Core.HasseDavenportProduct

/-!
# `GammaGaussSpectralDual`, step 4 of 6: `deligneKoblitzOgusAt_reflection`

Split from `QOU.Transcendental.Zeta.GammaGaussSpectralDual` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaGaussSpectralDual.lean`, which holds step 1.

Archimedean step: T2 deligneKoblitzOgusAt_reflection
-/

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
open BetaSystem Complex

/-- **The reflection instance of Deligne / Koblitz–Ogus, proved.** For `a = r / N` with
`N ∤ r`, the monomial `[a] + [-a]` is of Tate type with its weight `1`:
`π^{-1} Γ(⟨a⟩) Γ(⟨-a⟩) = 1 / sin(π ⟨a⟩)` is algebraic. -/
theorem deligneKoblitzOgusAt_reflection {N : ℕ} (hN : 0 < N) {r : ℤ} (hr : ¬ (N : ℤ) ∣ r) :
    GammaTateType (Finsupp.single ((r : ℚ) / N) 1 + Finsupp.single (-((r : ℚ) / N)) 1)
      (weight (Finsupp.single ((r : ℚ) / N) 1 + Finsupp.single (-((r : ℚ) / N)) 1) 1) := by
  set x : ℚ := (r : ℚ) / N
  have hfx : Int.fract x ≠ 0 := by
    simpa [x] using fract_mul_ne_zero hN hr (t := 1) isCoprime_one_left
  have hne : x ≠ -x := by
    intro h; apply hfx
    have : x = 0 := by linarith
    simp [this]
  rw [weight_reflection hN hr isCoprime_one_left]
  unfold GammaTateType gammaMonomial
  have hG : ∀ y : ℚ, Int.fract y ≠ 0 → Real.Gamma ((Int.fract y : ℚ) : ℝ) ≠ 0 := by
    intro y hy
    refine (Real.Gamma_pos_of_pos ?_).ne'
    exact_mod_cast lt_of_le_of_ne (Int.fract_nonneg y) (Ne.symm hy)
  have hfnx : Int.fract (-x) ≠ 0 := by
    rw [Int.fract_neg hfx]; linarith [Int.fract_lt_one x]
  rw [Finsupp.prod_add_index (fun a _ => by simp) (fun a ha b₁ b₂ => by
      have ha' : a = x ∨ a = -x := by
        rcases Finset.mem_union.mp ha with h | h
        · left; simpa using Finsupp.support_single_subset h
        · right; simpa using Finsupp.support_single_subset h
      rcases ha' with rfl | rfl
      · exact zpow_add₀ (hG _ hfx) _ _
      · exact zpow_add₀ (hG _ hfnx) _ _)]
  rw [Finsupp.prod_single_index (by simp), Finsupp.prod_single_index (by simp)]
  simp only [zpow_one]
  have hrefl : Real.Gamma ((Int.fract x : ℚ) : ℝ) * Real.Gamma ((Int.fract (-x) : ℚ) : ℝ) =
      Real.pi / Real.sin (Real.pi * ((Int.fract x : ℚ) : ℝ)) := by
    rw [Int.fract_neg hfx]
    have : (((1 - Int.fract x : ℚ)) : ℝ) = 1 - ((Int.fract x : ℚ) : ℝ) := by push_cast; ring
    rw [this, Real.Gamma_mul_Gamma_one_sub]
  rw [hrefl]
  have hpi : Real.pi ≠ 0 := Real.pi_ne_zero
  have : Real.pi / Real.sin (Real.pi * ((Int.fract x : ℚ) : ℝ)) / Real.pi ^ ((1 : ℚ) : ℝ) =
      (Real.sin (Real.pi * ((Int.fract x : ℚ) : ℝ)))⁻¹ := by
    rw [Rat.cast_one, Real.rpow_one]; field_simp
  rw [this, Complex.ofReal_inv]
  exact (IsAlgebraic.inv_iff).mpr (isAlgebraic_sin_pi_rat _)

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
