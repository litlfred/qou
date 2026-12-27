import QOU.Transcendental.MathlibExt.KhesinClosed.TwoCurves.TameShift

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
