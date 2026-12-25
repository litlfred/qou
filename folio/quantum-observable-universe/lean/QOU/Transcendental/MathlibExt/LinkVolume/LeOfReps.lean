import QOU.Transcendental.MathlibExt.LinkVolume

/-!
# An upper bound for the simplicial volume from almost optimal representatives

Archimedean step: T3 mul_linkVol_le

Smearing gives, for each `V₀ < V`, a representative `c` of the volume class with `V₀ ‖c‖ ≤ A`. Then
`V · linkVol ≤ A`.
-/

set_option autoImplicit false

namespace MathlibExt.LinkVolume

open MathlibExt.LinkVolumeClass MathlibExt.BraidBlocks
open GromovNorm (l1 l1_nonneg)

/-- **Upper bound.** If for each `V₀` with `0 ≤ V₀ < V` the volume class has a representative `c` with
`V₀ ‖c‖ ≤ A`, then `V · linkVol B ≤ A`. -/
theorem mul_linkVol_le (B : Block) {V A : ℝ} (hV : 0 < V)
    (h : ∀ V₀, 0 ≤ V₀ → V₀ < V → ∃ c : OrbitChains.C ℝ (mer B.N B.w).Pts 4,
      IsRep B.N B.w c ∧ V₀ * l1 c ≤ A) : V * linkVol B ≤ A := by
  have hb : BddBelow (Set.range
      fun c : {c : OrbitChains.C ℝ (mer B.N B.w).Pts 4 // IsRep B.N B.w c} => l1 c.1) :=
    ⟨0, by rintro _ ⟨c, rfl⟩; exact l1_nonneg _⟩
  have h1 : ∀ V₀, 0 ≤ V₀ → V₀ < V → V₀ * linkVol B ≤ A := fun V₀ h0 hV₀ => by
    obtain ⟨c, hc, hl⟩ := h V₀ h0 hV₀
    exact (mul_le_mul_of_nonneg_left (ciInf_le hb ⟨c, hc⟩) h0).trans hl
  have hnn : 0 ≤ linkVol B := Real.iInf_nonneg fun c => l1_nonneg _
  by_contra hlt
  rw [not_le] at hlt
  have hL : 0 < linkVol B := by
    rcases hnn.lt_or_eq with h | h
    · exact h
    · have := h1 0 le_rfl hV
      rw [← h] at hlt this
      simp only [mul_zero] at hlt this
      exact absurd hlt (not_lt.2 this)
  have hA : 0 ≤ A := by simpa using h1 0 le_rfl hV
  have h2 : A / linkVol B < V := (div_lt_iff₀ hL).2 hlt
  have h3 := h1 ((A / linkVol B + V) / 2) (by positivity) (by linarith)
  have h4 : A < (A / linkVol B + V) / 2 * linkVol B := by
    rw [← div_lt_iff₀ hL]; linarith
  exact absurd h3 (not_le.2 h4)

end MathlibExt.LinkVolume
