import QOU.BraidsAndKnots.NeumannFrames.ExistsHomToSL2C
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.FiniteOfIsolated
import QOU.Transcendental.HyperbolicVolume.ThickThin.DevBasePt
import QOU.Transcendental.HyperbolicVolume.ThickThin.Kleinian

/-!
# A discrete torsion-free group acts freely and properly

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`. The sum of the squares of the entries of `γ` is
`2 cosh d(o, γ o)`, so finitely many elements move the base point a bounded distance. If `γ` fixes a point, all powers of `γ` move the base
point a bounded distance, so `γ` has finite order.

Archimedean step: T3 kleinian_of_torsionFree
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

/-- **A discrete torsion-free group acts freely and properly.** -/
theorem kleinian_of_torsionFree {Γ : Subgroup SL2C} {ε : ℝ} (hε : 0 < ε) (h : ∀ γ ∈ Γ, (∀ i j, ‖γ i j - (1 : SL2C) i j‖ < ε) → γ = 1)
    (ht : ∀ γ : Γ, IsOfFinOrder γ → γ = 1) {φ : Γ →* SL2} (hφ : ∀ γ, toSL2C (φ γ) = γ) : Kleinian φ := by
  have hent : ∀ (g : SL2) i j, ‖toSL2C g i j‖ ^ 2 ≤ 2 * Real.cosh (dist basePt (smulH g basePt)) := fun g i j => by
    have h1 := dev_basePt g
    have h2 : ‖e00 (ent g)‖ ^ 2 + ‖e01 (ent g)‖ ^ 2 + ‖e10 (ent g)‖ ^ 2 + ‖e11 (ent g)‖ ^ 2 = 2 * Real.cosh (dist basePt (smulH g basePt)) := by
      simp only [dev, devE, trE, Complex.sq_norm, Complex.normSq_apply, Complex.sub_re, Complex.sub_im, Complex.add_re, Complex.one_re, Complex.one_im] at h1 ⊢
      linear_combination -h1
    fin_cases i <;> fin_cases j
    · show ‖e00 (ent g)‖ ^ 2 ≤ _; nlinarith [sq_nonneg ‖e01 (ent g)‖, sq_nonneg ‖e10 (ent g)‖, sq_nonneg ‖e11 (ent g)‖]
    · show ‖e01 (ent g)‖ ^ 2 ≤ _; nlinarith [sq_nonneg ‖e00 (ent g)‖, sq_nonneg ‖e10 (ent g)‖, sq_nonneg ‖e11 (ent g)‖]
    · show ‖e10 (ent g)‖ ^ 2 ≤ _; nlinarith [sq_nonneg ‖e00 (ent g)‖, sq_nonneg ‖e01 (ent g)‖, sq_nonneg ‖e11 (ent g)‖]
    · show ‖e11 (ent g)‖ ^ 2 ≤ _; nlinarith [sq_nonneg ‖e00 (ent g)‖, sq_nonneg ‖e01 (ent g)‖, sq_nonneg ‖e10 (ent g)‖]
  have hfin : ∀ r : ℝ, {γ : Γ | dist basePt (smulH (φ γ) basePt) ≤ r}.Finite := fun r => by
    have h1 := (finite_of_isolated hε h (2 * Real.cosh r + 1)).preimage (f := (Subtype.val : Γ → SL2C)) Subtype.val_injective.injOn
    refine h1.subset fun γ hγ => ⟨γ.2, fun i j => ?_⟩
    have h2 := hent (φ γ) i j
    rw [hφ] at h2
    have h3 : Real.cosh (dist basePt (smulH (φ γ) basePt)) ≤ Real.cosh r :=
      Real.cosh_le_cosh.2 (by rw [abs_of_nonneg dist_nonneg]; exact le_trans hγ (le_abs_self r))
    nlinarith [sq_nonneg (‖(γ : SL2C) i j‖ - 1)]
  refine ⟨fun γ y hy => ht γ ?_, hfin⟩
  have hpow : ∀ n : ℕ, smulH (φ (γ ^ n)) y = y := fun n => by
    induction n with
    | zero => rw [pow_zero, map_one, smulH_one]
    | succ n ih => rw [pow_succ, map_mul, smulH_mul, hy, ih]
  by_contra hn
  refine Set.infinite_range_of_injective (injective_pow_iff_not_isOfFinOrder.2 hn) ((hfin (2 * dist basePt y)).subset ?_)
  rintro _ ⟨n, rfl⟩
  have h1 := dist_triangle basePt y (smulH (φ (γ ^ n)) basePt)
  have h2 : dist y (smulH (φ (γ ^ n)) basePt) = dist basePt y := by
    conv_lhs => rw [← hpow n]
    rw [dist_smulH, dist_comm]
  show dist basePt (smulH (φ (γ ^ n)) basePt) ≤ _
  linarith

end QOU.HyperbolicVolume.Neumann
