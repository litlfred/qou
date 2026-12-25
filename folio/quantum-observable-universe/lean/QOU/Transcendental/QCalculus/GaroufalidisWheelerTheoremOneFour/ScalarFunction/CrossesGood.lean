/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BaseCrossing.BaseCrosses

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `crosses_good`

The state integral as an analytic function of all parameters, for `τ` off the negative real axis.

Archimedean step: T3 `crosses_good`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- **The state integral crosses the positive real axis** at every parameter off the true poles. -/
theorem crosses_good [Nonempty ι] {τ₀ : ℂ} (h0 : 0 < τ₀.re) (hi : τ₀.im = 0) {x : LineParam ι} (h : OffTruePoles ((x, τ₀) : StateParam ι)) :
    CrossesReal (splitIntegral (ι := ι)) τ₀ x := by
  have hs : τ₀ ∈ slitPlane := Or.inl h0
  have hb := basePoint_good (ι := ι) h0
  let X : ℂ → LineParam ι := fun t => x + t • (basePoint ι τ₀ - x)
  have hXc : Continuous X := by fun_prop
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
  have c1 := contSeries (fun p => -p.1.1) ⟨-x.1, -((basePoint ι τ₀).1 - x.1), fun t => by simp only [X, Prod.fst_add, Prod.smul_fst, Prod.fst_sub, smul_eq_mul]; ring⟩ h.z
  have c2 := contSeries (fun p => p.1.1 + ∑ i, (p.1.2.1 i - p.1.2.2 i)) ⟨x.1 + ∑ i, (x.2.1 i - x.2.2 i),
    ((basePoint ι τ₀).1 - x.1) + ∑ i, (((basePoint ι τ₀).2.1 i - x.2.1 i) - ((basePoint ι τ₀).2.2 i - x.2.2 i)), fun t => by
      simp only [X, Prod.fst_add, Prod.smul_fst, Prod.fst_sub, Prod.snd_add, Prod.smul_snd, Prod.snd_sub, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
      rw [mul_add, Finset.mul_sum, add_add_add_comm, ← Finset.sum_add_distrib]
      congr 1; exact Finset.sum_congr rfl fun _ _ => by ring⟩ h.w
  have c3 : ∀ i j, _ := fun i j => contSeries (fun p => -(1 + p.2 + p.1.2.1 i - p.1.2.2 j)) ⟨-(1 + τ₀ + x.2.1 i - x.2.2 j),
    -(((basePoint ι τ₀).2.1 i - x.2.1 i) - ((basePoint ι τ₀).2.2 j - x.2.2 j)), fun t => by
      simp only [X, Prod.snd_add, Prod.smul_snd, Prod.snd_sub, Prod.fst_add, Prod.smul_fst, Prod.fst_sub, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]; ring⟩ (h.ab i j)
  have hC : {t | ¬ OffTruePoles ((X t, τ₀) : StateParam ι)}.Countable := by
    refine ((c1.union c2).union (Set.countable_iUnion fun i => Set.countable_iUnion fun j => c3 i j)).mono fun t ht => ?_
    by_contra hcon
    simp only [mem_union, mem_iUnion, not_or, not_exists, mem_setOf_eq] at hcon
    exact ht ⟨hcon.1.1, hcon.1.2, hcon.2⟩
  have hpre := (isPreconnected_compl_countable hC).image X hXc.continuousOn
  refine crosses_of_preconnected hi hpre ?_ (y := basePoint ι τ₀) ⟨1, ?_, by simp [X]⟩ (base_crosses h0 hi) x ⟨0, ?_, by simp [X]⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact regularOff hs (not_not.1 ht)
  · simp only [mem_compl_iff, mem_setOf_eq, not_not]; simpa [X] using hb
  · simp only [mem_compl_iff, mem_setOf_eq, not_not]; simpa [X] using h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
