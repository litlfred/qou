import QOU.Transcendental.MathlibExt.InvariantWeights.NormSmoothingSubLe

/-!
# An approximate identity that is invariant under conjugation

Let `A` be a real Banach algebra of finite dimension and `U` a subgroup of `Aˣ`.  Let `Q` be a smooth
function on `A` that is invariant under conjugation by `U` and is bounded below by a positive
multiple of `‖x‖²`, with `Q(0) = 0`.  For the unitary group of a star algebra, `Q(x)` is the trace of
`x x*`.  Then there is a sequence of weights on `Aˣ`, invariant under conjugation by `U`, whose
smoothing operators converge strongly to the identity for each strongly continuous representation.

* `EquivariantDecomposition.exists_weight`: a weight near `1`.
* `EquivariantDecomposition.exists_approximate_identity`: the sequence.

Archimedean step: T3 `EquivariantDecomposition.exists_approximate_identity`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter UnitsMeasurable SmoothVectors
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
  [NormedAddCommGroup H] [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} {U : Subgroup Aˣ}
  [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [FiniteDimensional ℝ A]
  [IsFiniteMeasureOnCompacts l]

/-- **An approximate identity that is invariant under conjugation.** -/
theorem exists_approximate_identity [l.IsOpenPosMeasure] {Q : A → ℝ} (hQ : ContDiff ℝ ∞ Q)
    (hQ₀ : Q 0 = 0) (hQU : ∀ k ∈ U, ∀ x : A, Q (k * x * ↑k⁻¹) = Q x) {c : ℝ} (hc : 0 < c)
    (hQc : ∀ x, c * ‖x‖ ^ 2 ≤ Q x) :
    ∃ w : ℕ → Weight U, ∀ {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H] [CompleteSpace H]
      {π : Aˣ →* (H →L[ℝ] H)}, (∀ v, Continuous fun g => π g v) →
        ∀ v, Tendsto (fun i => smoothing π l (w i).f v) atTop (𝓝 v) := by
  choose w hw hw₁ hwK using fun i : ℕ => exists_weight (l := l) hQ hQ₀ hQU hc hQc
    (Nat.one_div_pos_of_nat (α := ℝ) (n := i))
  refine ⟨w, fun {H} _ _ _ π hπc v => Metric.tendsto_atTop.2 fun ε hε => ?_⟩
  have h₁ : ∀ᶠ x in 𝓝 (1 : A), ‖orbit π v x - v‖ < ε / 2 := by
    have h := (continuousOn_orbit hπc v).continuousAt ((isOpen_isUnit A).mem_nhds isUnit_one)
    have h₀ : orbit π v 1 = v := by
      refine (orbit_coe π v 1).trans ?_
      rw [map_one]
      rfl
    have h' := Metric.tendsto_nhds.1 h.tendsto (ε / 2) (half_pos hε)
    simpa only [h₀, dist_eq_norm] using h'
  obtain ⟨δ, hδ, hδ'⟩ := Metric.eventually_nhds_iff_ball.1 h₁
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  refine ⟨N, fun i hi => ?_⟩
  rw [dist_eq_norm]
  refine (norm_smoothing_sub_le hπc (w i) (hw i) (hw₁ i) fun g hg => ?_).trans_lt (half_lt_self hε)
  rw [← orbit_coe π v g]
  refine (hδ' _ (Metric.ball_subset_ball ?_ (hwK i hg))).le
  exact (Nat.one_div_le_one_div hi).trans hN.le

end MathlibExt.EquivariantDecomposition
