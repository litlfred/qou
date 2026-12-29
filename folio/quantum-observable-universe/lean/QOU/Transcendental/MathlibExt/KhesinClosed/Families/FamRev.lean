import QOU.Transcendental.MathlibExt.KhesinClosed.Families.SpeedRev

/-!
# Families of curves that start at the points of the manifold: `Fam.rev`

One step towards `fam_orbit`; see `Families.lean`.

Archimedean step: T1 Fam.rev
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν₀ ν : Measure M} {P : Type*}
variable {m : M} {a b : P → M → ℝ → M}

/-- **Reversing the curves.** -/
theorem Fam2.rev (ha : Fam2 I ν₀ ν m a) : Fam2 I ν₀ ν m fun p x => rev 1 (a p x) := by
  have hr : ∀ t ∈ Icc (0 : ℝ) 1, 1 - t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.2], by linarith [ht.1]⟩
  refine ⟨fun p x => piecewiseC1_rev (ha.smooth p x), fun p t ht => ha.meas p _ (hr t ht),
    fun U hU => ?_, fun p e he hem => ?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
  · obtain ⟨C, hC, h1⟩ := ha.spread U hU
    exact ⟨C, hC, fun p t ht => h1 p _ (hr t ht)⟩
  · filter_upwards [ha.misses p e he hem] with x h1 s hs using h1 _ (hr s hs)
  · obtain ⟨C, hC, h1⟩ := ha.speed ℓ hℓ
    exact ⟨C, hC, fun p x => speed_rev hℓ (ha.smooth p x) (h1 p x)⟩
  · obtain ⟨δ, hδ, h1⟩ := ha.equi ε hε
    refine ⟨δ, hδ, fun p x s hs t ht hd => h1 p x _ (hr s hs) _ (hr t ht) ?_⟩
    rw [Real.dist_eq] at hd ⊢
    rw [abs_sub_comm] at hd
    convert hd using 2; ring


/-- `Fam` is `Fam2` with one measure. -/
theorem Fam.rev (ha : Fam I ν m a) : Fam I ν m fun p x => rev 1 (a p x) :=
  Fam2.rev ha

end

end MathlibExt.KhesinClosed
