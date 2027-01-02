import Mathlib.Topology.MetricSpace.UniformConvergence
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.Sequences

/-!
# Finite-mode diagonal extraction, pointwise

The pointwise form of the finite-mode (truncated) extraction step of `conj:q-aubin-lions`,
Steps 3–4. It is not the conjecture: every bound may depend on the truncation level `N`.
See `QOU.Transcendental.FluidDynamics.FiniteModeDiagonalExtraction`.

Archimedean step: T3 `finite_mode_diagonal_extraction` (compactness of a countable product of
closed balls in proper metric spaces, hence sequential compactness)
-/

open Set Filter Topology Metric

namespace QOU.FluidDynamics.FiniteModeDiagonalExtraction

/-- **Finite-mode diagonal extraction (pointwise).** If for every truncation level `N` the
sequence `k ↦ u k N` stays in the closed ball of radius `R N` about `c N` in a proper metric
space `E N`, then one strictly increasing `φ` makes `k ↦ u (φ k) N` converge for every `N`. -/
theorem finite_mode_diagonal_extraction {E : ℕ → Type*} [∀ N, MetricSpace (E N)]
    [∀ N, ProperSpace (E N)] (c : ∀ N, E N) (R : ℕ → ℝ) (u : ℕ → ∀ N, E N)
    (hu : ∀ k N, u k N ∈ closedBall (c N) (R N)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ N, ∃ a : E N, Tendsto (fun k => u (φ k) N) atTop (𝓝 a) := by
  have hK : IsCompact (univ.pi fun N => closedBall (c N) (R N)) :=
    isCompact_univ_pi fun N => isCompact_closedBall (c N) (R N)
  obtain ⟨a, -, φ, hφ, hlim⟩ :=
    hK.tendsto_subseq (x := u) fun k => mem_univ_pi.2 fun N => hu k N
  exact ⟨φ, hφ, fun N => ⟨a N, tendsto_pi_nhds.1 hlim N⟩⟩

/-! ### Non-vacuity

The alternating sequence `(-1)^k` in every mode is bounded but does not converge, so the
hypotheses hold while the conclusion still needs a genuine subsequence. -/

example : ∃ φ : ℕ → ℕ, StrictMono φ ∧
    ∀ N : ℕ, ∃ a : ℝ, Tendsto (fun k => ((-1 : ℝ) ^ (φ k) * (N + 1))) atTop (𝓝 a) :=
  finite_mode_diagonal_extraction (E := fun _ => ℝ) (fun _ => 0) (fun N => N + 1)
    (fun k N => (-1 : ℝ) ^ k * (N + 1)) fun k N => by
      simp [abs_of_nonneg (by positivity : (0 : ℝ) ≤ N + 1)]

/-- The unextracted alternating sequence does not converge, so the extraction above is needed. -/
example : ¬ ∃ a : ℝ, Tendsto (fun k : ℕ => (-1 : ℝ) ^ k) atTop (𝓝 a) := by
  rintro ⟨a, ha⟩
  have h0 : Tendsto (fun k : ℕ => (-1 : ℝ) ^ (2 * k)) atTop (𝓝 a) :=
    ha.comp (StrictMono.tendsto_atTop fun a b h => by omega)
  have h1 : Tendsto (fun k : ℕ => (-1 : ℝ) ^ (2 * k + 1)) atTop (𝓝 a) :=
    ha.comp (StrictMono.tendsto_atTop fun a b h => by omega)
  simp only [pow_mul, neg_one_sq, one_pow] at h0
  simp only [pow_add, pow_one, pow_mul, neg_one_sq, one_pow, one_mul] at h1
  have e0 : (1 : ℝ) = a := tendsto_nhds_unique tendsto_const_nhds h0
  have e1 : (-1 : ℝ) = a := tendsto_nhds_unique tendsto_const_nhds h1
  linarith

end QOU.FluidDynamics.FiniteModeDiagonalExtraction
