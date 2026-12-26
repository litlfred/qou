import QOU.Transcendental.Confinement.HeatBathDecay
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Topology.MetricSpace.Cauchy

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The infinite-volume limit

In the setting of `HeatBathDecay.tilt_decay`, the mean `⟨F⟩_Λ` of an observable that depends on
finitely many links converges as the finite set `Λ` of plaquettes grows to the whole lattice
(`infinite_volume_limit`). The limit is along all finite sets ordered by inclusion, so it does not
depend on the order in which the plaquettes are added. If `Λ` contains every plaquette within `n`
steps of the links of `F`, then `⟨F⟩_Λ` is within `#S₀ D α ^ n / (1 - α)` of the limit.

Archimedean step: T3 `infinite_volume_limit`
-/

namespace QOU.Transcendental.Confinement.HeatBath

open Finset Filter Topology InfluenceComparison
open QOU.Transcendental.Confinement.CompactGaugeHaarModel

variable {E P G : Type*} [DecidableEq E] [DecidableEq P] [Group G] [TopologicalSpace G]
  [IsTopologicalGroup G] [CompactSpace G]

/-- **Local observables have an infinite-volume limit, with a geometric rate.** -/
theorem infinite_volume_limit (M : LinkAverage E G) {edges : P → Finset E} {star : E → Finset P}
    (hstar : ∀ k p, k ∈ edges p → p ∈ star k) {m s : ℕ} (hm : ∀ k, (star k).card ≤ m)
    (hs : ∀ p, (edges p).card ≤ s + 1) {hol : P → (E → G) → G}
    (hhol : ∀ p U U', (∀ j ∈ edges p, U j = U' j) → hol p U = hol p U') {f : G → ℝ} {r : ℝ}
    (hf : ∀ a, 0 < f a) (hr0 : 0 < r) (hr1 : r ≤ 1) (hr : ∀ a b, r * f a ≤ f b)
    (hα : (1 - r) / (1 + r) * (m * s) < 1) {w : P → C(E → G, ℝ)}
    (hw : ∀ p U, w p U = f (hol p U)) {F : C(E → G, ℝ)} {S₀ : Finset E} {D : ℝ} (hD : 0 ≤ D)
    (hF0 : ∀ U U', (∀ j ∈ S₀, U j = U' j) → F U = F U')
    (hF : ∀ k U U', (∀ j, j ≠ k → U j = U' j) → |F U - F U'| ≤ D) :
    ∃ L, Tendsto (fun Λ : Finset P => M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p))
        atTop (𝓝 L) ∧
      ∀ n Λ, (grow star edges S₀ n).biUnion star ⊆ Λ →
        |M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p) - L| ≤
          S₀.card * D * (((1 - r) / (1 + r) * (m * s)) ^ n / (1 - (1 - r) / (1 + r) * (m * s))) := by
  have key : ∀ (n : ℕ) (Λ Λ' : Finset P), (grow star edges S₀ n).biUnion star ⊆ Λ → Λ ⊆ Λ' →
      |M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p) -
        M.I.mean ((∏ p ∈ Λ', w p) * F) / M.I.mean (∏ p ∈ Λ', w p)| ≤
      S₀.card * D * (((1 - r) / (1 + r) * (m * s)) ^ n / (1 - (1 - r) / (1 + r) * (m * s))) := by
    intro n Λ Λ' hΛ hΛ'
    have prodv : ∀ U, (∏ p ∈ Λ' \ Λ, w p) U = ∏ p ∈ Λ' \ Λ, f (hol p U) := fun U => by
      rw [ContinuousMap.coe_prod, Finset.prod_apply]; exact prod_congr rfl fun p _ => hw p U
    have h := tilt_decay M hstar hm hs hhol hf hr0 hr1 hr hα hw hD hF0 hF n Λ
      (H := ∏ p ∈ Λ' \ Λ, w p) (fun U => by rw [prodv]; exact prod_pos fun p _ => hf _)
      fun l hl U U' hU => by
        rw [prodv, prodv]
        refine prod_congr rfl fun p hp => ?_
        rw [hhol p U U' fun j hj => hU j fun e => ?_]
        subst e
        exact (mem_sdiff.1 hp).2 (hΛ (mem_biUnion.2 ⟨j, hl, hstar j p hj⟩))
    rwa [mul_comm (∏ p ∈ Λ, w p) (∏ p ∈ Λ' \ Λ, w p), prod_sdiff hΛ'] at h
  set α := (1 - r) / (1 + r) * (m * s) with hαdef
  have hα0 : 0 ≤ α := mul_nonneg (div_nonneg (by linarith) (by linarith)) (by positivity)
  set u : Finset P → ℝ := fun Λ => M.I.mean ((∏ p ∈ Λ, w p) * F) / M.I.mean (∏ p ∈ Λ, w p)
  have hlim : Tendsto (fun n : ℕ => S₀.card * D * (α ^ n / (1 - α))) atTop (𝓝 0) := by
    have := ((tendsto_pow_atTop_nhds_zero_of_lt_one hα0 hα).div_const (1 - α)).const_mul
      (S₀.card * D)
    simpa using this
  have hc : CauchySeq u := Metric.cauchySeq_iff'.2 fun ε hε => by
    obtain ⟨n, hn⟩ := (hlim.eventually (gt_mem_nhds hε)).exists
    refine ⟨(grow star edges S₀ n).biUnion star, fun Λ hΛ => ?_⟩
    rw [dist_comm, Real.dist_eq]
    exact (key n _ Λ subset_rfl hΛ).trans_lt hn
  obtain ⟨L, hL⟩ := cauchySeq_tendsto_of_complete hc
  refine ⟨L, hL, fun n Λ hΛ => ?_⟩
  exact le_of_tendsto ((tendsto_const_nhds.sub hL).abs)
    ((eventually_ge_atTop Λ).mono fun Λ' h => key n Λ Λ' hΛ h)

end QOU.Transcendental.Confinement.HeatBath
