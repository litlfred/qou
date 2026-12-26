/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarMeromorphic.MeroOf

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateIntegral_mero`

The state integral is meromorphic in `z`, also at real `τ`.

Archimedean step: T3 `stateIntegral_mero`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- **The scalar function is meromorphic in `z`**, for every `τ` in the slit plane. -/
theorem stateIntegral_mero [Nonempty ι] {x : LineParam ι} {τ₀ : ℂ} (hs : τ₀ ∈ slitPlane) (h : DiffRegular ((x, τ₀) : StateParam ι)) :
    MeromorphicAt (fun ζ => stateIntegral (((ζ, x.2), τ₀) : StateParam ι)) x.1 := by
  have hτ := slitPlane_ne_zero hs
  have hline : AnalyticAt ℂ (fun ζ : ℂ => (((ζ, x.2), τ₀) : StateParam ι)) x.1 := (analyticAt_id.prod analyticAt_const).prod analyticAt_const
  have hPF : ∀ N, AnalyticAt ℂ (fun ζ : ℂ => poleKiller N (((ζ, x.2), τ₀) : StateParam ι)) x.1 := fun N => AnalyticAt.comp_of_eq (an_poleKiller N (p := (x, τ₀)) hτ) hline rfl
  by_cases hi : τ₀.im = 0
  · have h0 : 0 < τ₀.re := by
      rcases hs with h1 | h1
      · exact h1
      · exact absurd hi h1
    obtain ⟨N, hN, g, ρ, hρ, d, hd, M, hg⟩ := crossesN h0 hi h
    rw [nhds_prod_eq] at hN
    obtain ⟨pa, ha, pb', hb, hab⟩ := Filter.eventually_prod_iff.1 hN
    obtain ⟨R, hR, hR'⟩ := Metric.eventually_nhds_iff_ball.1 ha
    obtain ⟨d', hd0, hd'⟩ := Metric.eventually_nhds_iff_ball.1 hb
    set r := min ρ R
    have hr : 0 < r := lt_min hρ hR
    set δ := min d (d' / 2)
    have hδ : 0 < δ := lt_min hd (by positivity)
    have hgood : ∀ y ∈ ball x r, ∀ τ ∈ closedBall τ₀ δ, OffTruePolesN N ((y, τ) : StateParam ι) := fun y hy τ hτ =>
      hab (hR' y (ball_subset_ball (min_le_right _ _) hy)) (hd' τ (closedBall_subset_ball (by have := min_le_right d (d' / 2); linarith) hτ))
    have hg' : ∀ y ∈ ball x r, IsBoundedExt (splitIntegralN N) g τ₀ δ M y := fun y hy => (hg y (ball_subset_ball (min_le_left _ _) hy)).mono hδ (min_le_left _ _)
    let X : ℂ → LineParam ι := fun s => (s, x.2)
    have hX : ∀ᶠ s in 𝓝 x.1, X s ∈ ball x r := (by fun_prop : ContinuousAt X x.1).eventually (isOpen_ball.mem_nhds (show X x.1 ∈ ball x r from mem_ball_self hr))
    have hF : AnalyticAt ℂ (fun s => g (X s) τ₀) x.1 := by
      rw [analyticAt_iff_eventually_differentiableAt]
      filter_upwards [hX.eventually_nhds] with s₀ hs₀
      refine IsBoundedExt.differentiableAt (E := LineParam ι) (X := X) (T := fun _ => τ₀) hi hδ ?_ (hs₀.mono fun s hs => hg' _ hs) (.of_forall fun s => differentiableAt_const _) (mem_ball_self hδ)
      filter_upwards [hs₀] with s h2 τ hτ hi'
      exact ((splitIntegralN_ana (hgood _ h2 τ hτ) hi').along (u := fun s => ((X s, τ) : StateParam ι)) ((analyticAt_id.prod analyticAt_const).prod analyticAt_const) rfl).differentiableAt
    refine mero_of hF (hPF N) ?_
    filter_upwards [poleKiller_near N x hτ x.1, good_near hs h x.1, hX.filter_mono nhdsWithin_le_nhds] with ζ h1 h2 h3
    refine ⟨h1, ?_⟩
    have integrand := ((stateIntegral_ana hs h2).mul (.of_analyticAt (an_poleKiller N hτ))).continuousAt
    haveI : (𝓝[{τ | τ.im ≠ 0}] τ₀).NeBot := nonreal_neBot τ₀
    have hcont : ContinuousAt (g (X ζ)) τ₀ := ((hg' _ h3).1.1.differentiableAt (isOpen_ball.mem_nhds (mem_ball_self hδ))).continuousAt
    have c1 : ContinuousAt (fun τ => stateIntegral ((X ζ, τ) : StateParam ι) * poleKiller N ((X ζ, τ) : StateParam ι)) τ₀ :=
      ContinuousAt.comp (g := fun p : StateParam ι => stateIntegral p * poleKiller N p) (f := fun τ => ((X ζ, τ) : StateParam ι)) integrand (by fun_prop)
    refine tendsto_nhds_unique (l := 𝓝[{τ | τ.im ≠ 0}] τ₀) (c1.tendsto.mono_left nhdsWithin_le_nhds) ((hcont.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_)
    have c2 : ContinuousAt (fun τ => ((X ζ, τ) : StateParam ι)) τ₀ := by fun_prop
    filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (isOpen_ball.mem_nhds (mem_ball_self (x := τ₀) hδ)),
      (c2.eventually (h2.eventually hs)).filter_mono nhdsWithin_le_nhds] with σ h4 h5 h6
    rw [(hg' _ h3).2.2 σ (ball_subset_closedBall h5) h4, stateIntegral_of_im (show ((X ζ, σ) : StateParam ι).2.im ≠ 0 from h4)]
    exact splitIntegralN_eq N h6 h4
  · obtain ⟨N, hN⟩ : ∃ N, OffTruePolesN N ((x, τ₀) : StateParam ι) := by
      have key : ∀ y : ℂ, ∃ N, ∀ m n : ℕ, y = m + n * τ₀ → m ≤ N ∧ n ≤ N := fun y => by
        by_cases hy : ∃ m n : ℕ, y = m + n * τ₀
        · obtain ⟨m, n, rfl⟩ := hy
          refine ⟨max m n, fun m' n' h' => ?_⟩
          obtain ⟨h1, h2⟩ := lattice_unique hi (m := m) (n := n) (m' := m') (n' := n') (by exact_mod_cast h')
          exact ⟨by have := le_max_left m n; omega, by have := le_max_right m n; omega⟩
        · exact ⟨0, fun m n h' => absurd ⟨m, n, h'⟩ hy⟩
      obtain ⟨N1, h1⟩ := key (-x.1)
      obtain ⟨N2, h2⟩ := key (secondArg ((x, τ₀) : StateParam ι))
      exact ⟨max N1 N2, fun m n hm => ⟨(h1 m n hm).1.trans (le_max_left _ _), (h1 m n hm).2.trans (le_max_left _ _)⟩,
        fun m n hm => ⟨(h2 m n hm).1.trans (le_max_right _ _), (h2 m n hm).2.trans (le_max_right _ _)⟩, h⟩
    refine mero_of ((splitIntegralN_ana hN hi).along hline rfl) (hPF N) ?_
    filter_upwards [poleKiller_near N x hτ x.1, good_near hs h x.1] with ζ h1 h2
    exact ⟨h1, by rw [stateIntegral_of_im (show (((ζ, x.2), τ₀) : StateParam ι).2.im ≠ 0 from hi)]; exact (splitIntegralN_eq N h2 hi).symm⟩

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
