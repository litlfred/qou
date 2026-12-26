import QOU.Transcendental.BraidKnotOctonion.VolumeConjectureFigureEightBorromean
import BraidKnotOctonion.FigureEightKashaev

/-!
# The volume conjecture for the figure-eight knot, for its coloured Jones polynomials

`volume_conjecture_figureEight_borromean` computes the growth rate of the sum `⟨4₁⟩_N`. Here the same limit is stated for the
invariant: `J_N` is the normalised `N`-coloured Jones polynomial of the braid `(σ₁σ₂⁻¹)²`, whose closure is the figure-eight
knot (cited, [rolfsen]), at `q = e^{2πi/N}` (`r = e^{πi/2N}`). `colouredJones_figureEight_root` identifies it with the sum;
`murakami_murakami` identifies it with Kashaev's invariant.

Archimedean step: T3 `volume_conjecture_figureEightBraid`

-- Ref: [kashaev1997], [murakami-murakami2001]
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Mass.QuantumSl2.FigureEightClosure MathlibExt.KashaevJones

/-- `e^{πi/2N}`: a fourth root of `ζ_N = e^{2πi/N}`. -/
noncomputable def quarterRoot (N : ℕ) : ℂˣ :=
  Units.mk0 (Complex.exp ((π / (2 * N) : ℝ) * Complex.I)) (Complex.exp_ne_zero _)

/-- **The volume conjecture for the figure-eight knot.** `(2π/N) log |J_N(4₁; e^{2πi/N})| → 2 Cl₂(π/3)`, the hyperbolic volume of the
complement (cited, [thurston1978]), for the coloured Jones polynomials of the closed braid `(σ₁σ₂⁻¹)²`. -/
theorem volume_conjecture_figureEightBraid :
    Filter.Tendsto (fun N : ℕ => (2 * π / ((N + 1 : ℕ) : ℝ))
        * Real.log ‖colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, figureEightBraid⟩‖)
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) := by
  have key : ∀ N : ℕ, ‖colouredJones (N + 1) (quarterRoot (N + 1)) ⟨2, figureEightBraid⟩‖ = kashaev (N + 1) := by
    intro N
    have hN : (((N + 1 : ℕ) : ℝ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero N
    have hr : ((quarterRoot (N + 1) : ℂˣ) : ℂ) ^ (2 * (N + 1)) = -1 := by
      rw [quarterRoot, Units.val_mk0, ← Complex.exp_nat_mul, ← Complex.exp_pi_mul_I]
      congr 1; push_cast at hN ⊢; field_simp
    have h4 : ((quarterRoot (N + 1) : ℂˣ) : ℂ) ^ 4 = kashaevRoot (N + 1) := by
      rw [quarterRoot, Units.val_mk0, ← Complex.exp_nat_mul, kashaevRoot]
      congr 1; push_cast at hN ⊢; field_simp; ring
    have h4' : (((quarterRoot (N + 1))⁻¹ : ℂˣ) : ℂ) ^ 4 = (starRingEnd ℂ) (kashaevRoot (N + 1)) := by
      rw [Units.val_inv_eq_inv_val, inv_pow, h4, kashaevRoot, ← Complex.exp_neg, ← Complex.exp_conj]
      congr 1; simp [neg_div, map_ofNat (starRingEnd ℂ) 2]
    rw [colouredJones_figureEight_root hr, h4, h4', volume_conjecture_figureEight_borromean.1 (N + 1),
      BraidsAndKnots.KashaevLHopitalFigureEight.kashaevFigureEight]
    have : ∑ k ∈ Finset.range (N + 1), ∏ j ∈ Finset.range k, (1 - kashaevRoot (N + 1) ^ (j + 1))
          * (1 - (starRingEnd ℂ) (kashaevRoot (N + 1)) ^ (j + 1))
        = ((∑ k ∈ Finset.range (N + 1), ∏ j ∈ Finset.Icc 1 k, ‖1 - kashaevRoot (N + 1) ^ j‖ ^ 2 : ℝ) : ℂ) := by
      push_cast
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Finset.range_eq_Ico, Finset.prod_Ico_add' (fun j => (1 - kashaevRoot (N + 1) ^ j)
        * (1 - (starRingEnd ℂ) (kashaevRoot (N + 1)) ^ j)) 0 k 1]
      refine Finset.prod_congr (by ext; simp [Nat.lt_succ_iff]) fun j _ => ?_
      rw [← map_pow, ← map_one (starRingEnd ℂ), ← map_sub, map_one, Complex.mul_conj, Complex.normSq_eq_norm_sq]
      push_cast; rfl
    rw [this, Complex.norm_real, Real.norm_of_nonneg]
    exact Finset.sum_nonneg fun k _ => Finset.prod_nonneg fun j _ => sq_nonneg _
  simp only [key]
  exact volume_conjecture_figureEight_borromean.2.1.comp (Filter.tendsto_add_atTop_nat 1)

end QOU.Knot.FigureEightVolume
