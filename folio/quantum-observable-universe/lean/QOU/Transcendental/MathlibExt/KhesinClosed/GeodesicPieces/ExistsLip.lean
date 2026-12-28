import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicPieces.ShortestUnitGeo

/-!
# Short pieces of shortest geodesics: `exists_lip`

One step towards `exists_stay`; see `GeodesicPieces.lean`.

Archimedean step: T2 exists_lip
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [T2Space M]
  {G : Metric2 I M} {c : ℝ → M} {x y : M}

/-- Shortest curves of bounded length are Lipschitz in a chart. -/
lemma exists_lip (hG : IsMetric G) {k : OpenPartialHomeomorph M R3} (hk : SmoothChart I k)
    {x₀ : M} (hx : InChart I k x₀) (R D : ℝ) : ∃ B : ℝ, 0 < B ∧ ∀ (c : ℝ → M) (x y : M),
      Shortest G c x y → (curveLength G c).toReal ≤ D → ∀ a b : ℝ, 0 ≤ a → a < b → b ≤ 1 →
        (∀ t ∈ Icc a b, c t ∈ k.source ∧ ‖k (c t)‖ ≤ R) → (∀ s ∈ Icc a b, ∀ t ∈ Icc a b,
          ‖k (c s) - k (c t)‖ ≤ B * |s - t|) ∧
            ∀ᵐ t : ℝ, t ∈ Icc a b → ‖deriv (fun t => k (c t)) t‖ ≤ B := by
  obtain ⟨m, hm, hlow⟩ := exists_lower (contDiff_chartMetric hG hk hx).continuous
    (fun z v hv => chartMetric_pos hG hk z v hv) R
  refine ⟨√(D ^ 2 / m) + 1, by positivity, fun c x y h hD a b h0 hab h1 hs => ?_⟩
  obtain ⟨v, acc, hae, hd⟩ := geodesic_chart hG h hk hx h0 hab h1 fun t ht => (hs t ht).1
  have hv : ∀ t ∈ Icc a b, ‖v t‖ ≤ √(D ^ 2 / m) + 1 := fun t ht => by
    refine (Real.le_sqrt_of_sq_le ?_).trans (lt_add_one _).le
    rw [le_div_iff₀ hm, mul_comm]
    refine (hlow _ _ (hs t ht).2).trans ?_
    rw [(hd t ht).2.2.2]
    exact pow_le_pow_left₀ ENNReal.toReal_nonneg hD 2
  constructor
  · intro s hs' t ht
    exact (convex_Icc a b).norm_image_sub_le_of_norm_hasDerivWithin_le
      (fun t ht => (hd t ht).1) hv ht hs'
  · have ha : ∀ᵐ t : ℝ, t ≠ a := (countable_singleton a).ae_notMem _
    have hb : ∀ᵐ t : ℝ, t ≠ b := (countable_singleton b).ae_notMem _
    filter_upwards [hae, ha, hb] with t h2 h3 h4 ht
    rw [h2 ⟨lt_of_le_of_ne ht.1 h3.symm, lt_of_le_of_ne ht.2 h4⟩]
    exact hv t ht

end

end MathlibExt.KhesinClosed
