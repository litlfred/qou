/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.CurveKnot.RegularLoop

/-!
# Far points of a regular closed curve are uniformly apart

`IsRegularLoop.exists_far`: for `δ ∈ (0, 1]` there is `η > 0` with `η ≤ ‖γ t - γ s‖` whenever
`t - s` lies between `δ/4` and `1 - δ/4`. On the compact set of such pairs with `s ∈ [0, 1]` the
distance is positive, by injectivity on `[0, 1)` and periodicity, and attains its minimum; a shift
by `⌊s⌋` reduces every pair to that set.

Archimedean step: T3 IsRegularLoop.exists_far

No `sorry`, no axiom, no empirical input.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set Function

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

namespace IsRegularLoop

variable {γ : ℝ → E}

/-- **Far points of a regular closed curve are uniformly apart.** -/
theorem exists_far (hγ : IsRegularLoop γ) {δ : ℝ} (hδ : 0 < δ) (hδ1 : δ ≤ 1) :
    ∃ η, 0 < η ∧ ∀ s t, δ / 4 ≤ t - s → t - s ≤ 1 - δ / 4 → η ≤ ‖γ t - γ s‖ := by
  -- points less than one period apart, but not equal, are distinct
  have hne : ∀ {s t : ℝ}, s < t → t < s + 1 → γ s ≠ γ t := fun {s t} hst ht e => by
    have es : γ s = γ (Int.fract s) := by
      rw [Int.fract, ← hγ.periodic.sub_int_mul_eq ⌊s⌋, mul_one]
    have et : γ t = γ (Int.fract t) := by
      rw [Int.fract, ← hγ.periodic.sub_int_mul_eq ⌊t⌋, mul_one]
    rw [es, et] at e
    have := hγ.injOn ⟨Int.fract_nonneg s, Int.fract_lt_one s⟩
      ⟨Int.fract_nonneg t, Int.fract_lt_one t⟩ e
    rw [Int.fract, Int.fract, sub_eq_sub_iff_sub_eq_sub] at this
    have h0 : (0 : ℝ) < (⌊t⌋ : ℝ) - ⌊s⌋ := by linarith
    have h1 : (⌊t⌋ : ℝ) - ⌊s⌋ < 1 := by linarith
    have h0' : (0 : ℤ) < ⌊t⌋ - ⌊s⌋ := by exact_mod_cast h0
    have h1' : ⌊t⌋ - ⌊s⌋ < (1 : ℤ) := by exact_mod_cast h1
    omega
  set C : Set (ℝ × ℝ) := (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 2) ∩
    {p | δ / 4 ≤ p.2 - p.1 ∧ p.2 - p.1 ≤ 1 - δ / 4}
  have hC : IsCompact C := (isCompact_Icc.prod isCompact_Icc).inter_right
    ((isClosed_le continuous_const (continuous_snd.sub continuous_fst)).inter
      (isClosed_le (continuous_snd.sub continuous_fst) continuous_const))
  have hCne : C.Nonempty := ⟨(0, δ / 4), ⟨⟨⟨le_rfl, zero_le_one⟩, ⟨by positivity, by linarith⟩⟩,
    by simp, by simp; linarith⟩⟩
  have hcont : Continuous fun p : ℝ × ℝ => ‖γ p.2 - γ p.1‖ :=
    ((hγ.differentiable.continuous.comp continuous_snd).sub
      (hγ.differentiable.continuous.comp continuous_fst)).norm
  obtain ⟨p₀, hp₀, hmin⟩ := hC.exists_isMinOn hCne hcont.continuousOn
  refine ⟨‖γ p₀.2 - γ p₀.1‖, ?_, fun s t h1 h2 => ?_⟩
  · obtain ⟨-, hd1, hd2⟩ := hp₀
    exact norm_pos_iff.mpr (sub_ne_zero.mpr (hne (s := p₀.1) (t := p₀.2)
      (by linarith) (by linarith)).symm)
  · set k : ℤ := ⌊s⌋
    have hs : γ s = γ (s - k * 1) := (hγ.periodic.sub_int_mul_eq k).symm
    have ht : γ t = γ (t - k * 1) := (hγ.periodic.sub_int_mul_eq k).symm
    have hk1 := Int.floor_le s; have hk2 := Int.lt_floor_add_one s
    rw [hs, ht, mul_one]
    refine hmin (a := (s - k, t - k)) ⟨⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩,
      by simp only [mem_setOf_eq]; constructor <;> linarith⟩

end IsRegularLoop

end QOU.MathlibExt.PL
