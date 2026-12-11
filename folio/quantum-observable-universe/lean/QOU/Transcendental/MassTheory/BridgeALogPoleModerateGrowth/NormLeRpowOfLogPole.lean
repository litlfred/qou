import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `BridgeALogPoleModerateGrowth`, step 1 of 2: `norm_le_rpow_of_logPole`

Split from `QOU.Transcendental.MassTheory.BridgeALogPoleModerateGrowth` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BridgeALogPoleModerateGrowth.lean`.

Archimedean step: T3 norm_le_rpow_of_logPole
-/

set_option autoImplicit false

namespace QOU.Mass.BridgeALogPoleModerateGrowth

open Set Real

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Moderate growth at a logarithmic pole.** If `‖f' t‖ ≤ (K / t) ‖f t‖` on `(0, 1]`, then
`‖f t‖ ≤ ‖f 1‖ · t^{-K}` on `(0, 1]`. -/
theorem norm_le_rpow_of_logPole {f f' : ℝ → E} {K : ℝ}
    (hf : ∀ t ∈ Ioc (0 : ℝ) 1, HasDerivAt f (f' t) t)
    (hb : ∀ t ∈ Ioc (0 : ℝ) 1, ‖f' t‖ ≤ K / t * ‖f t‖) :
    ∀ t ∈ Ioc (0 : ℝ) 1, ‖f t‖ ≤ ‖f 1‖ * t ^ (-K) := by
  intro t ht
  -- the substitution `t = e^{-s}` maps `[0, ∞)` onto `(0, 1]`
  have hmem : ∀ s : ℝ, 0 ≤ s → rexp (-s) ∈ Ioc (0 : ℝ) 1 := fun s hs =>
    ⟨exp_pos _, exp_le_one_iff.mpr (neg_nonpos.mpr hs)⟩
  set g : ℝ → E := fun s => f (rexp (-s)) with hg
  set g' : ℝ → E := fun s => (rexp (-s) * -1) • f' (rexp (-s)) with hg'
  have hderiv : ∀ s : ℝ, 0 ≤ s → HasDerivAt g (g' s) s := by
    intro s hs
    have hexp : HasDerivAt (fun x : ℝ => rexp (-x)) (rexp (-s) * -1) s :=
      (hasDerivAt_neg s).exp
    exact (hf _ (hmem s hs)).scomp s hexp
  have hbound : ∀ s : ℝ, 0 ≤ s → ‖g' s‖ ≤ K * ‖g s‖ + 0 := by
    intro s hs
    have he : 0 < rexp (-s) := exp_pos _
    have h1 := hb _ (hmem s hs)
    simp only [hg', hg, norm_smul, Real.norm_eq_abs, abs_mul, abs_neg, abs_one, mul_one,
      abs_of_pos he, add_zero]
    calc rexp (-s) * ‖f' (rexp (-s))‖
        ≤ rexp (-s) * (K / rexp (-s) * ‖f (rexp (-s))‖) :=
          mul_le_mul_of_nonneg_left h1 he.le
      _ = K * ‖f (rexp (-s))‖ := by field_simp
  set S : ℝ := -Real.log t with hS
  have hS0 : 0 ≤ S := neg_nonneg.mpr (Real.log_nonpos ht.1.le ht.2)
  have hgr := norm_le_gronwallBound_of_norm_deriv_right_le (f := g) (f' := g') (δ := ‖g 0‖)
    (K := K) (ε := 0) (a := 0) (b := S)
    (fun x hx => (hderiv x hx.1).continuousAt.continuousWithinAt)
    (fun x hx => (hderiv x hx.1).hasDerivWithinAt) le_rfl
    (fun x hx => hbound x hx.1) S ⟨hS0, le_rfl⟩
  have hgS : g S = f t := by
    simp only [hg, hS, neg_neg, Real.exp_log ht.1]
  have hg0 : g 0 = f 1 := by simp [hg]
  rw [gronwallBound_ε0, hgS, hg0, sub_zero] at hgr
  have hpow : rexp (K * S) = t ^ (-K) := by
    rw [Real.rpow_def_of_pos ht.1, hS]
    ring_nf
  rwa [hpow] at hgr

end QOU.Mass.BridgeALogPoleModerateGrowth
