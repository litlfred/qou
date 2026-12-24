import QOU.Transcendental.FluidDynamics.DSSObstructions.QKappaIsRootOfUnity
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# `DSSObstructions`, step 3 of 5: `lerayEnstrophy_blowup`

Split from `QOU.Transcendental.FluidDynamics.DSSObstructions` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lerayEnstrophy_blowup
-/


namespace QOU.FluidDynamics.DSSObstructions


/-- **L3.** If the rescaled profile enstrophy `E` is periodic in `s` with period
    `P > 0` and positive at some `s₀`, the physical enstrophy is unbounded as
    `t → T⁻`: for every `M` and every `ε > 0` there is `t ∈ (T - ε, T)` with
    enstrophy `> M`. -/
theorem lerayEnstrophy_blowup {E : ℝ → ℝ} {P : ℝ} (hP : 0 < P)
    (hper : Function.Periodic E P) {s₀ : ℝ} (hs₀ : 0 < E s₀) (T : ℝ) :
    ∀ M ε : ℝ, 0 < ε → ∃ t, T - ε < t ∧ t < T ∧ M < lerayEnstrophy E T t := by
  intro M ε hε
  set S : ℝ := max (-Real.log ε) (2 * M / E s₀) with hSdef
  obtain ⟨n, hn⟩ := exists_nat_gt ((S - s₀) / P)
  set s : ℝ := s₀ + n * P with hs
  have hsS : S < s := by
    have := (div_lt_iff₀ hP).mp hn
    linarith
  refine ⟨T - Real.exp (-s), ?_, ?_, ?_⟩
  · have h1 : -Real.log ε < s := lt_of_le_of_lt (le_max_left _ _) hsS
    have : Real.exp (-s) < ε := by
      calc Real.exp (-s) < Real.exp (Real.log ε) := Real.exp_lt_exp.mpr (by linarith)
        _ = ε := Real.exp_log hε
    linarith
  · have := Real.exp_pos (-s)
    linarith
  · unfold lerayEnstrophy
    have hTt : T - (T - Real.exp (-s)) = Real.exp (-s) := by ring
    rw [hTt, Real.log_exp, neg_neg]
    have hEs : E s = E s₀ := by rw [hs]; exact (hper.nat_mul n) s₀
    rw [hEs]
    have hsqrt : Real.sqrt (Real.exp (-s)) = Real.exp (-s / 2) := by
      rw [show -s = (-s / 2) + (-s / 2) by ring, Real.exp_add,
        Real.sqrt_mul_self (Real.exp_pos _).le]
      ring_nf
    rw [hsqrt, div_eq_mul_inv, ← Real.exp_neg, show -(-s / 2) = s / 2 by ring]
    have h2 : 2 * M / E s₀ < s := lt_of_le_of_lt (le_max_right _ _) hsS
    have h3 : 2 * M < s * E s₀ := (div_lt_iff₀ hs₀).mp h2
    have h4 : s / 2 + 1 ≤ Real.exp (s / 2) := by
      have := Real.add_one_le_exp (s / 2); linarith
    have h5 : E s₀ * (s / 2 + 1) ≤ E s₀ * Real.exp (s / 2) :=
      mul_le_mul_of_nonneg_left h4 hs₀.le
    nlinarith


end QOU.FluidDynamics.DSSObstructions
