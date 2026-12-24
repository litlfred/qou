/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.RemovedCrossing.RegularOffN

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `crossesN`

The product extends across the positive real axis.

Archimedean step: T3 `crossesN`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- **The state integral times a finite product crosses the positive real axis**, at every `z`. -/
theorem crossesN [Nonempty ι] {τ₀ : ℂ} (h0 : 0 < τ₀.re) (hi : τ₀.im = 0) {x : LineParam ι} (h : DiffRegular ((x, τ₀) : StateParam ι)) :
    ∃ N, (∀ᶠ q in 𝓝 ((x, τ₀) : StateParam ι), OffTruePolesN N q) ∧ CrossesReal (splitIntegralN (ι := ι) N) τ₀ x := by
  have hs : τ₀ ∈ slitPlane := Or.inl h0
  have hb := basePoint_good (ι := ι) h0
  let X : ℂ → LineParam ι := fun t => x + t • (basePoint ι τ₀ - x)
  have hXc : Continuous X := by fun_prop
  obtain ⟨R1, hR1⟩ := (isCompact_closedBall (0 : ℂ) 2).exists_bound_of_continuousOn (f := fun t => (X t).1) (by fun_prop)
  obtain ⟨R2, hR2⟩ := (isCompact_closedBall (0 : ℂ) 2).exists_bound_of_continuousOn (f := fun t => secondArg ((X t, τ₀) : StateParam ι))
    ((continuous_iff_continuousAt.2 fun t => ContinuousAt.comp (g := (secondArg : StateParam ι → ℂ)) (an_secondArg _).continuousAt (by fun_prop : ContinuousAt (fun t => ((X t, τ₀) : StateParam ι)) t)).continuousOn)
  set R := max R1 R2 + 1
  obtain ⟨N, hN⟩ := cone_bound h0 R
  have near : ∀ t ∈ ball (0 : ℂ) 2, DiffRegular ((X t, τ₀) : StateParam ι) → ∀ᶠ q in 𝓝 ((X t, τ₀) : StateParam ι), OffTruePolesN N q := fun t ht hab =>
    goodN_near hs hab hN (lt_of_le_of_lt (hR1 t (ball_subset_closedBall ht)) (by have := le_max_left R1 R2; simp only [R]; linarith))
      (lt_of_le_of_lt (hR2 t (ball_subset_closedBall ht)) (by have := le_max_right R1 R2; simp only [R]; linarith))
  have contSeries : ∀ (f : StateParam ι → ℂ), (∃ a b : ℂ, ∀ t, f (X t, τ₀) = a + t * b) → ¬ LatCone τ₀ (f (x, τ₀)) → {t | LatCone τ₀ (f (X t, τ₀))}.Countable := by
    rintro f ⟨a, b, hf⟩ hc
    have : {t | LatCone τ₀ (f (X t, τ₀))} = ⋃ m : ℕ, ⋃ n : ℕ, {t | f (X t, τ₀) = m + n * τ₀} := by ext t; simp [LatCone]
    rw [this]
    refine Set.countable_iUnion fun m => Set.countable_iUnion fun n => Set.Subsingleton.countable fun s hs' t ht => ?_
    simp only [mem_setOf_eq, hf] at hs' ht
    have h2 := hf 0
    rw [show X 0 = x by simp [X], zero_mul, add_zero] at h2
    have hb0 : b ≠ 0 := by rintro rfl; exact hc ⟨m, n, by rw [h2, ← hs']; ring⟩
    exact mul_right_cancel₀ hb0 (add_left_cancel (hs'.trans ht.symm))
  have c3 : ∀ i j, _ := fun i j => contSeries (fun p => -(1 + p.2 + p.1.2.1 i - p.1.2.2 j)) ⟨-(1 + τ₀ + x.2.1 i - x.2.2 j),
    -(((basePoint ι τ₀).2.1 i - x.2.1 i) - ((basePoint ι τ₀).2.2 j - x.2.2 j)), fun t => by
      simp only [X, Prod.snd_add, Prod.smul_snd, Prod.snd_sub, Prod.fst_add, Prod.smul_fst, Prod.fst_sub, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring⟩ (h i j)
  have hC : {t | ¬ DiffRegular ((X t, τ₀) : StateParam ι)}.Countable := by
    refine (Set.countable_iUnion fun i => Set.countable_iUnion fun j => c3 i j).mono fun t ht => ?_
    by_contra hcon
    simp only [mem_iUnion, not_exists, mem_setOf_eq] at hcon
    exact ht hcon
  have hpre := (convex_diff_countable isOpen_ball (convex_ball (0 : ℂ) 2) hC).image X hXc.continuousOn
  have X0 : X 0 = x := by simp [X]
  have X1 : X 1 = basePoint ι τ₀ := by simp [X]
  have b0 : (0 : ℂ) ∈ ball (0 : ℂ) 2 := by simp
  have b1 : (1 : ℂ) ∈ ball (0 : ℂ) 2 := by simp
  have base : CrossesReal (splitIntegralN (ι := ι) N) τ₀ (basePoint ι τ₀) := by
    refine crosses_of_ana ((stateIntegral_ana (p := (basePoint ι τ₀, τ₀)) hs hb).mul (.of_analyticAt (an_poleKiller N (slitPlane_ne_zero hs)))) ?_
    filter_upwards [hb.eventually hs] with q hq hi'
    rw [splitIntegralN_eq N hq hi', stateIntegral_of_im hi']
  refine ⟨N, by have := near 0 b0 (by rw [X0]; exact h); rwa [X0] at this, ?_⟩
  refine crosses_of_preconnected hi hpre ?_ (y := basePoint ι τ₀) ⟨1, ⟨b1, ?_⟩, X1⟩ base x ⟨0, ⟨b0, ?_⟩, X0⟩
  · rintro _ ⟨t, ⟨ht1, ht⟩, rfl⟩
    exact regularOffN (near t ht1 (not_not.1 ht))
  · simp only [mem_setOf_eq, not_not]; rw [X1]; exact hb.ab
  · simp only [mem_setOf_eq, not_not]; rw [X0]; exact h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
