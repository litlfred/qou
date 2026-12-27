import QOU.Transcendental.MathlibExt.KhesinClosed.Gauge
import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitNull

/-!
# Moving a small set by a translation in a chart: `Moves.mono`

One step towards `exists_translation`; see `ChartTranslation.lean`.

Archimedean step: T2 Moves.mono
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- Paths from the points of `V` into `W`, spread out over `M`. -/
structure Moves (I : ModelWithCorners ℝ E3 H) {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
    [MeasurableSpace M] (ν : Measure M) (V W : Set M) (ρ : ℝ → M → M) : Prop where
  zero : ∀ x ∈ V, ρ 0 x = x
  mem : ∀ x ∈ V, ρ 1 x ∈ W
  path : ∀ x ∈ V, PiecewiseC1 I (fun s => ρ s x) 1
  cont : ContinuousOn (fun p : ℝ × M => ρ p.1 p.2) (Icc 0 1 ×ˢ V)
  spread : ∃ C : ℝ≥0∞, C ≠ ⊤ ∧ ∀ s ∈ Icc (0 : ℝ) 1, ∀ A : Set M, MeasurableSet A →
    ν (V ∩ ρ s ⁻¹' A) ≤ C * ν A
  misses : ∀ (b : ℝ → M) (L : ℝ), PiecewiseC1 I b L →
    ν {x ∈ V | ∃ s ∈ Icc (0 : ℝ) 1, ∃ t ∈ Icc 0 L, ρ s x = b t} = 0
  speed : ∀ ℓ : Gauge I M, IsGauge ℓ → ∃ C : ℝ, 0 ≤ C ∧ ∀ x ∈ V, ∀ᵐ s : ℝ,
    s ∈ Icc (0 : ℝ) 1 → ℓ (ρ s x) (vel (fun s => ρ s x) s) ≤ C

lemma Moves.mono [MeasurableSpace M] {ν : Measure M} {V V' W : Set M} {ρ : ℝ → M → M}
    (h : Moves I ν V W ρ) (hV : V' ⊆ V) : Moves I ν V' W ρ where
  zero := fun x hx => h.zero x (hV hx)
  mem := fun x hx => h.mem x (hV hx)
  path := fun x hx => h.path x (hV hx)
  cont := h.cont.mono (prod_mono_right hV)
  spread := by
    obtain ⟨C, hC, h1⟩ := h.spread
    exact ⟨C, hC, fun s hs A hA => (measure_mono (t := V ∩ ρ s ⁻¹' A)
      (inter_subset_inter_left _ hV)).trans (h1 s hs A hA)⟩
  misses := fun b L hb => measure_mono_null (t := {x ∈ V | ∃ s ∈ Icc (0 : ℝ) 1,
    ∃ t ∈ Icc 0 L, ρ s x = b t}) (fun x hx => ⟨hV hx.1, hx.2⟩) (h.misses b L hb)
  speed := fun G hG => by
    obtain ⟨C, hC, h1⟩ := h.speed G hG
    exact ⟨C, hC, fun x hx => h1 x (hV hx)⟩

end

end MathlibExt.KhesinClosed
