import QOU.Transcendental.QCalculus.GGMFigureEightNumeric.WeightedSummable

/-!
# The figure-eight series converge when `sⁿ → 0`

`s` is a unit of a complete normed commutative ring with `sⁿ → 0`, and `t_{m,n}(s)`, `H_n(s)` are the
terms and the harmonic sums of `QCalculus.GGMFigureEight.AllIndices`. For every integer `m` the series
`Σ_n t_{m,n}(s)` and `Σ_n t_{m,n}(s) H_n(s)` converge absolutely, by the ratio test: the quotient of
consecutive terms is `-s^{m+n+1}/(1 - s^{n+1})²`, which tends to `0`.

-- Ref: [garoufalidis-gu-marino2023peacock] eq. (51), §3.1

Archimedean step: T3 summable_term
-/

set_option autoImplicit false

open Filter Topology QCalculus.GGMFigureEight.AllIndices

namespace QOU.QCalculus.GGMFigureEightNumeric

/-- The sum `G⁰_m(s) = Σ_n t_{m,n}(s)` of eq. (51), in a topological ring. -/
noncomputable def G0 {A : Type*} [CommRing A] [TopologicalSpace A] (s : Aˣ) (m : ℤ) : A :=
  ∑' n, term s m n

/-- The sum `G¹_m(s; e) = Σ_n t_{m,n}(s) (2m + e + 2 H_n(s))` of eq. (51), in a topological ring. -/
noncomputable def G1 {A : Type*} [CommRing A] [TopologicalSpace A] (s : Aˣ) (e : A) (m : ℤ) : A :=
  ∑' n, term s m n * (2 * (m : A) + e + 2 * harm s n)

/-- **Absolute convergence** of `Σ_n t_{m,n}(s)` and `Σ_n t_{m,n}(s) H_n(s)` for `sⁿ → 0`. -/
theorem summable_term {A : Type*} [NormedCommRing A] [CompleteSpace A] (s : Aˣ) (hs : Tendsto (fun n : ℕ => (s : A) ^ n) atTop (𝓝 0))
    (m : ℤ) :
    Summable (fun n => ‖term s m n‖) ∧ Summable fun n => ‖term s m n * harm s n‖ := by
  have h : ∀ (n : ℕ) (x : A), ‖x‖ ≤ ((n : ℝ) + 1) * ‖x‖ := fun n x =>
    le_mul_of_one_le_left (norm_nonneg _) (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  obtain ⟨h1, h2⟩ := summable_weighted_term s hs m
  exact ⟨h1.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => h n _,
    h2.of_nonneg_of_le (fun _ => norm_nonneg _) fun n => h n _⟩

end QOU.QCalculus.GGMFigureEightNumeric
