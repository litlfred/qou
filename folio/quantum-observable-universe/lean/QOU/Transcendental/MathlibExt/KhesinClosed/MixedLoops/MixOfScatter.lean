import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.ShortestConst

/-!
# The loops of an orbit that is closed by a shortest geodesic: `Mix.of_scatter`

One step towards `mix_err`; see `MixedLoops.lean`.

Archimedean step: T1 the length of a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type u} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {Z : Type*} [MeasurableSpace Z] {P : Measure Z} {ν : Measure M} {S : Type*} {G : Metric2 I M}
  {D : ℝ} {a c : S → Z → ℝ → M}

/-- Loops that are spread out. -/
lemma Mix.of_scatter (ha : Scatter I P ν a) (hl : ∀ p z, a p z 1 = a p z 0) (hD : 0 ≤ D) :
    Mix G D P ν a a fun p z _ => a p z 0 where
  loops := by
    refine ⟨?_, fun ℓ hℓ => ?_, fun ε hε => ?_⟩
    · rintro _ ⟨p, z, rfl⟩; exact ⟨ha.smooth p z, hl p z⟩
    · obtain ⟨C, hC, h⟩ := ha.speed ℓ hℓ
      refine ⟨C, hC, ?_⟩
      rintro _ ⟨p, z, rfl⟩; exact h p z
    · obtain ⟨δ, hδ, h⟩ := ha.equi ε hε
      refine ⟨δ, hδ, ?_⟩
      rintro _ ⟨p, z, rfl⟩; exact h p z
  meas := ha.meas
  scat := ha
  geo := fun p z => ⟨_, _, (shortest_const G _).1⟩
  short := fun p z => by rw [(shortest_const G _).2]; exact hD
  geo_meas := fun p _ _ => ha.meas p 0 ⟨le_rfl, zero_le_one⟩
  sub := fun p z s _ => ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩
  dG_le := fun k R p z e => le_add_self
  swing_le := fun k r p z q => le_add_self

end

end MathlibExt.KhesinClosed
