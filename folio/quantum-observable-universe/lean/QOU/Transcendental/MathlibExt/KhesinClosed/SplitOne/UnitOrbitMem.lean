import QOU.Transcendental.MathlibExt.KhesinClosed.SplitOne.UnitOrbitRight

/-!
# The linking number of a loop with a closed orbit: `unitOrbit_mem`

One step towards `split_one`; see `SplitOne.lean`.

Archimedean step: T1 unitOrbit_mem
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

section unit

omit [MetricSpace M] [ChartedSpace H M]
variable {g : ℝ → M → M} {c : M → M → ℝ → M} {T : ℝ}

lemma unitOrbit_mem (hT : 0 < T) (hc : ∀ x y, c x y 0 = x) {y : M} {S : Set M}
    (h1 : ∀ s ∈ Icc (0 : ℝ) 1, orb g T y s ∈ S) (h2 : ∀ s ∈ Icc (0 : ℝ) 1, c (g T y) y s ∈ S) :
    ∀ s ∈ Icc (0 : ℝ) 1, unitOrbit g c T y s ∈ S := fun s hs => by
  have τ0 : 0 < T / (T + 1) := by positivity
  have τ1 : T / (T + 1) < 1 := (div_lt_one (by linarith)).2 (by linarith)
  rcases le_or_gt s (T / (T + 1)) with h | h
  · have h3 : s / (T / (T + 1)) ∈ Icc (0 : ℝ) 1 := ⟨div_nonneg hs.1 τ0.le, (div_le_one τ0).2 h⟩
    have h4 := unitOrbit_left (g := g) (c := c) hT y _ h3
    rw [piece, sub_zero, zero_add, div_mul_cancel₀ _ τ0.ne'] at h4
    rw [h4]; exact h1 _ h3
  · have h5 : 0 < 1 - T / (T + 1) := by linarith
    have h3 : (s - T / (T + 1)) / (1 - T / (T + 1)) ∈ Icc (0 : ℝ) 1 :=
      ⟨div_nonneg (by linarith) h5.le, (div_le_one h5).2 (by linarith [hs.2])⟩
    have h4 := unitOrbit_right (g := g) hT hc y _ h3
    rw [piece, div_mul_cancel₀ _ h5.ne', add_sub_cancel] at h4
    rw [h4]; exact h2 _ h3

end unit

end

end MathlibExt.KhesinClosed
