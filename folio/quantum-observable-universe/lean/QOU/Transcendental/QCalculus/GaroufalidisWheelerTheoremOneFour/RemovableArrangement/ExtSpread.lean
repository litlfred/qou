/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovableArrangement.ExistsDir

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ext_spread`

Removal of the false poles of a function on a hyperplane arrangement.

Archimedean step: T3 `ext_spread`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E] {K : Type*}

/-- the hyperplane arrangement data of the removal theorem -/
structure Arrangement (Ω : Set E) (l : K → E →L[ℂ] ℂ) (c : K → ℂ) (TruePole : K → Prop) : Prop where
  open' : IsOpen Ω
  fin : ∀ x ∈ Ω, {k | l k x = c k}.Finite
  loc : ∀ x ∈ Ω, ∀ᶠ p in 𝓝 x, ∀ k, l k p = c k → l k x = c k
  ne : ∀ k, ¬ TruePole k → l k ≠ 0
  np : ∀ x ∈ Ω, ∀ k k', l k x = c k → l k' x = c k' → ¬ TruePole k → ¬ TruePole k' → k ≠ k' → ∀ a : ℂ, l k ≠ a • l k'

variable {S : E → ℂ} {l : K → E →L[ℂ] ℂ} {c : K → ℂ} {TruePole : K → Prop} {Ω : Set E}

/-- along one hyperplane, off all the others, extendability spreads -/
theorem ext_spread [Countable K] (integrand : Arrangement Ω l c TruePole) (hS : ∀ p ∈ Ω, p ∉ planeUnion l c → MultiAnalytic S p) {k : K} (hk : ¬ TruePole k) {x y : E}
    (hx : l k x = c k) (hx' : ∀ k', l k' x = c k' → k' = k) (hy : l k y = c k) (hy' : ∀ k', l k' y = c k' → k' = k)
    (hE : ExtendsAt S (planeUnion l c) y) (hline : ∀ t : ℂ, x + t • (y - x) ∈ Ω) : ExtendsAt S (planeUnion l c) x := by
  let H : ℂ → E := fun t => x + t • (y - x)
  have hHc : Continuous H := by fun_prop
  have hH : ∀ k' t, l k' (H t) = l k' x + t * (l k' y - l k' x) := fun k' t => by simp only [H, map_add, map_smul, map_sub, smul_eq_mul]
  have hHk : ∀ t, l k (H t) = c k := fun t => by rw [hH, hx, hy]; ring
  set U : Set ℂ := {t | ∀ k', l k' (H t) = c k' → k' = k} with hU
  have hUp : IsPreconnected U := by
    have h1 : Uᶜ = ⋃ k' ∈ {k' | k' ≠ k}, {t : ℂ | l k' (H t) = c k'} := by
      ext t; simp [hU, and_comm]
    have h2 : Uᶜ.Countable := by
      rw [h1]
      refine (Set.to_countable _).biUnion fun k' hk' => Set.Subsingleton.countable fun a ha b hb => ?_
      simp only [mem_setOf_eq, hH] at ha hb
      have hne : l k' y - l k' x ≠ 0 := fun h0 => hk' (hx' k' (by rw [h0, mul_zero, add_zero] at ha; exact ha))
      exact mul_right_cancel₀ hne (add_left_cancel (ha.trans hb.symm))
    rw [← compl_compl U]
    exact (h2.isConnected_compl_of_one_lt_rank (by simp [Complex.rank_real_complex])).isPreconnected
  suffices hsub : U ⊆ {t | ExtendsAt S (planeUnion l c) (H t)} by
    have := hsub (show (0:ℂ) ∈ U by simpa [hU, H] using hx')
    simpa [H] using this
  refine hUp.subset_of_closure_inter_subset ?_ ⟨1, by simpa [hU, H] using hy', by simpa [H] using hE⟩ ?_
  · exact isOpen_iff_mem_nhds.2 fun t ht => hHc.continuousAt.eventually ht.eventually
  · rintro t ⟨htc, htU⟩
    refine ext_closure (k₀ := k) (hHk t) (integrand.ne k hk) ?_ ?_ ?_
    · filter_upwards [integrand.loc _ (hline t)] with p hp k' hk' using htU k' (hp k' hk')
    · filter_upwards [integrand.open'.mem_nhds (hline t)] with p hp hb using hS p hp hb
    · exact hHc.continuousAt.frequently ((mem_closure_iff_frequently.1 htc).mono fun s hs => ⟨hHk s, hs⟩)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
