/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesAsymptotics.TendstoErrFixed

set_option autoImplicit false

/-!
# The asymptotics of the symbols of isosceles tetrahedra: `tendsto_osc`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation MathlibExt.LegendreSum IsoSpace

noncomputable section

variable {ι : Type*} {l : Filter ι}

namespace IsoSeq

variable {h : ι → ℝ} {n : ι → Fin 4 → Fin 4 → ℕ} {A B F : ι → ℕ} {f a b : ℝ}

variable {Φ : IsoSpace → ℝ}

/-- **The asymptotics of isosceles symbols.** -/
theorem tendsto_osc (H : IsoSeq l h n A B F f a b)
    (hΦ : ∀ y ∈ isoDom, HasDerivAt (fun s => Φ (shift y s)) (arcAngle ic y) 0)
    (hΦ0 : ∀ p : ℝ × ℝ × ℝ, Φ (0, p) = Real.pi * (p.1 + p.2.1 + p.2.2)) {x : ℝ} (hx : 0 < x)
    (hK : ∀ t ∈ Icc 0 x, ((t, (f, a, b)) : IsoSpace) ∈ isoDom) {m : ι → ℕ}
    (hm : Tendsto (fun i => (2 * (m i : ℝ) + 1) * h i) l (𝓝 x)) :
    Tendsto (fun i => err Φ h n A B F i (m i)) l (𝓝 0) := by
  set K : Set IsoSpace := (fun t : ℝ => ((t, (f, a, b)) : IsoSpace)) '' Icc 0 x with hKd
  have cK : IsCompact K := isCompact_Icc.image (by fun_prop)
  have KU : K ⊆ isoDom := by rintro _ ⟨t, ht, rfl⟩; exact hK t ht
  obtain ⟨W, hWo, hKW, C, hC, δ, hδ, tr⟩ := transport cK KU hΦ (x + 1)
  obtain ⟨ρ, hρ, hthick⟩ := cK.exists_thickening_subset_open hWo hKW
  rw [tendsto_zero_iff_abs_tendsto_zero, Metric.tendsto_nhds]
  intro ε hε
  -- the choice of `M`
  obtain ⟨M, hM0, hM1, hM2, hM3⟩ : ∃ M : ℕ, 0 < M ∧ 1 / (M : ℝ) < min δ (ε / (4 * C)) ∧
      (∀ j ≥ M, |√Real.pi / 2 * (√(2 * j + 1) * legSum (arcAngle ic (0, (f, a, b))) j) -
        waveAmp ic (0, (f, a, b)) * Real.cos ((j + 1 / 2) * arcAngle ic (0, (f, a, b)) - Real.pi / 4)| < ε / (4 * C)) ∧ True := by
    have e1 := H.tendsto_gap.abs
    rw [abs_zero] at e1
    obtain ⟨M₁, hM₁⟩ := eventually_atTop.1 (e1.eventually (gt_mem_nhds (show 0 < ε / (4 * C) by positivity)))
    obtain ⟨M₂, hM₂⟩ := eventually_atTop.1 ((show Tendsto (fun n : ℕ => 1 / (n : ℝ)) atTop (𝓝 0) from
      tendsto_one_div_atTop_nhds_zero_nat).eventually
      (gt_mem_nhds (show 0 < min δ (ε / (4 * C)) by positivity)))
    exact ⟨max 1 (max M₁ M₂), by positivity, hM₂ _ (by omega), fun j hj => hM₁ j (by omega), trivial⟩
  have ev1 := (H.tendsto_err_fixed hΦ hΦ0 M).eventually (gt_mem_nhds (hM2 M le_rfl))
  have ev2 := (H.tendsto_err_fixed hΦ hΦ0 (M + 1)).eventually (gt_mem_nhds (hM2 (M + 1) (by omega)))
  have ev3 : ∀ᶠ i in l, h i < min (min δ (ε / (4 * C))) (min (ρ / 8) (1 / 4)) :=
    H.lim.eventually (gt_mem_nhds (by positivity))
  have ev4 := (H.hf.eventually (Metric.ball_mem_nhds f hρ)).and
    ((H.ha.eventually (Metric.ball_mem_nhds a hρ)).and (H.hb.eventually (Metric.ball_mem_nhds b hρ)))
  have ev5 := hm.eventually (Metric.ball_mem_nhds x (show 0 < min (ρ / 2) (1 / 2) by positivity))
  have ev6 : ∀ᶠ i in l, ((2 * (M : ℝ) + 1) * h i) < x / 2 := by
    have : Tendsto (fun i => (2 * (M : ℝ) + 1) * h i) l (𝓝 0) := by simpa using H.lim.const_mul (2 * (M : ℝ) + 1)
    exact this.eventually (gt_mem_nhds (by linarith))
  have ev7 := hm.eventually (lt_mem_nhds (show x / 2 < x by linarith))
  -- the recurrence is available up to `m i`
  have strict : x < 2 * a ∧ x < 2 * b := by
    have cont : ∀ c : ℝ, 0 < c → (∀ t ∈ Icc 0 x, 2 * Real.cosh c ^ 2 - 1 - Real.cosh t ≠ 0) → x < 2 * c := by
      intro c c0 hc
      by_contra hn
      refine hc (2 * c) ⟨by linarith, not_lt.1 hn⟩ ?_
      rw [Real.cosh_two_mul, Real.cosh_sq c]; ring
    constructor
    · exact cont a H.a0 fun t ht e => by
        have := (hK t ht).1; unfold iD at this; dsimp only at this; rw [e, zero_mul] at this; exact lt_irrefl _ this
    · exact cont b H.b0 fun t ht e => by
        have := (hK t ht).1; unfold iD at this; dsimp only at this; rw [e, mul_zero] at this; exact lt_irrefl _ this
  have ev8 : ∀ᶠ i in l, m i + 2 ≤ A i ∧ m i + 2 ≤ B i := by
    have g : ∀ {A : ι → ℕ} {a : ℝ}, Tendsto (fun i => len (h i) (A i)) l (𝓝 a) → x < 2 * a → ∀ᶠ i in l, m i + 2 ≤ A i := by
      intro A a ha hxa
      have e := ((ha.const_mul 2).sub hm).sub (H.lim.const_mul 4)
      filter_upwards [e.eventually (lt_mem_nhds (show 0 < 2 * a - x - 4 * 0 by linarith))] with i hi
      by_contra hc
      have : (A i : ℝ) ≤ m i + 1 := by exact_mod_cast (by omega : A i ≤ m i + 1)
      unfold len at hi
      nlinarith [H.pos i, mul_le_mul_of_nonneg_right this (H.pos i).le]
    exact (g H.ha strict.1).and (g H.hb strict.2)
  filter_upwards [ev1, ev2, ev3, ev4, ev5, ev6, ev7, ev8] with i e1 e2 e3 e4 e5 e6 e7 e8
  have hp := H.pos i
  simp only [lt_min_iff] at e3 hM1
  obtain ⟨⟨h1, h2⟩, h3, h4⟩ := e3
  have Mm : M < m i := by
    have : (2 * (M : ℝ) + 1) * h i < (2 * (m i : ℝ) + 1) * h i := e6.trans e7
    have := lt_of_mul_lt_mul_right this hp.le
    exact_mod_cast (by linarith : (M : ℝ) < m i)
  obtain ⟨N, hN⟩ := Nat.exists_eq_add_of_le Mm.le
  rw [Real.dist_eq, abs_lt] at e5
  have e5r := lt_min_iff.1 (show (2 * (m i : ℝ) + 1) * h i - x < min (ρ / 2) (1 / 2) from e5.2)
  have mN : (m i : ℝ) = M + N := by rw [hN]; push_cast; ring
  have mem : ∀ k ≤ N + 1, pt (h i) (isoP (h i) (A i) (B i) (F i)) (M + k) ∈ W := by
    intro k hk
    refine hthick (Metric.mem_thickening_iff.2 ?_)
    have kN : (k : ℝ) ≤ N + 1 := by exact_mod_cast hk
    set u := (2 * ((M + k : ℕ) : ℝ) + 1) * h i with hu
    have u0 : 0 < u := by rw [hu]; positivity
    have u1 : u ≤ x + ρ / 2 + 2 * h i := by
      have : u ≤ (2 * (m i : ℝ) + 1) * h i + 2 * h i := by
        rw [hu, mN]; push_cast; nlinarith
      linarith
    refine ⟨(min u x, (f, a, b)), ⟨min u x, ⟨le_min u0.le hx.le, min_le_right _ _⟩, rfl⟩, ?_⟩
    rw [Prod.dist_eq, max_lt_iff, Prod.dist_eq, max_lt_iff, Prod.dist_eq, max_lt_iff]
    refine ⟨?_, e4.1, e4.2.1, e4.2.2⟩
    show dist u (min u x) < ρ
    rw [Real.dist_eq, abs_of_nonneg (sub_nonneg.2 (min_le_left _ _))]
    rcases le_total u x with h | h
    · rw [min_eq_left h, sub_self]; exact hρ
    · rw [min_eq_right h]; linarith
  have fin := tr (h i) (ε / (4 * C)) M N (isoP (h i) (A i) (B i) (F i)) (fun j => scale (h i) * isoU (h i) (n i) j) hp h1
    (by positivity) hM0 hM1.1 (by
      have : (N : ℝ) * h i ≤ (2 * (m i : ℝ) + 1) * h i := by
        refine mul_le_mul_of_nonneg_right ?_ hp.le
        rw [mN]; linarith [Nat.cast_nonneg (α := ℝ) M, Nat.cast_nonneg (α := ℝ) N]
      linarith) mem (fun k hk => by
      have r := iso_rec hp (H.iso i) (H.symm i) (H.even i) (j := M + k) (by omega) (by omega)
      unfold IRec at r ⊢
      linear_combination (scale (h i)) * r) e1.le e2.le N le_rfl
  rw [← hN] at fin
  show dist |err Φ h n A B F i (m i)| 0 < ε
  rw [Real.dist_eq, sub_zero, abs_abs]
  refine lt_of_le_of_lt fin ?_
  have k1 : C * (ε / (4 * C)) = ε / 4 := by field_simp
  have k2 := mul_lt_mul_of_pos_left h2 hC
  have k3 := mul_lt_mul_of_pos_left hM1.2 hC
  rw [mul_add, mul_add]
  linarith

end IsoSeq

end

end QOU.TaylorWoodward
