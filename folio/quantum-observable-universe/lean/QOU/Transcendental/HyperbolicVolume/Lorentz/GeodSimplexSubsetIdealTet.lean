import QOU.Transcendental.HyperbolicVolume.Lorentz.GeodSimplexInr

set_option autoImplicit false

/-!
# The Lorentz model and geodesic simplices: `geodSimplex_subset_idealTet`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Lorentz`.

Archimedean step: T3 `geodSimplex_subset_idealTet`
-/

open MeasureTheory Complex QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume

/-- **Every geodesic simplex lies in an ideal tetrahedron.** Push each vertex out along the
ray from the barycentre `O = Σ Xᵢ` to the sphere at infinity: `Nᵢ = Xᵢ − sᵢ O` is null, and
`Σ Nᵢ = (1 − Σ sᵢ) O`, so each `Xᵢ` is a nonnegative combination of the `Nᵢ`. -/
theorem geodSimplex_subset_idealTet (P : Fin 4 → H3 ⊕ Option ℂ) :
    ∃ v : Fin 4 → Option ℂ, geodSimplex P ⊆ idealTet v := by
  by_cases hfin : ∃ k p, P k = .inl p
  swap
  · push_neg at hfin
    have hb : ∀ i, ∃ b, P i = .inr b := fun i => by
      cases h : P i with
      | inl p => exact absurd h (hfin i p)
      | inr b => exact ⟨b, rfl⟩
    choose v hv using hb
    refine ⟨v, ?_⟩
    rw [show P = Sum.inr ∘ v from funext hv, geodSimplex_inr]
  obtain ⟨k, pk, hk⟩ := hfin
  set X : Fin 4 → ℝ × ℂ × ℝ := fun i => lift (P i) with hXdef
  have hXc : ∀ i, Causal (X i) := fun i => causal_lift _
  set O := ∑ i, X i with hOdef
  have hOc : Causal O := causal_sum X hXc _
  have hO : 0 < Q O := by
    have h1 : O = X k + ∑ i ∈ Finset.univ.erase k, X i :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ k)).symm
    have h2 := Q_add_ge (hXc k) (causal_sum X hXc (Finset.univ.erase k))
    have h3 : Q (X k) = pk.t ^ 2 := by simp only [X, hk, lift, Q_liftH]
    have h4 : 0 < pk.t ^ 2 := by have := pk.pos; positivity
    rw [h1]; linarith
  set s : Fin 4 → ℝ := fun i => pushT (X i) O with hsdef
  set N : Fin 4 → ℝ × ℂ × ℝ := fun i => X i - s i • O with hNdef
  have hN : ∀ i, Causal (N i) ∧ Q (N i) = 0 := fun i => push_causal_null hOc hO
  have hs : ∀ i, 0 ≤ s i := fun i => pushT_nonneg (hXc i) hOc hO
  have hXN : ∀ i, X i = N i + s i • O := fun i => by simp [N]
  set S := ∑ i, s i with hSdef
  have hsumN : ∑ i, N i = (1 - S) • O := by
    simp only [N, Finset.sum_sub_distrib, ← Finset.sum_smul, sub_smul, one_smul, hOdef, hSdef]
  choose κ hκ b hb using fun i => null_eq_smul (hN i).1 (hN i).2
  have hlift : ∀ μ : Fin 4 → ℝ, ∑ i, μ i • lift (P i) = ∑ i, μ i • N i + (∑ i, μ i * s i) • O := by
    intro μ
    calc ∑ i, μ i • lift (P i) = ∑ i, μ i • (N i + s i • O) :=
          Finset.sum_congr rfl fun i _ => by rw [← hXN i]
      _ = ∑ i, μ i • N i + (∑ i, μ i * s i) • O := by
          simp only [smul_add, Finset.sum_add_distrib, smul_smul, Finset.sum_smul]
  by_cases hS : S < 1
  · refine ⟨b, ?_⟩
    rintro q ⟨μ, hμ, hq⟩
    set c := (∑ i, μ i * s i) * (1 - S)⁻¹ with hcdef
    have hc : 0 ≤ c := mul_nonneg (Finset.sum_nonneg fun i _ => mul_nonneg (hμ i) (hs i))
      (inv_nonneg.2 (by linarith))
    refine ⟨fun i => (μ i + c) * κ i, fun i => mul_nonneg (add_nonneg (hμ i) hc) (hκ i), ?_⟩
    have hO' : O = (1 - S)⁻¹ • ∑ i, N i := by
      rw [hsumN, smul_smul, inv_mul_cancel₀ (by linarith), one_smul]
    rw [hq, hlift]
    calc ∑ i, μ i • N i + (∑ i, μ i * s i) • O = ∑ i, μ i • N i + c • ∑ i, N i := by
          rw [hO', smul_smul]
      _ = ∑ i, (μ i + c) • N i := by
          rw [Finset.smul_sum, ← Finset.sum_add_distrib]; simp only [add_smul]
      _ = ∑ i, ((μ i + c) * κ i) • liftB (b i) :=
          Finset.sum_congr rfl fun i _ => by rw [hb i, smul_smul]
  · -- every pushed vertex is `0`: all vertices are multiples of `O`
    obtain ⟨hOa, hOd⟩ := pos_of_Q_pos hOc hO
    have hd := congrArg (fun Y : ℝ × ℂ × ℝ => Y.2.2) hsumN
    have ha := congrArg (fun Y : ℝ × ℂ × ℝ => Y.1) hsumN
    simp only [Prod.snd_sum, Prod.fst_sum, Prod.smul_snd, Prod.smul_fst, smul_eq_mul] at hd ha
    have hd0 : ∀ i ∈ (Finset.univ : Finset (Fin 4)), 0 ≤ (N i).2.2 := fun i _ => (hN i).1.2.2
    have ha0 : ∀ i ∈ (Finset.univ : Finset (Fin 4)), 0 ≤ (N i).1 := fun i _ => (hN i).1.2.1
    have hsd : ∑ i, (N i).2.2 = 0 := le_antisymm (by rw [hd]; nlinarith)
      (Finset.sum_nonneg hd0)
    have hS1 : 1 - S = 0 := by
      rw [hsd] at hd; exact (mul_eq_zero.1 hd.symm).resolve_right hOd.ne'
    rw [hS1, zero_mul] at ha
    have hNd := (Finset.sum_eq_zero_iff_of_nonneg hd0).1 hsd
    have hNa := (Finset.sum_eq_zero_iff_of_nonneg ha0).1 ha
    have hN0 : ∀ i, N i = 0 := by
      intro i
      have hq := (hN i).2
      rw [Q_eq_norm, hNa i (Finset.mem_univ _), zero_mul, zero_sub, neg_eq_zero] at hq
      have hw : (N i).2.1 = 0 := norm_eq_zero.1 (pow_eq_zero_iff (n := 2) (by norm_num) |>.1 hq)
      exact Prod.ext (hNa i (Finset.mem_univ _)) (Prod.ext hw (hNd i (Finset.mem_univ _)))
    obtain ⟨l₁, l₂, hl₁, hl₂, b0, hb0⟩ := causal_eq_comb hOc
    refine ⟨![none, b0, none, none], ?_⟩
    rintro q ⟨μ, hμ, hq⟩
    obtain ⟨t, htdef⟩ : ∃ t, ∑ i, μ i * s i = t := ⟨_, rfl⟩
    have ht : 0 ≤ t := htdef ▸ Finset.sum_nonneg fun i _ => mul_nonneg (hμ i) (hs i)
    refine ⟨![t * l₁, t * l₂, 0, 0], ?_, ?_⟩
    · intro i; fin_cases i <;> simp [mul_nonneg ht hl₁, mul_nonneg ht hl₂]
    · rw [hq, hlift, htdef]
      simp only [hN0, smul_zero, Finset.sum_const_zero, zero_add, hb0, smul_add, smul_smul,
        Fin.sum_univ_four]
      simp

end QOU.HyperbolicVolume
