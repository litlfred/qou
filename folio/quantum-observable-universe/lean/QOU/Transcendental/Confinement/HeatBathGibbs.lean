import QOU.Transcendental.Confinement.HeatBathState
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Analysis.SpecificLimits.Basic

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# There is only one infinite-volume state

A state on the infinite lattice is a Gibbs state (`IsGibbs`) if it is balanced at every link `l`,
for the weight of the plaquettes around `l`. These are the equilibrium equations of Dobrushin,
Lanford and Ruelle, one link at a time. They do not mention a boundary condition.

In the setting of `HeatBathState.state_decay`, every Gibbs state agrees with the limit of the
finite-volume means on observables that depend on finitely many links (`gibbs_unique`). So two
Gibbs states agree on these observables.

Archimedean step: T3 `gibbs_unique`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset Filter Topology LocalWeightRatio InfluenceComparison
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- A state that is balanced at every link, for the weight of the plaquettes around it. -/
def State.IsGibbs (ν : State E G) (M : LinkAverage E G) (star : E → Finset P)
    (w : P → C(E → G, ℝ)) : Prop :=
  ∀ l, ν.Balanced M (∏ p ∈ star l, w p) l

/-- **Every Gibbs state is the limit of the finite-volume means.** -/
theorem gibbs_unique (M : LinkAverage E G) {edges : P → Finset E} {star : E → Finset P}
    (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m s : ℕ} (hm : ∀ k, (star k).card ≤ m)
    (hs : ∀ p, (edges p).card ≤ s + 1) {hol : P → (E → G) → G}
    (hhol : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → hol p U = hol p U') {f : G → ℝ} {r : ℝ}
    (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * s) < 1) {w : P → C(E → G, ℝ)}
    (hw : ∀ p U, w p U = f (hol p U)) {F : C(E → G, ℝ)} {S₀ : Finset E} {D : ℝ} (hD : 0 ≤ D)
    (hF0 : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U')
    (hF : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ D)
    (ν : State E G) (hν : ν.IsGibbs M star w) :
    Tendsto (fun Λ : Finset P => M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p))
      atTop (𝓝 (ν.φ F)) := by
  have prodv : ∀ (A : Finset P) U, (∏ p ∈ A, w p) U = ∏ p ∈ A, f (hol p U) := fun A U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply]; exact prod_congr rfl fun p _ => hw p U
  -- balanced for the plaquettes at `l` implies balanced for every larger set
  have bal : ∀ l (Λ : Finset P), star l ⊆ Λ → ν.Balanced M (∏ p ∈ Λ, w p) l := by
    intro l Λ hΛ K K' hK
    refine hν l K K' fun U => ?_
    set H : C(E → G, ℝ) := ∏ p ∈ Λ \ star l, w p with hH
    have hH0 : 0 < H U := by rw [prodv]; exact prod_pos fun p _ => hf _
    have pull : ∀ Y : C(E → G, ℝ), M.m (slice l U (H * Y)) = H U * M.m (slice l U Y) := fun Y => by
      rw [← M.m_smul]
      congr 1
      ext g
      change H (upd l g U) * Y (upd l g U) = H U * Y (upd l g U)
      congr 1
      rw [prodv, prodv]
      refine prod_congr rfl fun p hp => ?_
      rw [hhol p _ U fun j hj => upd_ne (fun e => ?_) g U]
      subst e
      exact (mem_sdiff.1 hp).2 (hstar j p hj)
    have h := hK U
    rw [← prod_sdiff hΛ, mul_assoc, pull, pull, mul_left_comm] at h
    exact mul_left_cancel₀ hH0.ne' h
  set α := (1 - r) / (1 + r) * (m * s) with hαdef
  have hα0 : 0 ≤ α := mul_nonneg (div_nonneg (by linarith) (by linarith)) (by positivity)
  have hlim : Tendsto (fun n : ℕ => S₀.card * D * (α ^ n / (1 - α))) atTop (𝓝 0) := by
    have := ((tendsto_pow_atTop_nhds_zero_of_lt_one hα0 hα).div_const (1 - α)).const_mul
      (S₀.card * D)
    simpa using this
  refine Metric.tendsto_atTop.2 fun ε hε => ?_
  obtain ⟨n, hn⟩ := (hlim.eventually (gt_mem_nhds hε)).exists
  refine ⟨(grow star edges S₀ n).biUnion star, fun Λ hΛ => ?_⟩
  rw [Real.dist_eq]
  exact (state_decay M hstar hm hs hhol hf hr0 hr1 hr hα hw hD hF0 hF n Λ ν fun l hl =>
    bal l Λ ((subset_biUnion_of_mem star hl).trans hΛ)).trans_lt hn

end QOU.Transcendental.Confinement.HeatBath
