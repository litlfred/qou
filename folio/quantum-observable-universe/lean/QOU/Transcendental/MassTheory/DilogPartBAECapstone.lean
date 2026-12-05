/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

Archimedean step: T3 `ae_partB_total_tendsto` (T3: an integral or measure step; the rest of the file is meant to be restated on cuts). Polylog family, bean `qou-tnz8`.
-/
import QOU.Transcendental.MassTheory.DilogPartBAEFinal
import QOU.Transcendental.MassTheory.DilogPartBJointAssembly

/-!
# Dilogarithm Part-B Unconditional A.E. Capstone — Brick 4 of `qou-zuuz`

Completes the four-brick Borel–Cantelli resonance-window programme of bean `qou-zuuz`
(*"4 bricks: `W_m` measure bound, summable schedule, BC a.e., glue to boundary seed"*), with
**zero `sorry`**, **zero custom axioms**, and **zero Diophantine or ordering hypotheses**:

- Bricks 1–3 (`DilogPartBAEFinal.lean`) proved `volume_resWindow_le`,
  `tsum_volume_resWindow_ne_top`, and `ae_bdry_tendsto_zero` (for a.e. `x ∈ (0, 1)` along
  `q_m = 1 + 1/(m+1)`, the branch-point boundary term `(q_m - 1)(-log(1 - x q_m^{⌊s_m⌋})) → 0`).
- `DilogPartBWP1Capstone.lean` (`tendsto_wp1_sum_of_no_resonance`) previously required a
  constant-`c` linear Diophantine bound `c(q_m - 1) ≤ 1 - x q_m^{n_m}`, whereas the Borel–Cantelli
  schedule `ε_m = 1/(m+1)² = (q_m - 1)²` yields a **cubic** gap `(q_m - 1)³ / 4 ≤ 1 - x q_m^{⌊s_m⌋}`.

This module bridges that gap directly (**Brick 4 — glue to the Riemann/Euler Part-B total**):

1. `tendsto_wp1_sum_of_bdry_tendsto_zero`: Generalizes `tendsto_wp1_sum_of_no_resonance` by taking
   the boundary-term convergence `(q_i - 1)(-log(1 - x q_i^{n_i})) → 0` directly as hypothesis,
   eliminating the constant-`c` Diophantine assumption.
2. `tendsto_branch_endpoint_nhdsLT_one`: Proves that for any `x ∈ (0, 1)` eventually outside the
   resonance windows (`ε_m ≤ frac(s_m)`), `x · q_m^{⌊s_m⌋} → 1⁻` in `𝓝[<] 1`.
3. `ae_wp1_sum_tendsto`: **Unconditional a.e. W-P1 convergence** — for Lebesgue-a.e. `x ∈ (0, 1)`,
   `(q_m - 1) ∑_{k < ⌊s_m(x)⌋} log(1 - x q_m^k) → Li₂(x) - π² / 6`.
4. `ae_partB_total_tendsto` & `ae_partB_total_succ_tendsto`: **Unconditional a.e. Part-B cusp
   closure** — for Lebesgue-a.e. `x ∈ (0, 1)` along `q_m = 1 + 1/(m+1)` (both for `k < ⌊s_m(x)⌋`
   and `k ≤ ⌊s_m(x)⌋`),
   `(q_m - 1) ∑ log(1 - x q_m^k) - (1 - q_m⁻¹) ∑' (-log(1 - q_m^{-(j+1)})) → Li₂(x) - π² / 3`.

-- Ref: [faddeev1994] Faddeev, Current-like variables in massive and massless integrable models, https://doi.org/10.1142/S0217732394002793
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit; bean qou-zuuz
-/

set_option autoImplicit false

namespace QOU.Archimedean
open _root_.DilogPartBBoundarySeed _root_.DilogPartAConvergence _root_.DilogPartBBranchPointSum _root_.DilogReflection _root_.DilogPartBWP1Capstone

open Filter Topology MeasureTheory _root_.QPochhammer intervalIntegral

/-- **Boundary-Driven W-P1 Riemann Convergence (Generalizing `tendsto_wp1_sum_of_no_resonance`):**
Along any filter `l` with `1 < q_i` eventually, `q_i → 1`, `x · q_i^{n_i} → 1⁻`, and vanishing
branch-point boundary term `(q_i - 1)(-log(1 - x q_i^{n_i})) → 0`, the positive-factor W-P1 sum
`(q_i - 1) ∑_{k < n_i} log(1 - x q_i^k)` converges to `Li₂(x) - π² / 6`. -/
theorem tendsto_wp1_sum_of_bdry_tendsto_zero
    {ι : Type*} {l : Filter ι} {x : ℝ} {q : ι → ℝ} {n : ι → ℕ}
    (hx0 : 0 < x)
    (hq1 : ∀ᶠ i in l, 1 < q i)
    (hbdry : Tendsto (fun i => (q i - 1) * (-Real.log (1 - x * q i ^ n i))) l (𝓝 0))
    (hxqn : Tendsto (fun i => x * q i ^ n i) l (𝓝[<] (1 : ℝ)))
    (hq : Tendsto q l (𝓝 (1 : ℝ))) :
    Tendsto (fun i => (q i - 1) * ∑ k ∈ Finset.range (n i), Real.log (1 - x * q i ^ k)) l
      (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) := by
  set b : ι → ℝ := fun i => x * q i ^ n i with hb_def
  have hb1 : ∀ᶠ i in l, b i < 1 := hxqn self_mem_nhdsWithin
  have hq0 : ∀ᶠ i in l, 0 < q i := hq1.mono fun i hi => lt_trans one_pos hi
  set S : ι → ℝ := fun i =>
    ∑ k ∈ Finset.range (n i),
      (-Real.log (1 - x * q i ^ k) / q i ^ k) * (q i ^ (k + 1) - q i ^ k) with hS_def
  set I : ι → ℝ := fun i => ∫ u in (1 : ℝ)..q i ^ n i, -Real.log (1 - x * u) / u with hI_def
  have hI_eq : ∀ᶠ i in l, I i = LiTwo (b i) - LiTwo x := by
    filter_upwards [hq1, hb1] with i hqi hbi
    have h1c : (1 : ℝ) ≤ q i ^ n i := one_le_pow₀ hqi.le
    simpa [hI_def, hb_def] using integral_one_to_c_eq_LiTwo_sub hx0 h1c hbi
  have hI_tendsto : Tendsto I l (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
    have hLi : Tendsto (fun i => LiTwo (b i)) l (𝓝 (Real.pi ^ 2 / 6)) :=
      tendsto_LiTwo_nhdsWithin_lt_one.comp hxqn
    exact (hLi.sub_const (LiTwo x)).congr' (hI_eq.mono fun i hi => hi.symm)
  set Ub : ι → ℝ := fun i =>
    q i ^ n i * (q i - 1) *
      ((-Real.log (1 - x * q i ^ n i) / q i ^ n i) - (-Real.log (1 - x * 1) / 1)) with hUb_def
  have hErr : ∀ᶠ i in l, 0 ≤ I i - S i ∧ I i - S i ≤ Ub i := by
    filter_upwards [hq1, hb1] with i hqi hbi
    simpa [hI_def, hS_def, hUb_def] using riemann_error_bound_up hx0 hqi (n i) hbi
  have hqn_tendsto : Tendsto (fun i => q i ^ n i) l (𝓝 x⁻¹) := by
    have hbnh : Tendsto b l (𝓝 (1 : ℝ)) := hxqn.mono_right nhdsWithin_le_nhds
    have hmul := hbnh.const_mul x⁻¹
    have heq : ∀ᶠ i in l, x⁻¹ * b i = q i ^ n i := by
      filter_upwards with i; rw [hb_def]; field_simp
    refine (hmul.congr' heq).mono_right (le_of_eq ?_)
    rw [mul_one]
  have hTermB :
      Tendsto (fun i => q i ^ n i * (q i - 1) * (-Real.log (1 - x * 1) / 1)) l (𝓝 0) := by
    have hqm1 : Tendsto (fun i => q i - 1) l (𝓝 0) := by simpa using hq.sub_const 1
    have hprod : Tendsto (fun i => q i ^ n i * (q i - 1)) l (𝓝 0) := by
      simpa using hqn_tendsto.mul hqm1
    simpa using hprod.mul_const (-Real.log (1 - x * 1) / 1)
  have hUb_tendsto : Tendsto Ub l (𝓝 0) := by
    have hcong : ∀ᶠ i in l, Ub i =
        (q i - 1) * (-Real.log (1 - b i)) -
          q i ^ n i * (q i - 1) * (-Real.log (1 - x * 1) / 1) := by
      filter_upwards [hq0] with i hqi
      have hpow : q i ^ n i ≠ 0 := ne_of_gt (pow_pos hqi _)
      rw [hUb_def, hb_def]; field_simp
    have hdiff : Tendsto
        (fun i => (q i - 1) * (-Real.log (1 - b i)) -
          q i ^ n i * (q i - 1) * (-Real.log (1 - x * 1) / 1)) l (𝓝 (0 - 0)) :=
      hbdry.sub hTermB
    rw [sub_zero] at hdiff
    exact hdiff.congr' (hcong.mono fun i hi => hi.symm)
  have hE_tendsto : Tendsto (fun i => I i - S i) l (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hUb_tendsto
      (hErr.mono fun i hi => hi.1) (hErr.mono fun i hi => hi.2)
  have hS_tendsto : Tendsto S l (𝓝 (Real.pi ^ 2 / 6 - LiTwo x)) := by
    have hsub : Tendsto (fun i => I i - (I i - S i)) l (𝓝 ((Real.pi ^ 2 / 6 - LiTwo x) - 0)) :=
      hI_tendsto.sub hE_tendsto
    simpa using hsub
  have hWP1_eq : ∀ᶠ i in l,
      (q i - 1) * ∑ k ∈ Finset.range (n i), Real.log (1 - x * q i ^ k) = -S i := by
    filter_upwards [hq0] with i hqi
    have hp := partialSum_up_eq (x := x) (q := q i) hqi (n i)
    rw [hS_def]
    simp only at hp ⊢
    rw [hp]; ring
  have hneg : Tendsto (fun i => -S i) l (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) := by
    simpa [neg_sub] using hS_tendsto.neg
  exact hneg.congr' (hWP1_eq.mono fun i hi => hi.symm)

/-- **Branch-Endpoint Approach `x · q_m^{⌊s_m⌋} → 1⁻` on the No-Resonance Set:**
For `x ∈ (0, 1)`, eventual no-resonance `ε_m ≤ frac(s_m)` forces `x · q_m^{⌊s_m⌋} < 1` eventually
and `x · q_m^{⌊s_m⌋} → 1` along `q_m = 1 + 1/(m+1)`. -/
theorem tendsto_branch_endpoint_nhdsLT_one {x : ℝ} (hx : x ∈ Set.Ioo (0 : ℝ) 1)
    (hev : ∀ᶠ m in atTop,
      epsBC m ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ)) :
    Tendsto (fun m : ℕ => x * qSeqBC m ^ Nat.floor (brS x (qSeqBC m)))
      atTop (𝓝[<] (1 : ℝ)) := by
  rw [tendsto_nhdsWithin_iff]
  refine ⟨?_, ?_⟩
  · have hlogq : Tendsto (fun m : ℕ => Real.log (qSeqBC m)) atTop (𝓝 0) := by
      have hc := (Real.continuousAt_log (by norm_num : (1 : ℝ) ≠ 0)).tendsto.comp tendsto_qSeqBC_one
      simpa [Real.log_one] using hc
    have hpos_arg :
        Tendsto (fun m : ℕ =>
          (brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ)) * Real.log (qSeqBC m))
          atTop (𝓝 0) := by
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlogq ?_ ?_
      · filter_upwards with m
        have hs0 : 0 ≤ brS x (qSeqBC m) := brS_nonneg hx.1 hx.2 (one_lt_qSeqBC m)
        have hfr0 : 0 ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) := by
          linarith [Nat.floor_le hs0]
        exact mul_nonneg hfr0 (Real.log_pos (one_lt_qSeqBC m)).le
      · filter_upwards with m
        have hfr1 : brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) ≤ 1 :=
          le_of_lt (by linarith [Nat.lt_floor_add_one (brS x (qSeqBC m))])
        have hlq : 0 ≤ Real.log (qSeqBC m) := (Real.log_pos (one_lt_qSeqBC m)).le
        nlinarith [mul_le_mul_of_nonneg_right hfr1 hlq]
    have hneg_arg :
        Tendsto (fun m : ℕ =>
          ((Nat.floor (brS x (qSeqBC m)) : ℝ) - brS x (qSeqBC m)) * Real.log (qSeqBC m))
          atTop (𝓝 0) := by
      have hn := hpos_arg.neg
      rw [neg_zero] at hn
      exact hn.congr fun m => by ring
    have hexp :
        Tendsto (fun m : ℕ =>
          Real.exp (((Nat.floor (brS x (qSeqBC m)) : ℝ) - brS x (qSeqBC m)) *
            Real.log (qSeqBC m))) atTop (𝓝 1) := by
      have hc := (Real.continuous_exp.tendsto 0).comp hneg_arg
      simpa [Real.exp_zero] using hc
    exact hexp.congr fun m => (branch_endpoint_eq hx.1 (one_lt_qSeqBC m)).symm
  · filter_upwards [hev] with m hm
    simp only [Set.mem_Iio]
    rw [branch_endpoint_eq hx.1 (one_lt_qSeqBC m), Real.exp_lt_one_iff]
    have heps : 0 < epsBC m := epsBC_pos m
    have hlq : 0 < Real.log (qSeqBC m) := Real.log_pos (one_lt_qSeqBC m)
    have hneg : (Nat.floor (brS x (qSeqBC m)) : ℝ) - brS x (qSeqBC m) < 0 := by linarith
    exact mul_neg_of_neg_of_pos hneg hlq

/-- **Unconditional A.E. W-P1 Convergence (`Li₂(x) - π² / 6`, Brick 4a of `qou-zuuz`):**
For Lebesgue-a.e. `x ∈ (0, 1)`, along the canonical Faddeev schedule `q_m = 1 + 1/(m+1)`,
`(q_m - 1) ∑_{k < ⌊s_m(x)⌋} log(1 - x q_m^k) → Li₂(x) - π² / 6`. -/
theorem ae_wp1_sum_tendsto :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ =>
        (qSeqBC m - 1) *
          ∑ k ∈ Finset.range (Nat.floor (brS x (qSeqBC m))), Real.log (1 - x * qSeqBC m ^ k))
        atTop (𝓝 (LiTwo x - Real.pi ^ 2 / 6)) := by
  filter_upwards [ae_eventually_notMem tsum_volume_resWindow_ne_top] with x hx hxmem
  have hev : ∀ᶠ m in atTop,
      epsBC m ≤ brS x (qSeqBC m) - (Nat.floor (brS x (qSeqBC m)) : ℝ) := by
    filter_upwards [hx] with m hm
    by_contra hlt
    push_neg at hlt
    exact hm ⟨hxmem, hlt⟩
  exact tendsto_wp1_sum_of_bdry_tendsto_zero hxmem.1
    (Filter.Eventually.of_forall one_lt_qSeqBC)
    (bdry_tendsto_of_eventually_no_resonance hxmem.1 hev)
    (tendsto_branch_endpoint_nhdsLT_one hxmem hev)
    tendsto_qSeqBC_one

/-- **Unconditional A.E. Part-B Total Convergence (`Li₂(x) - π² / 3`, Brick 4b of `qou-zuuz`):**
For Lebesgue-a.e. `x ∈ (0, 1)`, along `q_m = 1 + 1/(m+1)` with **zero Diophantine or ordering
assumptions**, the full Part-B difference converges to `Li₂(x) - π² / 3`. -/
theorem ae_partB_total_tendsto :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ =>
        (qSeqBC m - 1) *
          ∑ k ∈ Finset.range (Nat.floor (brS x (qSeqBC m))), Real.log (1 - x * qSeqBC m ^ k) -
        (1 - (qSeqBC m)⁻¹) * ∑' j : ℕ, (-Real.log (1 - (qSeqBC m)⁻¹ ^ (j + 1))))
        atTop (𝓝 (LiTwo x - Real.pi ^ 2 / 3)) := by
  have hwp2 := tendsto_wp2_tail_of_q (Filter.Eventually.of_forall one_lt_qSeqBC) tendsto_qSeqBC_one
  filter_upwards [ae_wp1_sum_tendsto] with x hwp1 hxmem
  have hsub := (hwp1 hxmem).sub hwp2
  have harith : LiTwo x - Real.pi ^ 2 / 6 - Real.pi ^ 2 / 6 = LiTwo x - Real.pi ^ 2 / 3 := by ring
  rwa [harith] at hsub

/-- **Inclusive-Endpoint (`k ≤ ⌊s_m(x)⌋`) Unconditional A.E. Part-B Convergence:**
Including the `k = ⌊s_m(x)⌋` branch-point factor preserves the a.e. limit `Li₂(x) - π² / 3`. -/
theorem ae_partB_total_succ_tendsto :
    ∀ᵐ x ∂volume, x ∈ Set.Ioo (0 : ℝ) 1 →
      Tendsto (fun m : ℕ =>
        (qSeqBC m - 1) *
          ∑ k ∈ Finset.range (Nat.floor (brS x (qSeqBC m)) + 1), Real.log (1 - x * qSeqBC m ^ k) -
        (1 - (qSeqBC m)⁻¹) * ∑' j : ℕ, (-Real.log (1 - (qSeqBC m)⁻¹ ^ (j + 1))))
        atTop (𝓝 (LiTwo x - Real.pi ^ 2 / 3)) := by
  filter_upwards [ae_partB_total_tendsto, ae_bdry_tendsto_zero] with x htot hbdry hxmem
  have hdiff := (htot hxmem).sub (hbdry hxmem)
  rw [sub_zero] at hdiff
  refine hdiff.congr fun m => ?_
  rw [Finset.sum_range_succ, mul_add]
  ring

end QOU.Archimedean
