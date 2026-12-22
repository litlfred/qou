import QOU.Transcendental.BraidsAndKnots.KZEdge.ExistsHasDerivAtRingInverse

/-!
# `KZEdge`, step 13 of 13: `edge`

Split from `QOU.Transcendental.BraidsAndKnots.KZEdge` so that each module carries one archimedean step.
The file's overview is in `KZEdge.lean`. Statement and proof unchanged.

Archimedean step: T3 edge
-/

namespace QOU.KZ.KZEdge
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-- **The edge theorem.** Let `N` solve the two-variable system on the square in an edge chart,
with unit values. Then there are `δ > 0` and units `c(s)` with `F(s, ε) = N(s, ε) c(s)` on
`(0, 1) × (0, δ)`, and `c(s) G(s)` is constant for every three-point KZ solution `G`. -/
theorem edge (P Q E A B : R) (hE : NonResonant E) (hEP : Commute E P) (hEQ : Commute E Q)
    {N : ℝ × ℝ → R}
    (hN : Flat2D.IsSol2 (fun q => Ωs P Q B q.1 q.2) (fun q => Ωe E A B q.1 q.2) N sq)
    (hNu : ∀ q ∈ sq, IsUnit (N q)) :
    ∃ δ > 0, δ < 1 ∧ ∃ c : ℝ → R, (∀ s ∈ Ioo (0 : ℝ) 1, IsUnit (c s)) ∧
      (∀ s ∈ Ioo (0 : ℝ) 1, ∀ ε ∈ Ioo (0 : ℝ) δ, F E A B hE s ε = N (s, ε) * c s) ∧
      ∀ G : ℝ → R, AssociatorKZ.IsKZSol P Q G → ∃ a, ∀ s ∈ Ioo (0 : ℝ) 1, c s * G s = a := by
  obtain ⟨δH, hδH, hHu⟩ := exists_isUnit_hpar E hE (Mt A B) (hC A B) (by norm_num)
    (by norm_num) hθ (hMb A B)
  set δ : ℝ := min (1 / 2) δH with hδdef
  have hδ : 0 < δ := lt_min (by norm_num) hδH
  have hδ1 : δ ≤ 1 / 2 := min_le_left _ _
  have hδ2 : δ ≤ δH := min_le_right _ _
  set ε0 : ℝ := δ / 2 with hε0def
  have hε0 : ε0 ∈ Ioo (0 : ℝ) δ := ⟨by positivity, by linarith⟩
  set c : ℝ → R := fun s => Ring.inverse (N (s, ε0)) * F E A B hE s ε0 with hcdef
  have hsq : ∀ {s e : ℝ}, s ∈ Ioo (0 : ℝ) 1 → e ∈ Ioo (0 : ℝ) (9 / 10) → (s, e) ∈ sq :=
    fun hs he => ⟨hs, he.1, by linarith [he.2]⟩
  have hIoo : ∀ {e : ℝ}, e ∈ Ioo (0 : ℝ) δ → e ∈ Ioo (0 : ℝ) (9 / 10) :=
    fun he => ⟨he.1, by linarith [he.2]⟩
  -- `F = N c`
  have hFN : ∀ s ∈ Ioo (0 : ℝ) 1, ∀ ε ∈ Ioo (0 : ℝ) δ, F E A B hE s ε = N (s, ε) * c s := by
    intro s hs ε hε
    have hv : Ring.inverse (N (s, ε)) * F E A B hE s ε = c s :=
      Flat2D.eq_of_hasDerivAt_zero_Ioo (h := fun e => Ring.inverse (N (s, e)) * F E A B hE s e)
        (fun e he => Flat2D.hasDerivAt_inverse_mul (hN (s, e) (hsq hs he)).2
          (hasDerivAt_F_e E A B hE (Ioo_subset_Icc_self hs) he.1 he.2) (hNu _ (hsq hs he)))
        (hIoo hε) (hIoo hε0)
    rw [← hv, ← mul_assoc, Ring.mul_inverse_cancel _ (hNu _ (hsq hs (hIoo hε))), one_mul]
  -- `c` is a unit
  have hcu : ∀ s ∈ Ioo (0 : ℝ) 1, IsUnit (c s) := by
    intro s hs
    have hFu : IsUnit (F E A B hE s ε0) := by
      refine IsUnit.mul (hHu _ (ofReal_mem_U (Ioo_subset_Icc_self hs)) _ ?_) (isUnit_cpowA E _)
      rw [Complex.norm_real, Real.norm_of_nonneg hε0.1.le]; linarith [hε0.2]
    exact (hNu _ (hsq hs (hIoo hε0))).ringInverse.mul hFu
  -- `c` is differentiable
  have hcd : ∀ s ∈ Ioo (0 : ℝ) 1, ∃ c', HasDerivAt c c' s := by
    intro s hs
    obtain ⟨d, hd⟩ := exists_hasDerivAt_ringInverse (hN (s, ε0) (hsq hs (hIoo hε0))).1
      (hNu _ (hsq hs (hIoo hε0)))
    have hF := hasDerivAt_F_s E A B hE (Ioo_subset_Icc_self hs)
      (ε := ε0) (by rw [abs_of_pos hε0.1]; linarith [hε0.2])
    exact ⟨_, hd.mul hF⟩
  -- `c' = −c Ω⁰`
  have hc' : ∀ s ∈ Ioo (0 : ℝ) 1, HasDerivAt c (-(c s * Ω0 P Q s)) s := by
    intro s hs
    obtain ⟨c', hc'⟩ := hcd s hs
    suffices e : c' = -(c s * Ω0 P Q s) by rw [← e]; exact hc'
    refine gauge_zero P Q E A B hE hEP hEQ hs (hcu s hs) hδ fun t ht htδ => ?_
    have htI : t ∈ Ioo (0 : ℝ) δ := ⟨ht, htδ⟩
    have hNc := (hN (s, t) (hsq hs (hIoo htI))).1.mul hc'
    have hev : (fun w : ℝ => F E A B hE w t) =ᶠ[𝓝 s] fun w => N (w, t) * c w := by
      filter_upwards [Ioo_mem_nhds hs.1 hs.2] with w hw
      exact hFN w hw t htI
    have hF := hasDerivAt_F_s E A B hE (Ioo_subset_Icc_self hs)
      (ε := t) (by rw [abs_of_pos ht]; linarith [hδ1])
    rw [hF.unique (hNc.congr_of_eventuallyEq hev), hFN s hs t htI]
    simp only
    rw [mul_assoc (N (s, t)) (c s), ← mul_assoc (c s), Ring.mul_inverse_cancel _ (hcu s hs),
      one_mul, mul_assoc]
  refine ⟨δ, hδ, by linarith, c, hcu, hFN, fun G hG => ?_⟩
  have hz : ∀ s ∈ Ioo (0 : ℝ) 1, HasDerivAt (fun s => c s * G s) 0 s := by
    intro s hs
    have h := (hc' s hs).mul (hG s hs)
    rw [← Ω0_ofReal] at h
    convert h using 1
    noncomm_ring
  refine ⟨c (1 / 2) * G (1 / 2), fun s hs => ?_⟩
  exact Flat2D.eq_of_hasDerivAt_zero_Ioo hz hs ⟨by norm_num, by norm_num⟩

end QOU.KZ.KZEdge
