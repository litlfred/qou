import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.NormKzOmegaLe
import Mathlib.Analysis.ODE.ExistUnique

/-!
# `AssociatorKZ`, step 5 of 13: `eqOn_of_isKZSol`

Split from `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.AssociatorKZ`. Names and namespaces are unchanged.

Archimedean step: `eqOn_of_isKZSol`
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]

omit [CompleteSpace R] in
/-- **Uniqueness for the KZ equation on `(0, 1)`.** Two solutions agreeing at one point of
`(0, 1)` agree on all of `(0, 1)` (Gronwall). -/
theorem eqOn_of_isKZSol {A B : R} {f g : ℝ → R} (hf : IsKZSol A B f) (hg : IsKZSol A B g)
    {t₀ : ℝ} (ht₀ : t₀ ∈ Ioo (0 : ℝ) 1) (h : f t₀ = g t₀) : EqOn f g (Ioo 0 1) := by
  intro t ht
  set a := min t t₀ / 2 with ha_def
  set b := (max t t₀ + 1) / 2 with hb_def
  have hmin : 0 < min t t₀ := lt_min ht.1 ht₀.1
  have hmax : max t t₀ < 1 := max_lt ht.2 ht₀.2
  have ha : 0 < a := by positivity
  have hb : b < 1 := by rw [hb_def]; linarith
  have hsub : Icc a b ⊆ Ioo (0 : ℝ) 1 := fun s hs => ⟨ha.trans_le hs.1, hs.2.trans_lt hb⟩
  have hcont : ∀ {F : ℝ → R}, IsKZSol A B F → ContinuousOn F (Icc a b) :=
    fun hF s hs => (hF s (hsub hs)).continuousAt.continuousWithinAt
  set K : NNReal := Real.toNNReal (‖A‖ / a + ‖B‖ / (1 - b))
  have hK : ∀ s ∈ Ioo a b, LipschitzOnWith K (fun X => kzΩ A B s * X) univ := by
    intro s hs
    refine (LipschitzWith.of_dist_le_mul fun x y => ?_).lipschitzOnWith
    rw [dist_eq_norm, dist_eq_norm, ← mul_sub]
    refine (norm_mul_le _ _).trans ?_
    gcongr
    rw [Real.coe_toNNReal _ (add_nonneg (div_nonneg (norm_nonneg _) ha.le)
      (div_nonneg (norm_nonneg _) (by linarith)))]
    exact norm_kzΩ_le A B ha hb hs
  have hmin_le : min t t₀ ≤ t₀ := min_le_right _ _
  have hle_max : t₀ ≤ max t t₀ := le_max_right _ _
  have ht₀ab : t₀ ∈ Ioo a b := ⟨by rw [ha_def]; linarith, by rw [hb_def]; linarith⟩
  have htab : t ∈ Icc a b :=
    ⟨by rw [ha_def]; linarith [min_le_left t t₀], by rw [hb_def]; linarith [le_max_left t t₀]⟩
  exact ODE_solution_unique_of_mem_Icc (v := fun s X => kzΩ A B s * X) (s := fun _ => univ)
    hK ht₀ab (hcont hf) (fun s hs => hf s (hsub (Ioo_subset_Icc_self hs)))
    (fun _ _ => mem_univ _) (hcont hg) (fun s hs => hg s (hsub (Ioo_subset_Icc_self hs)))
    (fun _ _ => mem_univ _) h htab

end QOU.KZ.AssociatorKZ
