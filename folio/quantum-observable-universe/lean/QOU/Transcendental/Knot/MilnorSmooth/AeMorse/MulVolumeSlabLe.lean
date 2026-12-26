import QOU.Transcendental.Knot.MilnorSmooth.AeMorse.Defs

/-!
# Almost every height function on a smooth closed curve is Morse: `mul_volume_slab_le`

Part of `QOU.Transcendental.Knot.MilnorSmooth.AeMorse`.

Archimedean step: T3 `mul_volume_slab_le`

-- Ref: [milnor1950] J. Milnor, On the total curvature of knots, Ann. of Math. 52 (1950) 248–257.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.Transcendental.Knot.MilnorSmooth

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
local notation "⟪" x ", " y "⟫" => inner ℝ x y

section Volume

variable [FiniteDimensional ℝ V] [MeasurableSpace V] [BorelSpace V]

/-- **Volume of a slab.** `K` disjoint translates of `B(0, R) ∩ {|⟪·, w⟫| ≤ δ}` fit into
`B(0, R + 1)`, if `3 K δ ≤ c ≤ ‖w‖`. -/
theorem mul_volume_slab_le {w : V} {c δ R : ℝ} (hc : 0 < c) (hw : c ≤ ‖w‖) (hδ : 0 < δ) {K : ℕ}
    (hK : 3 * K * δ ≤ c) :
    (K : ENNReal) * volume (Metric.ball (0 : V) R ∩ {u | |⟪u, w⟫| ≤ δ})
      ≤ volume (Metric.ball (0 : V) (R + 1)) := by
  set S := Metric.ball (0 : V) R ∩ {u | |⟪u, w⟫| ≤ δ}
  have hw0 : 0 < ‖w‖ := hc.trans_le hw
  have hSm : MeasurableSet S :=
    Metric.isOpen_ball.measurableSet.inter
      (isClosed_le (continuous_id.inner continuous_const).abs continuous_const).measurableSet
  let τ : ℕ → V := fun k => (k * (3 * δ / ‖w‖ ^ 2)) • w
  have hτ : ∀ k, ⟪τ k, w⟫ = k * (3 * δ) := fun k => by
    simp only [τ, inner_smul_left, real_inner_self_eq_norm_sq, RCLike.conj_to_real]
    field_simp
  let A : ℕ → Set V := fun k => (fun u => -τ k + u) ⁻¹' S
  have hAm : ∀ k, MeasurableSet (A k) := fun k => (measurable_const_add _) hSm
  have hAv : ∀ k, volume (A k) = volume S := fun k => measure_preimage_add volume _ S
  have hdisj : Pairwise (Function.onFun Disjoint A) := by
    intro k l hkl
    rw [Function.onFun, Set.disjoint_left]
    intro u hk hl
    have h1 : |⟪-τ k + u, w⟫| ≤ δ := hk.2
    have h2 : |⟪-τ l + u, w⟫| ≤ δ := hl.2
    rw [inner_add_left, inner_neg_left, hτ, abs_le] at h1 h2
    rcases lt_or_gt_of_ne hkl with h | h
    · have : (k : ℝ) + 1 ≤ l := by exact_mod_cast h
      nlinarith
    · have : (l : ℝ) + 1 ≤ k := by exact_mod_cast h
      nlinarith
  have hsub : ∀ k ∈ Finset.range K, A k ⊆ Metric.ball (0 : V) (R + 1) := by
    intro k hk u hu
    have h1 : -τ k + u ∈ Metric.ball (0 : V) R := hu.1
    rw [mem_ball_zero_iff] at h1 ⊢
    have h2 : ‖τ k‖ ≤ 1 := by
      have hk' : (k : ℝ) ≤ K := by exact_mod_cast (Finset.mem_range.1 hk).le
      have e : ‖τ k‖ = k * (3 * δ) / ‖w‖ := by
        rw [norm_smul, Real.norm_of_nonneg (by positivity)]
        field_simp
      rw [e, div_le_one hw0]
      nlinarith
    calc ‖u‖ = ‖τ k + (-τ k + u)‖ := by congr 1; abel
      _ ≤ ‖τ k‖ + ‖-τ k + u‖ := norm_add_le _ _
      _ < R + 1 := by linarith
  calc (K : ENNReal) * volume S = ∑ k ∈ Finset.range K, volume (A k) := by
        simp [hAv]
    _ = volume (⋃ k ∈ Finset.range K, A k) :=
        (measure_biUnion_finset (fun k _ l _ h => hdisj h) fun k _ => hAm k).symm
    _ ≤ _ := measure_mono (Set.iUnion₂_subset hsub)

end Volume

end QOU.Transcendental.Knot.MilnorSmooth
