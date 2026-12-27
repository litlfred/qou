import QOU.Transcendental.MathlibExt.KhesinClosed.ShortestEnergy.EnergyOfLength

/-!
# Shortest geodesics have the smallest energy in a chart: `Shortest.finite`

One step towards `geodesic_chart`; see `ShortestEnergy.lean`.

Archimedean step: T3 Shortest.finite
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- A shortest path from `x` to `y`, with constant speed. -/
structure Shortest (G : Metric2 I M) (c : ℝ → M) (x y : M) : Prop where
  path : IsPath I c x y
  shortest : ∀ a, IsPath I a x y → curveLength G c ≤ curveLength G a
  speed : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → ENNReal.ofReal (len G (c t) (vel c t)) = curveLength G c

variable {G : Metric2 I M} {c : ℝ → M} {x y : M}

lemma Shortest.finite (h : Shortest G c x y) : curveLength G c ≠ ⊤ := by
  have h1 : ∃ t ∈ Icc (0 : ℝ) 1, ENNReal.ofReal (len G (c t) (vel c t)) = curveLength G c := by
    by_contra h2
    push Not at h2
    have h3 : volume (Icc (0 : ℝ) 1) = 0 :=
      measure_eq_zero_iff_ae_notMem.2 (h.speed.mono fun t ht hm => h2 t hm (ht hm))
    rw [Real.volume_Icc] at h3
    norm_num at h3
  obtain ⟨t, -, ht⟩ := h1
  rw [← ht]; exact ENNReal.ofReal_ne_top

end

end MathlibExt.KhesinClosed
