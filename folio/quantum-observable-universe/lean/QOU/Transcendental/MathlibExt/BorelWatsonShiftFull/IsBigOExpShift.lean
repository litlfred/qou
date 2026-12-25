import QOU.Transcendental.MathlibExt.BorelWatsonShiftFull.TendstoAddRightShifted
import QOU.Transcendental.MathlibExt.BorelWatsonUniqueness
import MathlibExt.BorelWatsonBoundary
import QOU.Transcendental.MathlibExt.BorelWatsonShift

/-!
# `BorelWatsonShiftFull`, step 3 of 5: `isBigO_exp_shift`

Split from `QOU.Transcendental.MathlibExt.BorelWatsonShiftFull` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isBigO_exp_shift
-/


namespace Borel

open Filter Bornology Topology Complex Set Asymptotics
open scoped Topology


/-- **Growth-bound transport.** The brick-3 growth hypothesis
    `∃ c < 2, ∃ B, f =O exp(B‖z‖^c)` on `{re > ε}` moves to the same shape for
    `w ↦ f(w+ε)` on `{re > 0}`. After `comp_tendsto` (giving
    `f' =O exp(B‖w+ε‖^c)`), the exponent/coefficient are normalized to
    `c' = max c 0 ∈ [0,2)`, `B' = max B 0 · 2^{c'}`, using `‖w+ε‖ ≤ 2‖w‖` and
    rpow monotonicity — all valid eventually since `‖w‖ → ∞` on `cobounded`. -/
theorem isBigO_exp_shift {E : Type*} [NormedAddCommGroup E] {f : ℂ → E} {ε : ℝ}
    (hf : ∃ c < (2 : ℝ), ∃ B, f =O[cobounded ℂ ⊓ 𝓟 {z : ℂ | ε < z.re}]
      fun z => Real.exp (B * ‖z‖ ^ c)) :
    ∃ c < (2 : ℝ), ∃ B, (fun w => f (w + (ε : ℂ)))
      =O[cobounded ℂ ⊓ 𝓟 {z : ℂ | 0 < z.re}] fun z => Real.exp (B * ‖z‖ ^ c) := by
  obtain ⟨c, hc, B, hO⟩ := hf
  set S : Set ℂ := {z : ℂ | 0 < z.re}
  set c' : ℝ := max c 0 with hc'
  have hc'0 : 0 ≤ c' := le_max_right _ _
  have hcc' : c ≤ c' := le_max_left _ _
  -- eventually ‖w‖ is large on the working filter
  have hnorm : Tendsto (fun w : ℂ => ‖w‖) (cobounded ℂ ⊓ 𝓟 S) atTop :=
    tendsto_norm_cobounded_atTop.mono_left inf_le_left
  -- f' =O exp(B‖w+ε‖^c)
  have h1 : (fun w => f (w + (ε : ℂ))) =O[cobounded ℂ ⊓ 𝓟 S]
      fun w => Real.exp (B * ‖w + (ε : ℂ)‖ ^ c) := by
    have := hO.comp_tendsto (tendsto_addRight_shifted ε)
    simpa [Function.comp_def, S] using this
  refine ⟨c', max_lt hc (by norm_num), max B 0 * 2 ^ c', h1.trans (IsBigO.of_bound 1 ?_)⟩
  -- ∀ᶠ w, ‖exp(B‖w+ε‖^c)‖ ≤ 1 * ‖exp(B'‖w‖^c')‖
  filter_upwards [hnorm.eventually_ge_atTop (max 1 (‖(ε : ℂ)‖ + 1))] with w hw
  have hwε : ‖(ε : ℂ)‖ + 1 ≤ ‖w‖ := le_trans (le_max_right _ _) hw
  have hw1 : (1 : ℝ) ≤ ‖w‖ := le_trans (le_max_left _ _) hw
  have hw0 : (0 : ℝ) < ‖w‖ := lt_of_lt_of_le one_pos hw1
  have htri : ‖w + (ε : ℂ)‖ ≤ 2 * ‖w‖ := by
    calc ‖w + (ε : ℂ)‖ ≤ ‖w‖ + ‖(ε : ℂ)‖ := norm_add_le _ _
      _ ≤ ‖w‖ + ‖w‖ := by linarith
      _ = 2 * ‖w‖ := by ring
  have hwε1 : (1 : ℝ) ≤ ‖w + (ε : ℂ)‖ := by
    have := norm_sub_norm_le w (-(ε : ℂ))
    simp only [sub_neg_eq_add, norm_neg] at this
    linarith
  -- the core exponent inequality: B‖w+ε‖^c ≤ (max B 0 · 2^c')‖w‖^c'
  have key : B * ‖w + (ε : ℂ)‖ ^ c ≤ (max B 0 * 2 ^ c') * ‖w‖ ^ c' := by
    have e1 : ‖w + (ε : ℂ)‖ ^ c ≤ ‖w + (ε : ℂ)‖ ^ c' :=
      Real.rpow_le_rpow_of_exponent_le hwε1 hcc'
    have e2 : ‖w + (ε : ℂ)‖ ^ c' ≤ (2 * ‖w‖) ^ c' :=
      Real.rpow_le_rpow (norm_nonneg _) htri hc'0
    have e3 : (2 * ‖w‖) ^ c' = 2 ^ c' * ‖w‖ ^ c' :=
      Real.mul_rpow (by norm_num) (norm_nonneg _)
    have hbnd : ‖w + (ε : ℂ)‖ ^ c ≤ 2 ^ c' * ‖w‖ ^ c' := le_trans e1 (e3 ▸ e2)
    calc B * ‖w + (ε : ℂ)‖ ^ c
        ≤ max B 0 * ‖w + (ε : ℂ)‖ ^ c :=
          mul_le_mul_of_nonneg_right (le_max_left B 0)
            (Real.rpow_nonneg (norm_nonneg _) _)
      _ ≤ max B 0 * (2 ^ c' * ‖w‖ ^ c') :=
          mul_le_mul_of_nonneg_left hbnd (le_max_right B 0)
      _ = (max B 0 * 2 ^ c') * ‖w‖ ^ c' := by ring
  rw [one_mul, Real.norm_of_nonneg (Real.exp_nonneg _),
    Real.norm_of_nonneg (Real.exp_nonneg _)]
  exact Real.exp_le_exp.mpr key


end Borel
