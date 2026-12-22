import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1DerivedKashaev.VdvWhiteheadLinkJonesContinuousAtKashaev
import BraidKnotOctonion.WhiteheadLemma1Derived
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.VdvWhiteheadLinkJonesAtKashaevPoint

/-!
# `WhiteheadLemma1DerivedKashaev`, step 3 of 3: `whiteheadTraceSide_tendsto_kashaev`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1DerivedKashaev` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 whiteheadTraceSide_tendsto_kashaev
-/


namespace QOU.Knot.FigureEightVolume

open QOU.Mass.QuantumSl2.Alg


/-- **The Kashaev-point value is the limit of the quantum trace.** For any square root `σ₀`
of `e^{πi/N}` (`N = m + 1`), the normalised quantum trace `(−1)^{N−1}[N]⁻¹ tr(Δ(K)·B·φX)` on
`V_N ⊗ V_N` tends to `whiteheadLinkKashaev N` as `σ → σ₀`, `σ ≠ σ₀`. -/
theorem whiteheadTraceSide_tendsto_kashaev (m : ℕ) {σ₀ : ℂ}
    (hσ₀ : σ₀ ^ 2 = Complex.exp (((Real.pi / ((m + 1 : ℕ) : ℝ) : ℝ) : ℂ) * Complex.I)) :
    Filter.Tendsto (whiteheadTraceSide m) (nhdsWithin σ₀ {σ₀}ᶜ)
      (nhds (whiteheadLinkKashaev (m + 1))) := by
  have hc : ContinuousAt (fun σ : ℂ => vdvWhiteheadLinkJones (σ ^ 2) (m + 1)) σ₀ := by
    have h := vdvWhiteheadLinkJones_continuousAt_kashaev (m + 1)
    rw [← hσ₀] at h
    exact h.comp (f := fun σ : ℂ => σ ^ 2) (continuous_pow 2).continuousAt
  have hval : vdvWhiteheadLinkJones (σ₀ ^ 2) (m + 1) = whiteheadLinkKashaev (m + 1) := by
    rw [hσ₀]; exact vdvWhiteheadLinkJones_at_kashaev_point (by omega)
  have hlim := hc.tendsto.mono_left (nhdsWithin_le_nhds (s := {σ₀}ᶜ))
  rw [hval] at hlim
  refine hlim.congr' ?_
  have hall : ∀ᶠ σ in nhdsWithin σ₀ {σ₀}ᶜ, ∀ i ∈ Finset.range (2 * m + 2), σ ^ (4 * (i + 1)) ≠ 1 :=
    (Filter.eventually_all_finset _).mpr fun i _ => eventually_pow_ne_one σ₀ (by omega)
  have hne : ∀ᶠ σ in nhdsWithin σ₀ {σ₀}ᶜ, σ ≠ 0 := by
    have : σ₀ ^ 2 ≠ 0 := by rw [hσ₀]; exact Complex.exp_ne_zero _
    exact nhdsWithin_le_nhds (isOpen_ne.mem_nhds (by rintro rfl; simp at this))
  filter_upwards [hall, hne] with σ hall hσ
  have hq : σ ^ 2 ≠ 0 := pow_ne_zero 2 hσ
  have hpow : ∀ i, 0 < i → i ≤ 2 * m + 1 → (σ ^ 2) ^ (2 * i) ≠ 1 := by
    intro i h0 hi
    have := hall (i - 1) (Finset.mem_range.mpr (by omega))
    rwa [← pow_mul, show 2 * (2 * i) = 4 * (i - 1 + 1) by omega]
  have h1 : (σ ^ 2) ^ 2 ≠ 1 := by simpa using hpow 1 (by omega) (by omega)
  have hint : ∀ i, 0 < i → i ≤ 2 * m + 1 → qint (σ ^ 2) i ≠ 0 :=
    fun i h0 hi => qint_ne_zero_of_pow hq h1 (hpow i h0 hi)
  have hq2 : σ ^ 2 - (σ ^ 2)⁻¹ ≠ 0 := by
    have := hint 1 (by omega) (by omega)
    intro h; apply this; unfold qint; rw [h, div_zero]
  unfold whiteheadTraceSide
  rw [dif_neg hσ, vdvWhiteheadLinkJones_eq_trace σ hσ m hq2 hint]


end QOU.Knot.FigureEightVolume
