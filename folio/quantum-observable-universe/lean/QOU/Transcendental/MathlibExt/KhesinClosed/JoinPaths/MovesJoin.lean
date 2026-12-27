import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.SpeedJoin

/-!
# Paths that move every small set into one place: `Moves.join`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 Moves.join
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
variable [MeasurableSpace M] [BorelSpace M] {ν : Measure M}

/-- **Joining.** -/
theorem Moves.join {V V₂ W : Set M} {τ ρ : ℝ → M → M} (hV₂ : IsOpen V₂) (h1 : Moves I ν V V₂ τ)
    (h2 : Moves I ν V₂ W ρ) : Moves I ν V W (joinPath τ ρ) where
  zero := fun x hx => by
    rw [joinPath_left _ _ (by norm_num), mul_zero, h1.zero x hx]
  mem := fun x hx => by
    rw [joinPath_right (by norm_num) (h2.zero _ (h1.mem x hx))]
    norm_num
    exact h2.mem _ (h1.mem x hx)
  path := fun x hx => piecewiseC1_join (h1.path x hx) (h2.path _ (h1.mem x hx))
    (h2.zero _ (h1.mem x hx))
  cont := by
    have c1 : ContinuousOn (fun p : ℝ × M => joinPath τ ρ p.1 p.2) (Icc 0 (1 / 2) ×ˢ V) := by
      have : ContinuousOn (fun p : ℝ × M => τ (2 * p.1) p.2) (Icc 0 (1 / 2) ×ˢ V) :=
        h1.cont.comp (f := fun p : ℝ × M => (2 * p.1, p.2)) (by fun_prop) fun p hp =>
          ⟨⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩, hp.2⟩
      exact this.congr fun p hp => joinPath_left _ _ hp.1.2 _
    have c2 : ContinuousOn (fun p : ℝ × M => joinPath τ ρ p.1 p.2) (Icc (1 / 2) 1 ×ˢ V) := by
      have c3 : ContinuousOn (fun p : ℝ × M => τ 1 p.2) (Icc (1 / 2) 1 ×ˢ V) :=
        h1.cont.comp (f := fun p : ℝ × M => (1, p.2)) (by fun_prop) fun p hp =>
          ⟨⟨zero_le_one, le_rfl⟩, hp.2⟩
      have : ContinuousOn (fun p : ℝ × M => ρ (2 * p.1 - 1) (τ 1 p.2)) (Icc (1 / 2) 1 ×ˢ V) :=
        h2.cont.comp (f := fun p : ℝ × M => (2 * p.1 - 1, τ 1 p.2))
          (ContinuousOn.prodMk (by fun_prop) c3) fun p hp =>
          ⟨⟨by linarith [hp.1.1], by linarith [hp.1.2]⟩, h1.mem _ hp.2⟩
      exact this.congr fun p hp => joinPath_right hp.1.1 (h2.zero _ (h1.mem _ hp.2))
    intro p hp
    have hU : Icc (0 : ℝ) 1 ×ˢ V = Icc 0 (1 / 2) ×ˢ V ∪ Icc (1 / 2) 1 ×ˢ V := by
      rw [← union_prod, Icc_union_Icc_eq_Icc (by norm_num) (by norm_num)]
    have hout : ∀ (A : Set ℝ), IsClosed A → p.1 ∉ A → ContinuousWithinAt
        (fun p : ℝ × M => joinPath τ ρ p.1 p.2) (A ×ˢ V) p := fun A hA hpA => by
      refine continuousWithinAt_of_notMem_closure fun h => hpA ?_
      have := closure_mono (prod_mono_right (subset_univ V)) h
      rw [closure_prod_eq, hA.closure_eq] at this
      exact this.1
    rw [hU]
    refine ContinuousWithinAt.union ?_ ?_
    · by_cases h : p.1 ∈ Icc (0 : ℝ) (1 / 2)
      · exact c1 p ⟨h, hp.2⟩
      · exact hout _ isClosed_Icc h
    · by_cases h : p.1 ∈ Icc (1 / 2 : ℝ) 1
      · exact c2 p ⟨h, hp.2⟩
      · exact hout _ isClosed_Icc h
  spread := by
    obtain ⟨C, hC, h3⟩ := h1.spread
    obtain ⟨D, hD, h4⟩ := h2.spread
    refine ⟨C + C * D, ENNReal.add_ne_top.2 ⟨hC, ENNReal.mul_ne_top hC hD⟩, fun s hs A hA => ?_⟩
    rcases le_total s (1 / 2) with h | h
    · have e : V ∩ joinPath τ ρ s ⁻¹' A = V ∩ τ (2 * s) ⁻¹' A := by
        ext x
        simp only [mem_inter_iff, mem_preimage, joinPath_left _ _ h]
      rw [e]
      exact (h3 _ ⟨by linarith [hs.1], by linarith⟩ A hA).trans
        (mul_le_mul_right' le_self_add _)
    · have hs' : 2 * s - 1 ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith [hs.2]⟩
      have hm : MeasurableSet (V₂ ∩ ρ (2 * s - 1) ⁻¹' A) := by
        have c3 : ContinuousOn (ρ (2 * s - 1)) V₂ :=
          h2.cont.comp (f := fun x : M => (2 * s - 1, x)) (by fun_prop) fun x hx => ⟨hs', hx⟩
        have h5 : Measurable (V₂.restrict (ρ (2 * s - 1))) := c3.restrict.measurable
        have h6 := (MeasurableEmbedding.subtype_coe hV₂.measurableSet).measurableSet_image.2 (h5 hA)
        convert h6 using 1
        ext u
        simp only [mem_inter_iff, mem_preimage, mem_image, Subtype.exists, restrict_apply]
        constructor
        · rintro ⟨a, b⟩; exact ⟨u, a, b, rfl⟩
        · rintro ⟨w, a, b, rfl⟩; exact ⟨a, b⟩
      have e : V ∩ joinPath τ ρ s ⁻¹' A ⊆ V ∩ τ 1 ⁻¹' (V₂ ∩ ρ (2 * s - 1) ⁻¹' A) := by
        rintro x ⟨hx, hxA⟩
        refine ⟨hx, h1.mem x hx, ?_⟩
        rwa [mem_preimage, joinPath_right h (h2.zero _ (h1.mem x hx))] at hxA
      calc ν (V ∩ joinPath τ ρ s ⁻¹' A) ≤ ν (V ∩ τ 1 ⁻¹' (V₂ ∩ ρ (2 * s - 1) ⁻¹' A)) :=
            measure_mono e
        _ ≤ C * ν (V₂ ∩ ρ (2 * s - 1) ⁻¹' A) := h3 1 ⟨zero_le_one, le_rfl⟩ _ hm
        _ ≤ C * (D * ν A) := mul_le_mul_left' (h4 _ hs' A hA) C
        _ = C * D * ν A := (mul_assoc _ _ _).symm
        _ ≤ _ := mul_le_mul_right' le_add_self _
  misses := fun b L hb => by
    have n1 := h1.misses b L hb
    have n2 := h2.misses b L hb
    obtain ⟨C, hC, h3⟩ := h1.spread
    set N := {x ∈ V₂ | ∃ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc 0 L, ρ s x = b t}
    have n3 : ν (V ∩ τ 1 ⁻¹' toMeasurable ν N) = 0 := by
      refine le_antisymm ((h3 1 ⟨zero_le_one, le_rfl⟩ _ (measurableSet_toMeasurable ν N)).trans ?_)
        (zero_le _)
      rw [measure_toMeasurable, n2, mul_zero]
    refine measure_mono_null ?_ (measure_union_null n1 n3)
    rintro x ⟨hx, s, hs, t, ht, e⟩
    rcases le_total s (1 / 2) with h | h
    · rw [joinPath_left _ _ h] at e
      exact Or.inl ⟨hx, 2 * s, ⟨by linarith [hs.1], by linarith⟩, t, ht, e⟩
    · rw [joinPath_right h (h2.zero _ (h1.mem x hx))] at e
      exact Or.inr ⟨hx, subset_toMeasurable ν N ⟨h1.mem x hx, 2 * s - 1,
        ⟨by linarith, by linarith [hs.2]⟩, t, ht, e⟩⟩
  speed := fun ℓ hG => by
    obtain ⟨C, hC, h3⟩ := h1.speed ℓ hG
    obtain ⟨D, hD, h4⟩ := h2.speed ℓ hG
    exact ⟨2 * (C + D), by positivity, fun x hx => speed_join hG hC hD (h2.zero _ (h1.mem x hx))
      (h1.path x hx) (h2.path _ (h1.mem x hx)) (h3 x hx) (h4 _ (h1.mem x hx))⟩

end

end MathlibExt.KhesinClosed
