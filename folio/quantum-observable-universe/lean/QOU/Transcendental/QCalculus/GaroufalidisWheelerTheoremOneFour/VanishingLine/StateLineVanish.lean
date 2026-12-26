/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.Levels.StepsOne

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateLine_vanish`

The state integral vanishes along a line above all poles.

Archimedean step: T3 `stateLine_vanish`
-/

open Complex Metric Set Filter Topology Complex.Faddeev MeasureTheory

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

local notation "e" => QOU.QCalculus.GaroufalidisWheelerSlash.e

open QOU.QCalculus.GaroufalidisWheelerSlash (e_add e_ne_zero e_int e_one)

variable {ι : Type*} [Fintype ι]

/-- The state integral along the shifted line tends to `0`. -/
theorem stateLine_vanish {z τ c : ℂ} {A B : ι → ℂ} (h : GenericLine A B τ c) (hdec : Admissible z A B τ (c, τ - 1))
    (h1 : 0 < z.im) (h2 : 0 < ((z + ∑ i, (A i - B i)) / τ).im) :
    Tendsto (fun M : ℕ => stateLine (c + M) (τ - 1) z A B τ) atTop (𝓝 0) := by
  obtain ⟨δ, hδ, C, hC⟩ := hdec
  replace hC := fun s => (hC.self_of_nhds s).2
  simp only at hC
  obtain ⟨K₁, hK₁, hT⟩ := steps_tau (z := z) h
  obtain ⟨K₂, hK₂, hO⟩ := steps_one (z := z) h
  obtain ⟨K₃, hK₃, hO'⟩ := steps_one (z := z) (h.add_nat 1)
  obtain ⟨Q, hQ⟩ : ∃ Q, ∀ u ∈ Icc (0:ℝ) 1, ‖integrand z A B τ (c + (1:ℕ) + u * (τ - 1))‖ ≤ Q := by
    refine isCompact_Icc.exists_bound_of_continuousOn fun u hu => ContinuousAt.continuousWithinAt ?_
    have hi := h.im_pos.ne'
    refine continuousAt_integrand (T := fun _ => τ) (z := fun _ => z) (A := fun _ => A) (B := fun _ => B) (Or.inr hi) (fun i => ⟨?_, ?_⟩)
      continuousAt_const continuousAt_const (by fun_prop) (fun _ => continuousAt_const) (fun _ => continuousAt_const)
    · refine not_cone_neg hi ?_
      rw [show c + (1:ℕ) + u * (τ - 1) + A i = c + (1:ℕ) + A i + u * (τ - 1) by ring, latLevel_line hi]
      exact (h.add_nat 1).left i
    · intro hc
      obtain ⟨k, hk⟩ := latLevel_cone_int hi hc
      rw [show -(1 + τ - (c + (1:ℕ) + u * (τ - 1) + B i)) = (c + (1:ℕ) + B i + u * (τ - 1)) - 1 - τ by ring, latLevel_sub, latLevel_sub, latLevel_one,
        latLevel_tau hi, latLevel_line hi] at hk
      exact (h.add_nat 1).off i (k + 2) (by rw [Int.cast_add, Int.cast_ofNat]; linarith)
  have hQ0 : 0 ≤ Q := (norm_nonneg _).trans (hQ 0 (by simp))
  have hC0 : 0 ≤ C := by simpa using (norm_nonneg _).trans (hC 0)
  obtain ⟨ρ, hρ0, hρ1, r1, r2⟩ : ∃ ρ, 0 < ρ ∧ ρ < 1 ∧ ‖e z‖ ≤ ρ ∧ ‖e ((z + ∑ i, (A i - B i)) / τ)‖ ≤ ρ :=
    ⟨max ‖e z‖ ‖e ((z + ∑ i, (A i - B i)) / τ)‖, lt_max_of_lt_left (norm_pos_iff.2 (e_ne_zero _)),
      max_lt (norm_e_lt h1) (norm_e_lt h2), le_max_left _ _, le_max_right _ _⟩
  have hpt : ∀ (M : ℕ) (s : ℝ), ‖integrand z A B τ (c + (M + 1 : ℕ) + s * (τ - 1))‖ ≤
      K₂ * ρ ^ (M + 1) * (C * Real.exp (-(δ * |s|))) + K₁ * ρ ^ (M + 1) * (C * Real.exp (-(δ * |s - (M + 1 : ℕ)|))) +
        (Icc (0:ℝ) (M + 1 : ℕ)).indicator (fun _ => K₁ * K₃ * Q * ρ ^ M) s := fun M s => by
    have n1 : 0 ≤ K₂ * ρ ^ (M + 1) * (C * Real.exp (-(δ * |s|))) := by positivity
    have n2 : 0 ≤ K₁ * ρ ^ (M + 1) * (C * Real.exp (-(δ * |s - (M + 1 : ℕ)|))) := by positivity
    have n3 : 0 ≤ (Icc (0:ℝ) (M + 1 : ℕ)).indicator (fun _ => K₁ * K₃ * Q * ρ ^ M) s := indicator_nonneg (fun _ _ => by positivity) _
    rcases lt_or_ge s 0 with hs | hs
    · have := hO s (by linarith) (M + 1)
      rw [show c + s * (τ - 1) + ((M + 1 : ℕ) : ℂ) = c + (M + 1 : ℕ) + s * (τ - 1) by ring] at this
      have h3 : ‖integrand z A B τ (c + (M + 1 : ℕ) + s * (τ - 1))‖ ≤ K₂ * ρ ^ (M + 1) * (C * Real.exp (-(δ * |s|))) :=
        this.trans (mul_le_mul (by gcongr) (hC s) (norm_nonneg _) (by positivity))
      linarith
    rcases le_or_gt ((M + 1 : ℕ) : ℝ) s with hs' | hs'
    · have := hT 0 (s - (M + 1 : ℕ)) (by linarith) (M + 1)
      rw [show c + ((0:ℕ):ℂ) + ((s - (M + 1 : ℕ) : ℝ) : ℂ) * (τ - 1) + ((M + 1 : ℕ) : ℂ) * τ = c + (M + 1 : ℕ) + s * (τ - 1) by push_cast; ring,
        Nat.cast_zero, add_zero] at this
      have h3 : ‖integrand z A B τ (c + (M + 1 : ℕ) + s * (τ - 1))‖ ≤ K₁ * ρ ^ (M + 1) * (C * Real.exp (-(δ * |s - (M + 1 : ℕ)|))) :=
        this.trans (mul_le_mul (by gcongr) (hC _) (norm_nonneg _) (by positivity))
      linarith
    · have hn : ⌊s⌋₊ ≤ M := by have := (Nat.floor_lt hs).2 hs'; omega
      obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_le hn
      set n := ⌊s⌋₊
      have hu0 : 0 ≤ s - n := sub_nonneg.2 (Nat.floor_le hs)
      have hu1 : s - n ≤ 1 := by have := Nat.lt_floor_add_one s; linarith
      have e1 := hT (1 + k) (s - n) hu0 n
      have e2 := hO' (s - n) hu1 k
      have e3 := hQ (s - n) ⟨hu0, hu1⟩
      rw [show c + ((1 + k : ℕ) : ℂ) + ((s - n : ℝ) : ℂ) * (τ - 1) + n * τ = c + (M + 1 : ℕ) + s * (τ - 1) by
        rw [hk]; push_cast; ring] at e1
      rw [show c + ((1 : ℕ) : ℂ) + ((s - n : ℝ) : ℂ) * (τ - 1) + k = c + ((1 + k : ℕ) : ℂ) + ((s - n : ℝ) : ℂ) * (τ - 1) by
        push_cast; ring] at e2
      rw [indicator_of_mem (show s ∈ Icc (0:ℝ) (M + 1 : ℕ) from ⟨hs, hs'.le⟩)]
      have : ‖integrand z A B τ (c + (M + 1 : ℕ) + s * (τ - 1))‖ ≤ K₁ * K₃ * Q * ρ ^ M := by
        refine (e1.trans (mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) r1 n) hK₁)
          (e2.trans (mul_le_mul (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) r2 k) hK₃) e3 (norm_nonneg _) (by positivity)))
          (norm_nonneg _) (by positivity))).trans (le_of_eq ?_)
        rw [hk, pow_add]; ring
      linarith
  have hI := (RamanujanMaster.integrable_exp_neg_mul_abs hδ).const_mul C
  set I := ∫ s : ℝ, C * Real.exp (-(δ * |s|)) with hIdef
  have hbd : ∀ M : ℕ, ‖stateLine (c + (M + 1 : ℕ)) (τ - 1) z A B τ‖ ≤
      (K₂ * ρ ^ (M + 1) * I + K₁ * ρ ^ (M + 1) * I + (M + 1 : ℕ) * (K₁ * K₃ * Q * ρ ^ M)) * ‖τ - 1‖ := fun M => by
    have i1 := hI.const_mul (K₂ * ρ ^ (M + 1))
    have i2 := (hI.comp_sub_right ((M + 1 : ℕ) : ℝ)).const_mul (K₁ * ρ ^ (M + 1))
    have i3 : Integrable ((Icc (0:ℝ) (M + 1 : ℕ)).indicator (fun _ => K₁ * K₃ * Q * ρ ^ M)) :=
      (integrable_indicator_iff measurableSet_Icc).2 (integrableOn_const (by simp))
    have := norm_integral_le_of_norm_le (((i1.add i2).add i3).mul_const ‖τ - 1‖) (f := fun s : ℝ =>
      integrand z A B τ (c + (M + 1 : ℕ) + s * (τ - 1)) * (τ - 1)) (Eventually.of_forall fun s => by
        rw [norm_mul]; exact mul_le_mul_of_nonneg_right (hpt M s) (norm_nonneg _))
    refine this.trans (le_of_eq ?_)
    rw [integral_mul_const]
    congr 1
    rw [integral_add' (i1.add i2) i3, integral_add' i1 i2, integral_const_mul (K₂ * ρ ^ (M + 1)),
      integral_const_mul (K₁ * ρ ^ (M + 1)),
      integral_sub_right_eq_self (fun s : ℝ => C * Real.exp (-(δ * |s|))) ((M + 1 : ℕ) : ℝ), integral_indicator measurableSet_Icc]
    rw [setIntegral_const, Measure.real, Real.volume_Icc, sub_zero, ENNReal.toReal_ofReal (by positivity), smul_eq_mul]
  rw [← tendsto_add_atTop_iff_nat 1]
  refine squeeze_zero_norm hbd ?_
  have t1 := tendsto_pow_atTop_nhds_zero_of_lt_one hρ0.le hρ1
  have t2 := (tendsto_add_atTop_iff_nat 1).2 t1
  have t3 : Tendsto (fun M : ℕ => ((M + 1 : ℕ) : ℝ) * (K₁ * K₃ * Q * ρ ^ M)) atTop (𝓝 0) := by
    have := (tendsto_self_mul_const_pow_of_lt_one hρ0.le hρ1).add t1
    have := this.const_mul (K₁ * K₃ * Q)
    rw [add_zero, mul_zero] at this
    refine this.congr fun M => ?_
    push_cast; ring
  simpa using ((((t2.const_mul K₂).mul_const I).add ((t2.const_mul K₁).mul_const I)).add t3).mul_const ‖τ - 1‖

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
