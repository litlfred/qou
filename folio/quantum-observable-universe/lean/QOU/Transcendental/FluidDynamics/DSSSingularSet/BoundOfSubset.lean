import QOU.Transcendental.FluidDynamics.DSSSingularSet.Defs
import Mathlib.Tactic
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Algebra.Order.Archimedean.Basic

/-!
# `DSSSingularSet`: `IsBackwardDSS.bound_of_singularSet_subset`

One step of `QOU.Transcendental.FluidDynamics.DSSSingularSet`; the overview is in that file.

Archimedean step: T3 IsBackwardDSS.bound_of_singularSet_subset
-/

namespace QOU.FluidDynamics.DSSSingularSet

open Filter Topology Set

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

/-- If no point other than `(T, x₀)` is singular, the scale-critical bound holds. The annulus
`1 ≤ |y|² + (T - t) ≤ L²` is compact and avoids `(T, x₀)`, so `u` is bounded on it, and rescaling
moves every point into it. -/
theorem _root_.QOU.FluidDynamics.IsBackwardDSS.bound_of_singularSet_subset [ProperSpace E] {u : ℝ → E → F} {L T : ℝ}
    {x₀ : E} (h : IsBackwardDSS u L T x₀) (hL : 1 < L)
    (hs : singularSet u T ⊆ {(T, x₀)}) : ScaleCriticalBound u T x₀ := by
  have hL0 : 0 < L := one_pos.trans hL
  set g : ℝ × E → ℝ := fun z => ‖z.2 - x₀‖ ^ 2 + (T - z.1) with hg
  have hcont : Continuous g := by fun_prop
  set K : Set (ℝ × E) := {z | z.1 ≤ T ∧ 1 ≤ g z ∧ g z ≤ L ^ 2} with hK
  have hKc : IsCompact K := by
    apply (isCompact_Icc.prod (isCompact_closedBall x₀ L) :
      IsCompact (Icc (T - L ^ 2) T ×ˢ Metric.closedBall x₀ L)).of_isClosed_subset
    · exact (isClosed_le continuous_fst continuous_const).inter
        ((isClosed_le continuous_const hcont).inter (isClosed_le hcont continuous_const))
    · rintro ⟨t, x⟩ ⟨h1, -, h3⟩
      simp only [hg] at h1 h3
      have := sq_nonneg ‖x - x₀‖
      refine ⟨⟨by simp only; linarith, h1⟩, ?_⟩
      rw [Metric.mem_closedBall, dist_eq_norm]
      exact le_of_sq_le_sq (by linarith) hL0.le
  obtain ⟨M, hM⟩ : ∃ M : ℝ, ∀ z ∈ K, z.1 < T → ‖u z.1 z.2‖ ≤ M := by
    refine hKc.induction_on (p := fun s => ∃ M : ℝ, ∀ z ∈ s, z.1 < T → ‖u z.1 z.2‖ ≤ M)
      ⟨0, by simp⟩ (fun s t hst ⟨M, hM⟩ => ⟨M, fun z hz => hM z (hst hz)⟩) ?_ ?_
    · rintro s t ⟨M, hM⟩ ⟨N, hN⟩
      refine ⟨max M N, ?_⟩
      rintro z (hz | hz) hzT
      · exact (hM z hz hzT).trans (le_max_left _ _)
      · exact (hN z hz hzT).trans (le_max_right _ _)
    · rintro p ⟨hp1, hp2, -⟩
      have hp : p ∉ singularSet u T := by
        intro hp
        have : p = (T, x₀) := hs hp
        subst this
        simp [hg] at hp2
        linarith
      have : ∃ C : ℝ, ∀ᶠ z in 𝓝[{z : ℝ × E | z.1 < T}] p, ‖u z.1 z.2‖ ≤ C := by
        by_contra hcon; exact hp ⟨hp1, hcon⟩
      obtain ⟨C, hC⟩ := this
      rw [eventually_nhdsWithin_iff] at hC
      exact ⟨_, mem_nhdsWithin_of_mem_nhds hC, C, fun z hz hzT => hz hzT⟩
  refine ⟨L ^ 2 * M ^ 2, fun t ht y => ?_⟩
  have hgpos : 0 < ‖y‖ ^ 2 + (T - t) := by have := sub_pos.2 ht; positivity
  obtain ⟨n, hn1, hn2⟩ := exists_mem_Ico_zpow hgpos (one_lt_pow₀ hL two_ne_zero)
  set c := L ^ (-n) with hc
  have hc0 : 0 < c := zpow_pos hL0 _
  have hcn : c ^ 2 * (L ^ 2) ^ n = 1 := by
    rw [hc, ← zpow_natCast (L ^ (-n)), ← zpow_mul, ← zpow_natCast L 2, ← zpow_mul,
      ← zpow_add₀ hL0.ne']
    rw [show -n * ((2 : ℕ) : ℤ) + ((2 : ℕ) : ℤ) * n = 0 by ring, zpow_zero]
  have hcD : IsBackwardDSS u c T x₀ := by
    obtain ⟨m, hm | hm⟩ := (-n).eq_nat_or_neg
    · rw [hc, hm, zpow_natCast]; exact h.pow hL0 m
    · rw [hc, hm, zpow_neg, zpow_natCast]
      exact (h.pow hL0 m).of_mul_eq_one (inv_pos.2 (pow_pos hL0 m))
        (mul_inv_cancel₀ (pow_pos hL0 m).ne')
  have hz := hcD t ht y
  have ht' : T - c ^ 2 * (T - t) < T := by
    have := mul_pos (pow_pos hc0 2) (sub_pos.2 ht); linarith
  have hgz : g (T - c ^ 2 * (T - t), x₀ + c • y) = c ^ 2 * (‖y‖ ^ 2 + (T - t)) := by
    simp only [hg, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg hc0.le]; ring
  have hc2 : 0 < c ^ 2 := pow_pos hc0 2
  have hle : c ^ 2 * (‖y‖ ^ 2 + (T - t)) ≤ L ^ 2 := by
    rw [zpow_add_one₀ (pow_pos hL0 2).ne'] at hn2
    have := mul_le_mul_of_nonneg_left hn2.le hc2.le
    rwa [← mul_assoc, hcn, one_mul] at this
  have hmem : (T - c ^ 2 * (T - t), x₀ + c • y) ∈ K := by
    refine ⟨ht'.le, ?_, ?_⟩
    · rw [hgz, ← hcn]; exact mul_le_mul_of_nonneg_left hn1 hc2.le
    · rw [hgz]; exact hle
  have hb := hM _ hmem ht'
  simp only at hb
  rw [← hz, norm_smul, Real.norm_of_nonneg hc0.le]
  set w := ‖u (T - c ^ 2 * (T - t)) (x₀ + c • y)‖
  have hw : w ^ 2 ≤ M ^ 2 := pow_le_pow_left₀ (norm_nonneg _) hb 2
  calc (‖y‖ ^ 2 + (T - t)) * (c * w) ^ 2 = (c ^ 2 * (‖y‖ ^ 2 + (T - t))) * w ^ 2 := by ring
    _ ≤ L ^ 2 * M ^ 2 := mul_le_mul hle hw (sq_nonneg _) (sq_nonneg _)

end QOU.FluidDynamics.DSSSingularSet
