import Mathlib.Topology.ContinuousMap.Bounded.ArzelaAscoli
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Topology.MetricSpace.UniformConvergence
import Mathlib.Topology.Sequences

/-!
# Finite-mode diagonal extraction, uniform in time

The time-dependent form of the finite-mode (truncated) extraction step of
`conj:q-aubin-lions`, Steps 3–4: uniformly bounded, equi-Lipschitz truncated solutions on
`[0, T]` have one diagonal subsequence converging uniformly on `[0, T]` at every truncation
level `N`. It is not the conjecture: every bound may depend on `N`.
See `QOU.Transcendental.FluidDynamics.FiniteModeDiagonalExtraction`.

Archimedean step: T3 `finite_mode_diagonal_extraction_uniform` (Arzelà–Ascoli at each level,
then compactness of the countable product of the compact closures)
-/

open Set Filter Topology Metric
open scoped NNReal BoundedContinuousFunction

namespace QOU.FluidDynamics.FiniteModeDiagonalExtraction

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
  let w : ℝ → E N := fun t => if h : t ∈ Icc (0 : ℝ) T then a N ⟨t, h⟩ else c N
  have hw : (Icc (0 : ℝ) T).domRestrict w = ⇑(a N) :=
    funext fun t => by simp [w, Set.domRestrict, t.2.1, t.2.2]
  refine ⟨w, ?_⟩
  rw [tendstoUniformlyOn_iff_restrict, hw]
  exact hN

/-! ### Non-vacuity -/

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
