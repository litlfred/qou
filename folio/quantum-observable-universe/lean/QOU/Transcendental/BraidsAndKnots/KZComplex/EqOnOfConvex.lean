import QOU.Transcendental.BraidsAndKnots.KZComplex.IsKZSolOnMulConst
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 10 of 11: `eqOn_of_convex`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eqOn_of_convex
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


section Uniqueness

omit [CompleteSpace R] in
/-- **Uniqueness on a convex set.** Two solutions of a linear holomorphic equation `X' = Ω X` on a
convex set `U` (with `Ω` continuous on `U`) that agree at one point agree on `U`: restrict to the
segment from that point and apply Gronwall. -/
theorem eqOn_of_convex {Ω : ℂ → R} {U : Set ℂ} (hU : Convex ℝ U) (hΩ : ContinuousOn Ω U)
    {X Y : ℂ → R} (hX : ∀ z ∈ U, HasDerivAt X (Ω z * X z) z)
    (hY : ∀ z ∈ U, HasDerivAt Y (Ω z * Y z) z) {c : ℂ} (hc : c ∈ U) (h : X c = Y c) :
    EqOn X Y U := by
  intro z hz
  set γ : ℝ → ℂ := fun s => c + (s : ℂ) * (z - c) with hγ
  have hγU : ∀ s ∈ Icc (0 : ℝ) 1, γ s ∈ U := by
    intro s hs
    have := hU.add_smul_sub_mem hc hz hs
    simpa [γ, Complex.real_smul] using this
  have hγ' : ∀ s : ℝ, HasDerivAt γ (z - c) s := by
    intro s
    have := (((hasDerivAt_id s).ofReal_comp).mul_const (z - c)).const_add c
    simpa [γ] using this
  have hγc : Continuous γ := by simp only [γ]; fun_prop
  have hcpt : IsCompact (γ '' Icc 0 1) := isCompact_Icc.image hγc
  obtain ⟨M, hM⟩ := hcpt.exists_bound_of_continuousOn
    (hΩ.mono (by rintro _ ⟨s, hs, rfl⟩; exact hγU s hs))
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM _ ⟨0, left_mem_Icc.2 zero_le_one, rfl⟩)
  set K : NNReal := Real.toNNReal (‖z - c‖ * M)
  have hv : ∀ s ∈ Ico (0 : ℝ) 1,
      LipschitzOnWith K (fun W : R => (z - c) • (Ω (γ s) * W)) univ := by
    intro s hs
    refine (LipschitzWith.of_dist_le_mul fun x y => ?_).lipschitzOnWith
    rw [dist_eq_norm, dist_eq_norm, ← smul_sub, ← mul_sub, norm_smul,
      Real.coe_toNNReal _ (mul_nonneg (norm_nonneg _) hM0), mul_assoc]
    gcongr
    refine (norm_mul_le _ _).trans ?_
    gcongr
    exact hM _ ⟨s, Ico_subset_Icc_self hs, rfl⟩
  have hd : ∀ {F : ℂ → R}, (∀ w ∈ U, HasDerivAt F (Ω w * F w) w) → ∀ s ∈ Icc (0 : ℝ) 1,
      HasDerivAt (F ∘ γ) ((z - c) • (Ω (γ s) * F (γ s))) s :=
    fun hF s hs => (hF _ (hγU s hs)).scomp s (hγ' s)
  have key := ODE_solution_unique_of_mem_Icc_right
    (v := fun s W => (z - c) • (Ω (γ s) * W)) (s := fun _ => univ) (K := K)
    (f := X ∘ γ) (g := Y ∘ γ) (a := 0) (b := 1) hv
    (fun s hs => (hd hX s hs).continuousAt.continuousWithinAt)
    (fun s hs => (hd hX s (Ico_subset_Icc_self hs)).hasDerivWithinAt)
    (fun _ _ => mem_univ _)
    (fun s hs => (hd hY s hs).continuousAt.continuousWithinAt)
    (fun s hs => (hd hY s (Ico_subset_Icc_self hs)).hasDerivWithinAt)
    (fun _ _ => mem_univ _)
    (by simpa [γ] using h)
  simpa [γ] using key (right_mem_Icc.2 zero_le_one)


end Uniqueness
end QOU.KZ.KZComplex
