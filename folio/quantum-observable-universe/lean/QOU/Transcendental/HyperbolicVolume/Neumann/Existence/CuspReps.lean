import QOU.BraidsAndKnots.NeumannFrames.FrameFieldTranslate
import QOU.Transcendental.HyperbolicVolume.Neumann.Existence.CuspLevel
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SmulUpper

/-!
# Representatives of the cusps with disjoint horoballs

The overview is in `QOU.Transcendental.HyperbolicVolume.Neumann.Existence`.

Archimedean step: T3 exists_cusp_reps
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume
open QOU.Core.SlTwoEntries QOU.HyperbolicVolume

attribute [local instance] mobiusAction

/-- **Representatives of the cusps.** For a group that acts freely with finite covolume there are finitely many `g` with parabolic elements at
`g ∞` and levels `T g`, such that the translates of the horoballs `g {t > T g}` are disjoint for different `g`, and such that the translates of
the smaller horoballs `g {t > 2 T g}` and of a compact set cover the space. -/
theorem exists_cusp_reps {Γ : Subgroup SL2C} [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume)
    (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) :
    ∃ (K : Set (Fin 3 → ℝ)) (C : Finset SL2C) (T : SL2C → ℝ), IsCompact K ∧ K ⊆ upperHalfSpace ∧ (∀ g ∈ C, 0 < T g) ∧
      (∀ g ∈ C, ∃ b : ℂ, b ≠ 0 ∧ ‖b‖ ≤ T g ∧ g * transl b * g⁻¹ ∈ Γ) ∧
      (∀ g ∈ C, ∀ g' ∈ C, ∀ γ ∈ Γ, ∀ p ∈ upperHalfSpace, ∀ p' ∈ upperHalfSpace, T g < p 2 → T g' < p' 2 → γ • g • p = g' • p' → g = g') ∧
      ∀ p ∈ upperHalfSpace, (∃ γ : Γ, γ • p ∈ K) ∨ ∃ g ∈ C, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, 2 * T g < q 2 ∧ γ • p = g • q := by
  haveI : DecidableEq SL2C := fun a b => decidable_of_iff (∀ i j, a i j = b i j) ⟨sl_ext, fun e _ _ => by rw [e]⟩
  have hex : ∀ g : SL2C, ∃ b : ℂ, b ≠ 0 ∧ ((∃ b' : ℂ, b' ≠ 0 ∧ g * transl b' * g⁻¹ ∈ Γ) → g * transl b * g⁻¹ ∈ Γ) := fun g => by
    by_cases hc : ∃ b' : ℂ, b' ≠ 0 ∧ g * transl b' * g⁻¹ ∈ Γ
    · obtain ⟨b, h1, h2⟩ := hc
      exact ⟨b, h1, fun _ => h2⟩
    · exact ⟨1, one_ne_zero, fun h => (hc h).elim⟩
  choose b hb0 hb using hex
  let T : SL2C → ℝ := fun g => ‖b g‖
  have hT : ∀ g, 0 < T g := fun g => norm_pos_iff.2 (hb0 g)
  obtain ⟨K, hK, hKU, C₀, hC₀, hC1, hcov⟩ := exists_compact_cusps h hvol hfree fun g => 2 * T g
  let Cov : Finset SL2C → Prop := fun C => ∀ p ∈ upperHalfSpace, (∃ γ : Γ, γ • p ∈ K) ∨
    ∃ g ∈ C, ∃ γ ∈ Γ, ∃ q ∈ upperHalfSpace, 2 * T g < q 2 ∧ γ • p = g • q
  obtain ⟨C, ⟨hCs, hCc⟩, hmin⟩ := (wellFounded_lt (α := Finset SL2C)).has_min {C | (∀ g ∈ C, g ∈ C₀) ∧ Cov C}
    ⟨hC₀.toFinset, fun g hg => hC₀.mem_toFinset.1 hg, fun p hp => (hcov p hp).imp_right fun ⟨g, hg, γ, x, y, t, ht, htT, e⟩ =>
      ⟨g, hC₀.mem_toFinset.2 hg, γ, γ.2, ![x, y, t], ht, htT, e⟩⟩
  have hpar : ∀ g ∈ C, g * transl (b g) * g⁻¹ ∈ Γ := fun g hg => hb g <| by
    obtain ⟨b', h1, γ, hγ, e⟩ := hC1 g (hCs g hg)
    exact ⟨b', h1, by rw [e] at hγ; exact hγ⟩
  have key : ∀ g ∈ C, ∀ g' ∈ C, ∀ γ ∈ Γ, (g'⁻¹ * γ * g) 1 0 = 0 → T g' ≤ Complex.normSq ((g'⁻¹ * γ * g) 0 0) * T g → g = g' :=
    fun g hg g' hg' γ hγ h10 hle => by
      by_contra hne
      refine hmin (C.erase g) ⟨fun k hk => hCs k (Finset.mem_of_mem_erase hk), fun p hp => ?_⟩ (Finset.erase_ssubset hg)
      rcases hCc p hp with h1 | ⟨k, hk, γ₁, hγ₁, q, hq, hqT, e⟩
      · exact Or.inl h1
      by_cases hkg : k = g
      · subst hkg
        refine Or.inr ⟨g', Finset.mem_erase.2 ⟨fun e => hne e.symm, hg'⟩, γ * γ₁, mul_mem hγ hγ₁, (g'⁻¹ * γ * k) • q, smul_mem_upper.2 hq, ?_, ?_⟩
        · rw [(smul_of_upper h10 hq).2]
          have h00 : 0 ≤ Complex.normSq ((g'⁻¹ * γ * k) 0 0) := Complex.normSq_nonneg _
          have h01 : Complex.normSq ((g'⁻¹ * γ * k) 0 0) ≠ 0 := fun e0 => by
            rw [e0, zero_mul] at hle; exact (hT g').not_ge hle
          nlinarith [mul_lt_mul_of_pos_left hqT (lt_of_le_of_ne h00 h01.symm)]
        · rw [mul_smul, e, ← mul_smul, ← mul_smul]; congr 1; group
      · exact Or.inr ⟨k, Finset.mem_erase.2 ⟨hkg, hk⟩, γ₁, hγ₁, q, hq, hqT, e⟩
  refine ⟨K, C, T, hK, hKU, fun g _ => hT g, fun g hg => ⟨b g, hb0 g, le_rfl, hpar g hg⟩, fun g hg g' hg' γ hγ p hp p' hp' h1 h2 e => ?_, hCc⟩
  have h10 := upper_of_level h hfree (hb0 g) (hb0 g') (hpar g hg) (hpar g' hg') hγ hp hp' h1 h2 e
  rcases le_total (T g') (Complex.normSq ((g'⁻¹ * γ * g) 0 0) * T g) with hle | hle
  · exact key g hg g' hg' γ hγ h10 hle
  · refine (key g' hg' g hg γ⁻¹ (inv_mem hγ) ?_ ?_).symm
    all_goals
      rw [show g⁻¹ * γ⁻¹ * g' = (g'⁻¹ * γ * g)⁻¹ by group]
      obtain ⟨i0, i1, i2, i3⟩ := inv_entries (g'⁻¹ * γ * g)
    · rw [i2, h10, neg_zero]
    · rw [i0]
      have hd := sl_det (g'⁻¹ * γ * g)
      rw [h10, mul_zero, sub_zero] at hd
      have hd' := congrArg Complex.normSq hd
      rw [Complex.normSq_mul, map_one] at hd'
      have := mul_le_mul_of_nonneg_left hle (Complex.normSq_nonneg ((g'⁻¹ * γ * g) 1 1))
      calc T g = Complex.normSq ((g'⁻¹ * γ * g) 0 0) * Complex.normSq ((g'⁻¹ * γ * g) 1 1) * T g := by rw [hd', one_mul]
        _ = Complex.normSq ((g'⁻¹ * γ * g) 1 1) * (Complex.normSq ((g'⁻¹ * γ * g) 0 0) * T g) := by ring
        _ ≤ _ := this

end QOU.HyperbolicVolume.Neumann
