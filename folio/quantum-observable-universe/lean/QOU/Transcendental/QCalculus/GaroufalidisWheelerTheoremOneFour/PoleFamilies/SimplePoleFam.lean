/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.PoleFamilies.EvShift
import QOU.Transcendental.QCalculus.GaroufalidisWheelerFigureEightModular.ThetaInversion

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `SimplePole_fam`

The poles of the integrand, for generic lower parameters.

Archimedean step: T3 `SimplePole_fam`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- The integrand has a simple pole at each point of the `j`-th family, with a product formula for the residue. -/
theorem SimplePole_fam [DecidableEq ι] {z τ : ℂ} {A B : ι → ℂ} (h : 0 < τ.im) (hB : GenericLower B τ) (j : ι) (hA' : ∀ i, 0 < latLevel τ (polePoint B τ j + A i)) (k m : ℕ) :
    SimplePole (integrand z A B τ) (polePoint B τ j + k * τ + m) (poleResidue z A B τ j * (∏ l ∈ Finset.range k, stepTau z A B τ j l) * ∏ l ∈ Finset.range m, stepOne z A B τ j l) := by
  have hi := h.ne'
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at hi
  have hlv : ∀ (a : ℂ), (∀ i, 0 < latLevel τ (a + A i)) → ∀ᶠ y in 𝓝[≠] a, ∀ i, 0 < latLevel τ (y + A i) := fun a ha =>
    eventually_all.2 fun i => (((continuous_latLevel τ).comp (continuous_id.add continuous_const)).continuousAt.eventually
      (lt_mem_nhds (ha i))).filter_mono nhdsWithin_le_nhds
  have hle : ∀ (k m : ℕ) i, 0 < latLevel τ (polePoint B τ j + k * τ + m + A i) := fun k m i => by
    rw [show polePoint B τ j + k * τ + m + A i = polePoint B τ j + A i + k * τ + m by ring, latLevel_add, latLevel_add _ _ (k * τ), latLevel_nat, latLevel_nat_mul, latLevel_tau hi]
    have := hA' i; positivity
  induction m with
  | zero =>
    induction k with
    | zero => simpa using SimplePole_base hi hB j hA'
    | succ k ih =>
      simp only [Nat.cast_zero, add_zero, Finset.range_zero, Finset.prod_empty, mul_one] at ih ⊢
      have hne : ∀ i, e (polePoint B τ j + k * τ + B i) ≠ 1 := fun i => by
        rw [add_right_comm]; exact polePoint_e hi hB i j k
      have han : ∀ x : ℂ, AnalyticAt ℂ (fun y => 1 - e (y + x)) (polePoint B τ j + k * τ) := fun x =>
        analyticAt_const.sub ((analyticAt_e _).comp_of_eq (analyticAt_id.add analyticAt_const) rfl)
      have := ih.step (v := τ) (G := fun y => e z * ∏ i, (1 - e (y + A i)) / (1 - e (y + B i)))
        (analyticAt_const.mul (Finset.analyticAt_fun_prod _ fun i _ => (han _).div (han _) (sub_ne_zero.2 (hne i).symm))) (by
          filter_upwards [hlv _ fun i => by simpa using hle k 0 i, eventually_all.2 fun i => ev_shift hi (polePoint B τ j + k * τ) (B i - 1),
            eventually_all.2 fun i => ((han (B i)).continuousAt.eventually_ne (sub_ne_zero.2 (hne i).symm)).filter_mono nhdsWithin_le_nhds]
            with y h1 h2 h3
          exact integrand_add_tau hi h1 (fun i => by rw [add_sub_assoc]; exact h2 i) fun i => (sub_ne_zero.1 (h3 i)).symm)
      rw [Finset.prod_range_succ]
      convert this using 1
      · push_cast; ring
      · unfold stepTau; simp only [add_right_comm _ (k * τ)]; ring
  | succ m ih =>
    have hred : ∀ x : ℂ, e ((polePoint B τ j + k * τ + m + x) / τ) = e ((polePoint B τ j + x + m) / τ) := fun x => by
      rw [show (polePoint B τ j + k * τ + m + x) / τ = (polePoint B τ j + x + m) / τ + k by field_simp; ring, e_add_nat]
    have hne : ∀ i, e ((polePoint B τ j + k * τ + m + B i) / τ) ≠ 1 := fun i => by rw [hred]; exact polePoint_e' hi hB i j m
    have han : ∀ x : ℂ, AnalyticAt ℂ (fun y => 1 - e ((y + x) / τ)) (polePoint B τ j + k * τ + m) := fun x =>
      analyticAt_const.sub ((analyticAt_e _).comp_of_eq ((analyticAt_id.add analyticAt_const).div analyticAt_const hτ0) rfl)
    have := ih.step (v := 1) (G := fun y => e (z / τ) * ∏ i, (1 - e ((y + A i) / τ)) / (1 - e ((y + B i) / τ)))
      (analyticAt_const.mul (Finset.analyticAt_fun_prod _ fun i _ => (han _).div (han _) (sub_ne_zero.2 (hne i).symm))) (by
        filter_upwards [hlv _ (hle k m), eventually_all.2 fun i => ev_shift hi (polePoint B τ j + k * τ + m) (B i - τ),
          eventually_all.2 fun i => ((han (B i)).continuousAt.eventually_ne (sub_ne_zero.2 (hne i).symm)).filter_mono nhdsWithin_le_nhds]
          with y h1 h2 h3
        exact integrand_add_one hi h1 (fun i => by rw [add_sub_assoc]; exact h2 i) fun i => (sub_ne_zero.1 (h3 i)).symm)
    rw [Finset.prod_range_succ]
    convert this using 1
    · push_cast; ring
    · simp only [hred]; unfold stepOne; ring

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
