import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss
import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair

/-!
# The absolute Gauss integral of two short, almost straight curves

`NearPair.lintegral_le` integrates the pointwise bounds near a closest pair of points.
`lintegral_two_curves` applies it to two short curves that do not meet: some pair of points is
closest, and after a reversal of one curve the velocities there point to the same side.

Archimedean step: T3 lintegral_two_curves
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open MeasureTheory Set ENNReal QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking

lemma lintegral_shift_le {F : ℝ × ℝ → ℝ≥0∞} (hF : Measurable F) {S T : Set ℝ}
    (hS : S ⊆ Icc (-(1 / 2)) (1 / 2)) (hT : T ⊆ Icc (-(1 / 2)) (1 / 2)) :
    ∫⁻ τ in T, ∫⁻ σ in S, F (τ, σ - τ) ≤
      ∫⁻ r in Icc (-1 : ℝ) 1, ∫⁻ a in Icc (-1 : ℝ) 1, F (r, a) := by
  have h1 : ∀ τ ∈ Icc (-(1 / 2) : ℝ) (1 / 2), ∫⁻ σ in S, F (τ, σ - τ) ≤
      ∫⁻ a in Icc (-1 : ℝ) 1, F (τ, a) := fun τ hτ => by
    calc _ ≤ ∫⁻ σ in (fun σ => σ - τ) ⁻¹' Icc (-1 : ℝ) 1, F (τ, σ - τ) := by
          refine lintegral_mono' (Measure.restrict_mono (fun σ hσ => ?_) le_rfl) le_rfl
          have := hS hσ
          simp only [mem_preimage, mem_Icc] at this hτ ⊢
          constructor <;> linarith
      _ = _ := (measurePreserving_sub_right volume τ).setLIntegral_comp_preimage measurableSet_Icc
          (hF.comp measurable_prodMk_left)
  calc _ ≤ ∫⁻ τ in Icc (-(1 / 2) : ℝ) (1 / 2), ∫⁻ σ in S, F (τ, σ - τ) :=
        lintegral_mono' (Measure.restrict_mono hT le_rfl) le_rfl
    _ ≤ ∫⁻ τ in Icc (-(1 / 2) : ℝ) (1 / 2), ∫⁻ a in Icc (-1 : ℝ) 1, F (τ, a) :=
        setLIntegral_mono' measurableSet_Icc h1
    _ ≤ _ := lintegral_mono' (Measure.restrict_mono
        (Icc_subset_Icc (by norm_num) (by norm_num)) le_rfl) le_rfl

lemma lintegral_add_three (A : ℝ≥0∞) (S T : Set ℝ) {G₁ G₂ G₃ : ℝ × ℝ → ℝ≥0∞} (h₁ : Measurable G₁)
    (h₂ : Measurable G₂) (h₃ : Measurable G₃) :
    ∫⁻ σ in S, ∫⁻ τ in T, A * (G₁ (σ, τ) + G₂ (σ, τ) + G₃ (σ, τ)) =
      A * ((∫⁻ σ in S, ∫⁻ τ in T, G₁ (σ, τ)) + (∫⁻ σ in S, ∫⁻ τ in T, G₂ (σ, τ)) +
        ∫⁻ σ in S, ∫⁻ τ in T, G₃ (σ, τ)) := by
  have e : ∀ σ, ∫⁻ τ in T, A * (G₁ (σ, τ) + G₂ (σ, τ) + G₃ (σ, τ)) =
      A * ((∫⁻ τ in T, G₁ (σ, τ)) + (∫⁻ τ in T, G₂ (σ, τ)) + ∫⁻ τ in T, G₃ (σ, τ)) := fun σ => by
    have k1 : Measurable fun τ => G₁ (σ, τ) := h₁.comp measurable_prodMk_left
    have k2 : Measurable fun τ => G₂ (σ, τ) := h₂.comp measurable_prodMk_left
    have k3 : Measurable fun τ => G₃ (σ, τ) := h₃.comp measurable_prodMk_left
    rw [lintegral_const_mul _ ((k1.add k2).add k3), lintegral_add_right _ k3,
      lintegral_add_right _ k2]
  simp_rw [e]
  have j1 : Measurable fun σ => ∫⁻ τ in T, G₁ (σ, τ) := h₁.lintegral_prod_right'
  have j2 : Measurable fun σ => ∫⁻ τ in T, G₂ (σ, τ) := h₂.lintegral_prod_right'
  have j3 : Measurable fun σ => ∫⁻ τ in T, G₃ (σ, τ) := h₃.lintegral_prod_right'
  rw [lintegral_const_mul _ ((j1.add j2).add j3), lintegral_add_right _ j3,
    lintegral_add_right _ j2]

/-- The absolute Gauss integral of two curves near a closest pair of points. -/
theorem NearPair.exists_lintegral_le {c K : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (S T : Set ℝ) (u u' u'' v v' v'' : ℝ → E3),
      NearPair c K (shortTime c K) S T u u' u'' v v' v'' →
        ∫⁻ σ in S, ∫⁻ τ in T, ‖gauss (u σ) (v τ) (u' σ) (v' τ)‖ₑ ≤ C := by
  obtain ⟨C, hC, h⟩ := lintegral_major_le (2 * K) 1
  set A : ℝ := 3 * (384 * K ^ 5) * (10 * slope c K) ^ 3 with hA
  have m1 := slope_spec hc hc1 hK
  have hA0 : 0 ≤ A := by have := m1.1; positivity
  refine ⟨ENNReal.ofReal A * (C + C + C), by finiteness, fun S T u u' u'' v v' v'' hn => ?_⟩
  have hδ : shortTime c K ≤ 1 / 2 := m1.2.2.2.2.1.trans (by norm_num)
  have hS : S ⊆ Icc (-(1 / 2)) (1 / 2) := fun s hs => abs_le.1 ((hn.smallS s hs).trans hδ)
  have hT : T ⊆ Icc (-(1 / 2)) (1 / 2) := fun s hs => abs_le.1 ((hn.smallT s hs).trans hδ)
  have hSm : MeasurableSet S := hn.convS.ordConnected.measurableSet
  have hTm : MeasurableSet T := hn.convT.ordConnected.measurableSet
  set d := ‖u 0 - v 0‖
  set κ := ‖u' 0 - v' 0‖ with hκ
  have hκ0 : 0 ≤ κ := norm_nonneg _
  have hκK : κ ≤ 2 * K := by
    refine (norm_sub_le _ _).trans ?_
    linarith [hn.bu 0 hn.zeroS, hn.bv 0 hn.zeroT]
  let F : ℝ → ℝ × ℝ → ℝ≥0∞ := fun κ p => ENNReal.ofReal (major d κ p.1 p.2)
  have hF : ∀ κ, Measurable (F κ) := fun κ => (measurable_major d κ).ennreal_ofReal
  have pt : ∀ σ ∈ S, ∀ τ ∈ T, ‖gauss (u σ) (v τ) (u' σ) (v' τ)‖ₑ ≤
      ENNReal.ofReal A * (F κ (τ, σ - τ) + F κ (σ, τ - σ) + F 1 (σ, τ)) := fun σ hσ τ hτ => by
    rw [← ofReal_norm_eq_enorm, Real.norm_eq_abs]
    rcases le_total (σ * τ) 0 with h0 | h0
    · refine (ENNReal.ofReal_le_ofReal (hn.gauss_other hc hc1 hK hσ hτ h0)).trans ?_
      rw [ENNReal.ofReal_mul hA0]; gcongr; exact le_add_self
    by_cases h1 : τ ^ 2 ≤ σ * τ
    · refine (ENNReal.ofReal_le_ofReal (hn.gauss_same hc hc1 hK hσ hτ h1)).trans ?_
      rw [ENNReal.ofReal_mul hA0]; gcongr; rw [add_assoc]; exact le_self_add
    · have h2 : σ ^ 2 ≤ τ * σ := by
        by_contra h3
        rw [not_le] at h1 h3
        nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 h3), mul_nonneg h0 (sq_nonneg (σ - τ))]
      have h3 := hn.swap.gauss_same hc hc1 hK hτ hσ h2
      rw [gauss_symm, norm_sub_rev (v 0), norm_sub_rev (v' 0)] at h3
      refine (ENNReal.ofReal_le_ofReal h3).trans ?_
      rw [ENNReal.ofReal_mul hA0]; gcongr
      exact le_add_self.trans le_self_add
  have hd : 0 < d := hn.pos
  have n1 : Measurable fun p : ℝ × ℝ => F κ (p.2, p.1 - p.2) := (hF κ).comp (by fun_prop)
  have n2 : Measurable fun p : ℝ × ℝ => F κ (p.1, p.2 - p.1) := (hF κ).comp (by fun_prop)
  have i1 : ∫⁻ σ in S, ∫⁻ τ in T, F κ (τ, σ - τ) ≤ C := by
    rw [lintegral_lintegral_swap (f := fun σ τ => F κ (τ, σ - τ)) n1.aemeasurable]
    exact (lintegral_shift_le (hF κ) hS hT).trans (h d κ hd hκ0 hκK)
  have i2 : ∫⁻ σ in S, ∫⁻ τ in T, F κ (σ, τ - σ) ≤ C :=
    (lintegral_shift_le (hF κ) hT hS).trans (h d κ hd hκ0 hκK)
  have i3 : ∫⁻ σ in S, ∫⁻ τ in T, F 1 (σ, τ) ≤ C := by
    refine le_trans ?_ (h d 1 hd zero_le_one (by linarith))
    have hI : Icc (-(1 / 2) : ℝ) (1 / 2) ⊆ Icc (-1) 1 :=
      Icc_subset_Icc (by norm_num) (by norm_num)
    exact lintegral_mono' (Measure.restrict_mono (hS.trans hI) le_rfl) fun σ =>
      lintegral_mono' (Measure.restrict_mono (hT.trans hI) le_rfl) le_rfl
  calc _ ≤ ∫⁻ σ in S, ∫⁻ τ in T, ENNReal.ofReal A *
        (F κ (τ, σ - τ) + F κ (σ, τ - σ) + F 1 (σ, τ)) :=
        setLIntegral_mono' hSm fun σ hσ => setLIntegral_mono' hTm fun τ hτ => pt σ hσ τ hτ
    _ = _ := lintegral_add_three (ENNReal.ofReal A) S T n1 n2 (hF 1)
    _ ≤ _ := by gcongr

/-- A curve of class `C²` on `[0, L]`, with bounds. -/
structure Tame (K L : ℝ) (u u' u'' : ℝ → E3) : Prop where
  du : ∀ s ∈ Icc 0 L, HasDerivWithinAt u (u' s) (Icc 0 L) s
  du' : ∀ s ∈ Icc 0 L, HasDerivWithinAt u' (u'' s) (Icc 0 L) s
  bu : ∀ s ∈ Icc 0 L, ‖u' s‖ ≤ K
  bu' : ∀ s ∈ Icc 0 L, ‖u'' s‖ ≤ K

/-- What is used of the scalar products along two geodesics. -/
def Compar (c K d : ℝ) (p q : E3) : Prop := ∃ Q : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ, Q p q = Q q p ∧
  (∀ x, c * ‖x‖ ^ 2 ≤ Q x x) ∧ (∀ x, Q x x ≤ K * ‖x‖ ^ 2) ∧ c ≤ Q p p ∧ c ≤ Q q q ∧
    |Q p p - Q q q| ≤ K * d

lemma Compar.straight {c K d : ℝ} {p q : E3} (h : Compar c K d p q) :
    ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ ∃ Q : E3 →ₗ[ℝ] E3 →ₗ[ℝ] ℝ, Straight Q c K d p (ε • q) := by
  obtain ⟨Q, h1, h2, h3, h4, h5, h6⟩ := h
  rcases le_total 0 (Q p q) with h0 | h0
  · exact ⟨1, Or.inl rfl, Q, by rw [one_smul]; exact ⟨h1, h2, h3, h4, h5, h6, h0⟩⟩
  · refine ⟨-1, Or.inr rfl, Q, ?_⟩
    rw [neg_one_smul]
    exact ⟨by simp [h1], h2, h3, h4, by simpa using h5, by simpa using h6, by simpa using h0⟩

lemma measurePreserving_line {ε : ℝ} (hε : ε = 1 ∨ ε = -1) (t : ℝ) :
    MeasurePreserving (fun r : ℝ => t + ε * r) volume volume := by
  rcases hε with rfl | rfl
  · simpa using measurePreserving_add_left volume t
  · have := (measurePreserving_add_left volume t).comp
      (Measure.measurePreserving_neg (volume : Measure ℝ))
    simpa [Function.comp_def] using this

/-- The change of the starting time, perhaps with a reversal, in a double integral. -/
lemma lintegral_line {ε : ℝ} (hε : ε = 1 ∨ ε = -1) (t : ℝ) (s : Set ℝ) (f : ℝ → ℝ≥0∞) :
    ∫⁻ r in (fun r => t + ε * r) ⁻¹' s, f (t + ε * r) = ∫⁻ r in s, f r := by
  refine (measurePreserving_line hε t).setLIntegral_comp_preimage_emb
    (Continuous.measurableEmbedding (by fun_prop) fun x y h => ?_) f s
  rcases hε with rfl | rfl <;> simpa using h

/-- A curve run through from another starting time, perhaps backwards. -/
lemma Tame.shift {K L : ℝ} {u u' u'' : ℝ → E3} (h : Tame K L u u' u'') {ε : ℝ}
    (hε : ε = 1 ∨ ε = -1) (t : ℝ) (r : ℝ) (hr : r ∈ (fun r => t + ε * r) ⁻¹' Icc 0 L) :
    HasDerivWithinAt (fun r => u (t + ε * r)) (ε • u' (t + ε * r))
        ((fun r => t + ε * r) ⁻¹' Icc 0 L) r ∧
      HasDerivWithinAt (fun r => ε • u' (t + ε * r)) (u'' (t + ε * r))
        ((fun r => t + ε * r) ⁻¹' Icc 0 L) r := by
  have h1 : HasDerivWithinAt (fun r => t + ε * r) ε ((fun r => t + ε * r) ⁻¹' Icc 0 L) r := by
    simpa using (((hasDerivAt_id r).const_mul ε).const_add t).hasDerivWithinAt
  have hεε : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  refine ⟨(h.du _ hr).scomp r h1 fun x hx => hx, ?_⟩
  have h2 := ((h.du' _ hr).scomp r h1 fun x hx => hx).const_smul ε
  rwa [smul_smul, hεε, one_smul] at h2

/-- **The absolute Gauss integral of two short curves that do not meet is bounded.** -/
theorem lintegral_two_curves {c K : ℝ} (hc : 0 < c) (hc1 : c ≤ 1) (hK : 1 ≤ K) :
    ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ (L₁ L₂ : ℝ) (u u' u'' v v' v'' : ℝ → E3), 0 ≤ L₁ → 0 ≤ L₂ →
      L₁ ≤ shortTime c K → L₂ ≤ shortTime c K → Tame K L₁ u u' u'' → Tame K L₂ v v' v'' →
      (∀ s ∈ Icc 0 L₁, ∀ t ∈ Icc 0 L₂, u s ≠ v t ∧ Compar c K ‖u s - v t‖ (u' s) (v' t) ∧
        ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
          ‖u'' s - v'' t‖ ≤ K * (‖u s - v t‖ + ‖u' s - ε • v' t‖)) →
      ∫⁻ s in Icc 0 L₁, ∫⁻ t in Icc 0 L₂, ‖gauss (u s) (v t) (u' s) (v' t)‖ₑ ≤ C := by
  obtain ⟨C, hC, h⟩ := NearPair.exists_lintegral_le hc hc1 hK
  refine ⟨C, hC, fun L₁ L₂ u u' u'' v v' v'' h0 h0' hL hL' hu hv huv => ?_⟩
  have cu : ContinuousOn u (Icc 0 L₁) := fun s hs => (hu.du s hs).continuousWithinAt
  have cv : ContinuousOn v (Icc 0 L₂) := fun s hs => (hv.du s hs).continuousWithinAt
  obtain ⟨⟨s₀, t₀⟩, ⟨hs₀, ht₀⟩, hmin⟩ := (isCompact_Icc.prod isCompact_Icc).exists_isMinOn
    ((nonempty_Icc.2 h0).prod (nonempty_Icc.2 h0'))
    (f := fun p : ℝ × ℝ => ‖u p.1 - v p.2‖)
    ((cu.comp continuousOn_fst fun p hp => hp.1).sub
      (cv.comp continuousOn_snd fun p hp => hp.2)).norm
  obtain ⟨n1, n2, n3⟩ := huv s₀ hs₀ t₀ ht₀
  obtain ⟨ε, hε, Q, hQ⟩ := n2.straight
  have hεn : ∀ x : E3, ‖ε • x‖ = ‖x‖ := fun x => by rcases hε with rfl | rfl <;> simp
  have hεa : ∀ x : ℝ, |ε * x| = |x| := fun x => by rcases hε with rfl | rfl <;> simp
  have hεε : ε * ε = 1 := by rcases hε with rfl | rfl <;> norm_num
  let S : Set ℝ := (fun r => s₀ + 1 * r) ⁻¹' Icc 0 L₁
  let T : Set ℝ := (fun r => t₀ + ε * r) ⁻¹' Icc 0 L₂
  have conv : ∀ (t e L : ℝ), Convex ℝ ((fun r => t + e * r) ⁻¹' Icc 0 L) := fun t e L => by
    intro x hx y hy a b ha hb hab
    have : t + e * (a • x + b • y) = a • (t + e * x) + b • (t + e * y) := by
      simp only [smul_eq_mul]; linear_combination (-t) * hab
    simp only [mem_preimage]; rw [this]
    exact convex_Icc 0 L hx hy ha hb hab
  have key : NearPair c K (shortTime c K) S T (fun r => u (s₀ + 1 * r))
      (fun r => (1 : ℝ) • u' (s₀ + 1 * r)) (fun r => u'' (s₀ + 1 * r)) (fun r => v (t₀ + ε * r))
      (fun r => ε • v' (t₀ + ε * r)) (fun r => v'' (t₀ + ε * r)) := by
    refine
      { convS := conv _ _ _
        convT := conv _ _ _
        zeroS := by simpa [S] using hs₀
        zeroT := by simpa [T] using ht₀
        smallS := fun s hs => ?_
        smallT := fun t ht => ?_
        du := fun s hs => (hu.shift (Or.inl rfl) s₀ s hs).1
        dv := fun t ht => (hv.shift hε t₀ t ht).1
        du' := fun s hs => (hu.shift (Or.inl rfl) s₀ s hs).2
        dv' := fun t ht => (hv.shift hε t₀ t ht).2
        bu := fun s hs => by rw [one_smul]; exact hu.bu _ hs
        bv := fun t ht => by rw [hεn]; exact hv.bu _ ht
        bu' := fun s hs => hu.bu' _ hs
        bv' := fun t ht => hv.bu' _ ht
        second := fun r hr hr' => by
          rw [one_smul]; exact (huv _ hr _ hr').2.2 ε hε
        pos := by simpa [sub_eq_zero] using n1
        closest := fun s hs t ht => by
          simpa using hmin (show (s₀ + 1 * s, t₀ + ε * t) ∈ Icc 0 L₁ ×ˢ Icc 0 L₂ from ⟨hs, ht⟩)
        straight := ⟨Q, by simpa using hQ⟩ }
    · have h1 : s₀ + 1 * s ∈ Icc 0 L₁ := hs
      rw [abs_le]; constructor <;> linarith [h1.1, h1.2, hs₀.1, hs₀.2]
    · have h1 : t₀ + ε * t ∈ Icc 0 L₂ := ht
      rw [← hεa, abs_le]; constructor <;> linarith [h1.1, h1.2, ht₀.1, ht₀.2]
  refine le_trans (le_of_eq ?_) (h _ _ _ _ _ _ _ _ key)
  rw [← lintegral_line (Or.inl rfl) s₀ (Icc 0 L₁)]
  refine lintegral_congr fun s => ?_
  rw [← lintegral_line hε t₀ (Icc 0 L₂)]
  refine lintegral_congr fun t => ?_
  rw [one_smul, gauss_smul_right, enorm_mul]
  rcases hε with rfl | rfl <;> simp

end MathlibExt.KhesinClosed
