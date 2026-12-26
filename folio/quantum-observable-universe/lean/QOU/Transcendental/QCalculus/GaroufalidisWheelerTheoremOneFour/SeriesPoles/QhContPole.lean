/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.SeriesPoles.QhContRel

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `qhCont_pole`

The poles of the continued series in its argument.

Archimedean step: T3 `qhCont_pole`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

variable {ι : Type*} [Fintype ι]

/-- **The poles of the continued series are simple**: the factor `1 - t q^n` removes the pole on `t q^n = 1`. -/
theorem qhCont_pole (n : ℕ) : ∀ {w : SeriesParam ι}, SeriesOK w → w.1 * w.2.2.2 ^ n = 1 →
    ∃ f, MultiAnalytic f w ∧ ∀ᶠ w' in 𝓝 w, ArgOK w' → (1 - w'.1 * w'.2.2.2 ^ n) * qhCont w' = f w' := by
  obtain ⟨a1, a2, a3, a4⟩ := an_coord (ι := ι)
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro w h hn
    have hq := h.2.1
    have hpow : ∀ k : ℕ, 0 < k → w.2.2.2 ^ k ≠ 1 := fun k hk h1 => by
      have := congrArg norm h1
      rw [norm_pow, norm_one] at this
      exact absurd this (pow_lt_one₀ (norm_nonneg _) hq (by omega)).ne
    have hqi : AnalyticAt ℂ (fun w : SeriesParam ι => (w.2.2.2)⁻¹) w := (a2 w).inv h.1
    have pa := fun s => prodPoly_ana (b := fun w : SeriesParam ι => w.2.1) (x := w) (fun i => .of_analyticAt (a3 i w)) s
    have basePoint := fun s => prodPoly_ana (b := fun w : SeriesParam ι => w.2.2.1) (x := w) (fun i => .of_analyticAt (a4 i w)) s
    have hC : MultiAnalytic (fun w : SeriesParam ι => ∑ s ∈ Finset.range (Fintype.card ι + 1), (prodPoly w.2.2.1).coeff s * (w.2.2.2⁻¹) ^ s) w :=
      MultiAnalytic.sum _ fun s _ => (basePoint s).mul (.of_analyticAt (hqi.pow s))
    have hc : ∀ s, MultiAnalytic (fun w : SeriesParam ι => (prodPoly w.2.2.1).coeff (s + 1) * (w.2.2.2⁻¹) ^ (s + 1) - w.1 * (prodPoly w.2.1).coeff (s + 1)) w := fun s =>
      ((basePoint (s + 1)).mul (.of_analyticAt (hqi.pow (s + 1)))).sub ((MultiAnalytic.of_analyticAt (a1 w)).mul (pa (s + 1)))
    have hfac : MultiAnalytic (fun w : SeriesParam ι => 1 - w.1 * w.2.2.2 ^ n) w := (MultiAnalytic.const 1).sub (.of_analyticAt ((a1 w).mul ((a2 w).pow n)))
    have htok : ∀ s, n < s + 1 → ArgOK (shiftParam w (s + 1)) := fun s hs m hm => by
      refine hpow (s + 1 + m - n) (by omega) ?_
      simp only [shiftParam] at hm
      rw [← hm, ← mul_one (w.2.2.2 ^ (s + 1 + m - n)), ← hn, mul_left_comm, ← pow_add, show s + 1 + m - n + n = s + 1 + m by omega, pow_add]; ring
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · refine ⟨_, hC.sub (MultiAnalytic.sum (Finset.range (Fintype.card ι)) fun s _ => (hc s).mul
        ((qhCont_ana (shiftParam_ok h (s + 1)) (htok s (by omega))).comp (φ := fun w : SeriesParam ι => shiftParam w (s + 1)) (an_shiftParam w _) rfl)), ?_⟩
      filter_upwards [h.eventually] with w' h1 h2
      rw [pow_zero, mul_one, qhCont_rel h1 h2]
    · have key : ∀ s, ∃ g, MultiAnalytic g w ∧ ∀ᶠ w' in 𝓝 w, ArgOK w' → (1 - w'.1 * w'.2.2.2 ^ n) * qhCont (shiftParam w' (s + 1)) = g w' := fun s => by
        by_cases hs : s + 1 ≤ n
        · obtain ⟨f, h1, h2⟩ := ih (n - (s + 1)) (by omega) (shiftParam_ok h (s + 1)) (by
            simp only [shiftParam]; rw [mul_right_comm, ← pow_add, show s + 1 + (n - (s + 1)) = n by omega, mul_comm]; exact hn)
          refine ⟨_, h1.comp (φ := fun w : SeriesParam ι => shiftParam w (s + 1)) (an_shiftParam w _) rfl, ?_⟩
          have hct : ContinuousAt (fun w : SeriesParam ι => shiftParam w (s + 1)) w := (an_shiftParam w _).continuousAt
          filter_upwards [hct.eventually h2] with w' h3 h4
          rw [← h3 (h4.sh _)]
          congr 2
          simp only [shiftParam]; rw [mul_right_comm, ← pow_add, show s + 1 + (n - (s + 1)) = n by omega, mul_comm]
        · exact ⟨_, hfac.mul ((qhCont_ana (shiftParam_ok h (s + 1)) (htok s (by omega))).comp (φ := fun w : SeriesParam ι => shiftParam w (s + 1)) (an_shiftParam w _) rfl), .of_forall fun _ _ => rfl⟩
      choose g g1 g2 using key
      have h1 : 1 - w.1 ≠ 0 := sub_ne_zero.2 fun h2 => hpow n hpos (by rw [← h2, one_mul] at hn; exact hn)
      refine ⟨_, ((hfac.mul hC).sub (MultiAnalytic.sum (Finset.range (Fintype.card ι)) fun s _ => (hc s).mul (g1 s))).div ((MultiAnalytic.const 1).sub (.of_analyticAt (a1 w))) h1, ?_⟩
      have hct : ContinuousAt (fun w : SeriesParam ι => 1 - w.1) w := by fun_prop
      filter_upwards [h.eventually, (eventually_all_finset (Finset.range (Fintype.card ι))).2 fun s _ => g2 s, hct.eventually_ne h1] with w' h2 h3 h4 h5
      rw [eq_div_iff h4, mul_assoc, mul_comm (qhCont w'), qhCont_rel h2 h5, mul_sub]
      congr 1
      exact (Finset.mul_sum _ _ _).trans (Finset.sum_congr rfl fun s hs => by rw [mul_left_comm, h3 s hs h5])

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
