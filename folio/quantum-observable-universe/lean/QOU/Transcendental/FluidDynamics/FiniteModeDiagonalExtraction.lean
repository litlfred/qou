import Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.UniformConvergence
import Mathlib.Topology.Sequences

/-!
# Finite-mode diagonal extraction

This module proves the **finite-mode (truncated)** compactness step used in Steps 3–4 of the
`q`-Aubin–Lions conjecture (`conj:q-aubin-lions`): for each fixed truncation level `N` the
truncated solutions form a precompact family, and one diagonal subsequence makes every
truncation converge at once.

It is **not** the conjecture. The conjecture asks for compactness of the untruncated
solutions, with bounds that do not depend on `N`; that stays open. Here every bound may depend
on `N`, and nothing is said about the limit `N → ∞`.

* `finite_mode_diagonal_extraction`: a sequence `u k N` in proper metric spaces `E N`, bounded
  for each fixed `N`, has one strictly increasing `φ` such that `k ↦ u (φ k) N` converges for
  every `N`. Proof: the product over `N` of the closed balls is compact (Tychonoff) and first
  countable (countable product of metric spaces), so it is sequentially compact.
* `finite_mode_diagonal_extraction_uniform`: the same with each `u k N` a function of time on
  `[0, T]`, uniformly bounded and equi-Lipschitz for each fixed `N` (with constants depending
  on `N`). Then one `φ` gives uniform convergence on `[0, T]` for every `N`. Proof: for each
  `N` the family is precompact in the bounded continuous functions on `[0, T]` by
  Arzelà–Ascoli; the countable product of these compact closures is compact and first
  countable.

The examples at the end show that the hypotheses are satisfied by a sequence that does not
converge, `(-1)^k`, so the extraction is not vacuous.
-/

open Set Filter Topology Metric
open scoped NNReal BoundedContinuousFunction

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

/-- **Finite-mode diagonal extraction (uniform in time).** Let `v k N : ℝ → E N` be the `N`-mode
truncation of the `k`-th solution. Suppose that for every `N`, on `[0, T]`, all `v k N` take
values in the closed ball of radius `R N` about `c N` and are Lipschitz with the common constant
`L N`. Then one strictly increasing `φ` makes `k ↦ v (φ k) N` converge uniformly on `[0, T]`
for every `N`. -/
theorem finite_mode_diagonal_extraction_uniform {E : ℕ → Type*} [∀ N, MetricSpace (E N)]
    [∀ N, ProperSpace (E N)] (T : ℝ) (c : ∀ N, E N) (R : ℕ → ℝ) (L : ℕ → ℝ≥0)
    (v : ℕ → ∀ N, ℝ → E N)
    (hb : ∀ k N, ∀ t ∈ Icc (0 : ℝ) T, v k N t ∈ closedBall (c N) (R N))
    (hL : ∀ k N, LipschitzOnWith (L N) (v k N) (Icc (0 : ℝ) T)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ N, ∃ w : ℝ → E N,
      TendstoUniformlyOn (fun k => v (φ k) N) w atTop (Icc (0 : ℝ) T) := by
  -- the `k`-th truncated solution at level `N`, as a bounded continuous function on `[0, T]`
  let g : ∀ N, ℕ → (Icc (0 : ℝ) T →ᵇ E N) := fun N k =>
    BoundedContinuousFunction.mkOfCompact
      ⟨(Icc (0 : ℝ) T).domRestrict (v k N), (hL k N).to_restrict.continuous⟩
  let A : ∀ N, Set (Icc (0 : ℝ) T →ᵇ E N) := fun N => range (g N)
  -- Arzelà–Ascoli at each fixed level `N`
  have hA : ∀ N, IsCompact (closure (A N)) := by
    intro N
    refine BoundedContinuousFunction.arzela_ascoli (closedBall (c N) (R N))
      (isCompact_closedBall _ _) (A N) ?_ ?_
    · rintro f x ⟨k, rfl⟩
      exact hb k N x x.2
    · refine (LipschitzWith.uniformEquicontinuous _ (L N) ?_).equicontinuous
      rintro ⟨f, k, rfl⟩
      exact (hL k N).to_restrict
  -- the countable product of the compact closures is sequentially compact
  have hK : IsCompact (univ.pi fun N => closure (A N)) := isCompact_univ_pi hA
  obtain ⟨a, -, φ, hφ, hlim⟩ :=
    hK.tendsto_subseq (x := fun k N => g N k)
      fun k => mem_univ_pi.2 fun N => subset_closure ⟨k, rfl⟩
  refine ⟨φ, hφ, fun N => ?_⟩
  have hN : TendstoUniformly (fun k => ⇑(g N (φ k))) ⇑(a N) atTop :=
    BoundedContinuousFunction.tendsto_iff_tendstoUniformly.1 (tendsto_pi_nhds.1 hlim N)
  classical
  let w : ℝ → E N := fun t => if h : t ∈ Icc (0 : ℝ) T then a N ⟨t, h⟩ else c N
  have hw : (Icc (0 : ℝ) T).domRestrict w = ⇑(a N) :=
    funext fun t => by simp [w, Set.domRestrict, t.2.1, t.2.2]
  refine ⟨w, ?_⟩
  rw [tendstoUniformlyOn_iff_restrict, hw]
  exact hN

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

/-- The time-dependent hypotheses are satisfiable: `v k N t = (-1)^k * t` on `[0, 1]` is bounded
by `1` and `1`-Lipschitz in every mode, and does not converge at `t = 1`. -/
example : ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ _N : ℕ, ∃ w : ℝ → ℝ,
    TendstoUniformlyOn (fun k t => (-1 : ℝ) ^ (φ k) * t) w atTop (Icc (0 : ℝ) 1) :=
  finite_mode_diagonal_extraction_uniform (E := fun _ => ℝ) 1 (fun _ => 0) (fun _ => 1)
    (fun _ => 1) (fun k _ t => (-1 : ℝ) ^ k * t)
    (fun k _ t ht => by
      simp only [mem_closedBall, dist_zero_right, norm_mul, norm_pow, norm_neg, norm_one,
        one_pow, one_mul, Real.norm_eq_abs]
      rw [abs_of_nonneg ht.1]; exact ht.2)
    (fun k _ => by
      refine LipschitzWith.lipschitzOnWith ?_
      refine LipschitzWith.of_dist_le_mul fun x y => ?_
      simp [Real.dist_eq, ← mul_sub, abs_mul])

end QOU.FluidDynamics.FiniteModeDiagonalExtraction
