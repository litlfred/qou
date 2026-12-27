import QOU.Transcendental.MathlibExt.KhesinClosed.MixedLoops.MixOfScatter

/-!
# The loops of an orbit that is closed by a shortest geodesic: `Mix.of_jn`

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

/-- Loops with a geodesic part and a spread out part. -/
lemma Mix.of_jn [CompactSpace M] [IsManifold I ∞ M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hG : IsMetric G)
    (ha : Scatter I P ν a) (hc : ∀ p z, ∃ x y, Shortest G (c p z) x y)
    (hs : ∀ p z, (curveLength G (c p z)).toReal ≤ D)
    (hm : ∀ p, ∀ t ∈ Icc (0 : ℝ) 1, Measurable fun z => c p z t)
    (h1 : ∀ p z, c p z 1 = a p z 0) (h2 : ∀ p z, a p z 1 = c p z 0) :
    Mix G D P ν (fun p z => jn (c p z) (a p z)) a c where
  loops := by
    refine ⟨?_, fun ℓ hℓ => ?_, ?_⟩
    · rintro _ ⟨p, z, rfl⟩
      obtain ⟨x, y, h⟩ := hc p z
      refine ⟨piecewiseC1_jn h.path.2.2 (ha.smooth p z) (h1 p z), ?_⟩
      rw [jn_right (h1 p z) (by norm_num), jn_left _ _ (by norm_num), mul_zero, ← h2 p z]
      norm_num
    · obtain ⟨C, hC, h⟩ := ha.speed ℓ hℓ
      obtain ⟨C', hC', h'⟩ := Shortest.speed_le hI hG hℓ D
      refine ⟨2 * (C' + C), by positivity, ?_⟩
      rintro _ ⟨p, z, rfl⟩
      obtain ⟨x, y, h3⟩ := hc p z
      exact speed_jn hℓ h3.path.2.2 (ha.smooth p z) hC' hC (h' _ _ _ h3 (hs p z)) (h p z)
    · intro ε hε
      obtain ⟨δ, hδ, h⟩ := equi_jn (J := S × Z) (a := fun j => c j.1 j.2)
        (b := fun j => a j.1 j.2) (fun ε hε => by
          obtain ⟨η, hη, h⟩ := geodesic_equi hI hG D hε
          refine ⟨η, hη, fun j => ?_⟩
          obtain ⟨x, y, h3⟩ := hc j.1 j.2
          exact h _ _ _ h3 (hs j.1 j.2))
        (fun ε hε => (ha.equi ε hε).imp fun δ h => ⟨h.1, fun j => h.2 j.1 j.2⟩)
        (fun j => h1 j.1 j.2) ε hε
      refine ⟨δ, hδ, ?_⟩
      rintro _ ⟨p, z, rfl⟩; exact h (p, z)
  meas := fun p t ht => by
    rcases le_or_gt t (1 / 2) with h1 | h1
    · simp_rw [jn_left _ _ h1]
      exact hm p _ ⟨by linarith [ht.1], by linarith⟩
    · simp_rw [jn, if_neg (not_le.2 h1)]
      exact ha.meas p _ ⟨by linarith, by linarith [ht.2]⟩
  scat := ha
  geo := hc
  short := hs
  geo_meas := hm
  sub := fun p z s hs => ⟨s / 2, ⟨by linarith [hs.1], by linarith [hs.2]⟩, by
    rw [jn_left _ _ (by linarith [hs.2]), mul_div_cancel₀ _ two_ne_zero]⟩
  dG_le := fun k R p z e => (dG_jn_left _ _ _).le
  swing_le := fun k r p z q => (swing_jn _ _ _ _ _).le

end

end MathlibExt.KhesinClosed
