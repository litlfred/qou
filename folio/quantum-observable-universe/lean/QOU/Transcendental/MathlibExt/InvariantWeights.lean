import QOU.Transcendental.MathlibExt.InvariantWeights.NormIntegralSubLe

/-!
# An approximate identity that is invariant under conjugation

Let `A` be a real Banach algebra of finite dimension and `U` a subgroup of `Aˣ`.  Let `Q` be a smooth
function on `A` that is invariant under conjugation by `U` and is bounded below by a positive
multiple of `‖x‖²`, with `Q(0) = 0`.  For the unitary group of a star algebra, `Q(x)` is the trace of
`x x*`.  Then there is a sequence of weights on `Aˣ`, invariant under conjugation by `U`, such that the
means of each continuous function on `Aˣ` converge to its value at `1`.  In particular the smoothing
operators converge strongly to the identity for each strongly continuous representation.

* `EquivariantDecomposition.exists_weight`: a weight near `1`.
* `EquivariantDecomposition.exists_approximate_identity`: the sequence.

Archimedean step: T3 `EquivariantDecomposition.exists_approximate_identity`
-/

namespace MathlibExt.EquivariantDecomposition

open Set Function MeasureTheory Filter SmoothVectors
open scoped ContDiff Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
 {U : Subgroup Aˣ}
  [MeasurableSpace A] [BorelSpace A] {l : Measure Aˣ} [FiniteDimensional ℝ A]
  [IsFiniteMeasureOnCompacts l]

/-- **An approximate identity that is invariant under conjugation.** -/
theorem exists_approximate_identity [l.IsOpenPosMeasure] {Q : A → ℝ} (hQ : ContDiff ℝ ∞ Q)
    (hQ₀ : Q 0 = 0) (hQU : ∀ k ∈ U, ∀ x : A, Q (k * x * ↑k⁻¹) = Q x) {c : ℝ} (hc : 0 < c)
    (hQc : ∀ x, c * ‖x‖ ^ 2 ≤ Q x) :
    ∃ w : ℕ → Weight U, ∀ {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H] [CompleteSpace H]
      {h : Aˣ → H},
      Continuous h → Tendsto (fun i => ∫ g : Aˣ, (w i).f g • h g ∂l) atTop (𝓝 (h 1)) := by
  choose w hw hw₁ hwK using fun i : ℕ => exists_weight (l := l) hQ hQ₀ hQU hc hQc
    (Nat.one_div_pos_of_nat (α := ℝ) (n := i))
  refine ⟨w, fun {H} _ _ _ h hh => Metric.tendsto_atTop.2 fun ε hε => ?_⟩
  have h₁ : ∀ᶠ g in 𝓝 (1 : Aˣ), ‖h g - h 1‖ < ε / 2 := by
    simpa only [dist_eq_norm] using Metric.tendsto_nhds.1 (hh.tendsto 1) (ε / 2) (half_pos hε)
  rw [(Units.isOpenEmbedding_val (R := A)).isInducing.nhds_eq_comap, eventually_comap,
    Units.val_one] at h₁
  obtain ⟨δ, hδ, hδ'⟩ := Metric.eventually_nhds_iff_ball.1 h₁
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hδ
  refine ⟨N, fun i hi => ?_⟩
  rw [dist_eq_norm]
  refine (norm_integral_sub_le (w i) (hw i) (hw₁ i) hh fun g hg => ?_).trans_lt (half_lt_self hε)
  refine (hδ' _ (Metric.ball_subset_ball ?_ (hwK i hg)) g rfl).le
  exact (Nat.one_div_le_one_div hi).trans hN.le

end MathlibExt.EquivariantDecomposition
