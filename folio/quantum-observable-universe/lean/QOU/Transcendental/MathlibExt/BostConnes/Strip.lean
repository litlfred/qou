import Mathlib.Analysis.Complex.PhragmenLindelof
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# Bounded holomorphic functions on a strip with given boundary values

For the KMS condition at `β > 0`: `Joins β p q F` says that `F` is continuous and bounded on the strip
`0 ≤ Im z ≤ β`, holomorphic inside, and has the boundary values `p` on `ℝ` and `q` on `ℝ + iβ`.

* `Joins.norm_le`: the maximum principle on the strip.
* `exists_joins_of_tendsto`: uniform limits of boundary values are boundary values.
* `Joins.eq_of_exp`: if `p t = c e^{i l t}` and `q t = d e^{i l t}`, then `d = c e^{-l β}`.
-/

set_option autoImplicit false

namespace BostConnes

open Complex Set Filter Topology

/-- `F` is a bounded holomorphic function on the strip `0 ≤ Im z ≤ β` with the boundary values `p`, `q`. -/
structure Joins (β : ℝ) (p q : ℝ → ℂ) (F : ℂ → ℂ) : Prop where
  cont : ContinuousOn F (im ⁻¹' Icc 0 β)
  diff : DifferentiableOn ℂ F (im ⁻¹' Ioo 0 β)
  bdd : ∃ C : ℝ, ∀ z ∈ im ⁻¹' Icc 0 β, ‖F z‖ ≤ C
  bot : ∀ t : ℝ, F t = p t
  top : ∀ t : ℝ, F (t + β * I) = q t

variable {β : ℝ} {p q p' q' : ℝ → ℂ} {F G : ℂ → ℂ}

theorem Joins.add (hF : Joins β p q F) (hG : Joins β p' q' G) :
    Joins β (fun t => p t + p' t) (fun t => q t + q' t) fun z => F z + G z where
  cont := hF.cont.add hG.cont
  diff := hF.diff.add hG.diff
  bdd := by
    obtain ⟨C, hC⟩ := hF.bdd
    obtain ⟨D, hD⟩ := hG.bdd
    exact ⟨C + D, fun z hz => (norm_add_le _ _).trans (add_le_add (hC z hz) (hD z hz))⟩
  bot t := by rw [hF.bot, hG.bot]
  top t := by rw [hF.top, hG.top]

theorem Joins.const_mul (c : ℂ) (hF : Joins β p q F) :
    Joins β (fun t => c * p t) (fun t => c * q t) fun z => c * F z where
  cont := continuousOn_const.mul hF.cont
  diff := hF.diff.const_mul c
  bdd := by
    obtain ⟨C, hC⟩ := hF.bdd
    exact ⟨‖c‖ * C, fun z hz => by
      rw [norm_mul]; exact mul_le_mul_of_nonneg_left (hC z hz) (norm_nonneg _)⟩
  bot t := by rw [hF.bot]
  top t := by rw [hF.top]

theorem Joins.sub (hF : Joins β p q F) (hG : Joins β p' q' G) :
    Joins β (fun t => p t - p' t) (fun t => q t - q' t) fun z => F z - G z := by
  simpa only [neg_one_mul, ← sub_eq_add_neg] using hF.add (hG.const_mul (-1))

/-- **The maximum principle on the strip.** -/
theorem Joins.norm_le (hF : Joins β p q F) {C : ℝ} (hp : ∀ t, ‖p t‖ ≤ C) (hq : ∀ t, ‖q t‖ ≤ C) {z : ℂ}
    (hz : z ∈ im ⁻¹' Icc 0 β) : ‖F z‖ ≤ C := by
  obtain ⟨M, hM⟩ := hF.bdd
  rcases eq_or_lt_of_le (hz.1.trans hz.2) with h0 | h0
  · have h1 : z.im = 0 := le_antisymm (h0 ▸ hz.2) hz.1
    have h2 : z = (z.re : ℂ) := Complex.ext rfl (by simpa using h1)
    rw [h2, hF.bot]; exact hp _
  refine PhragmenLindelof.horizontal_strip (f := F) (a := 0) (b := β) (C := C)
    ⟨hF.diff, hF.cont.mono (closure_minimal (preimage_mono Ioo_subset_Icc_self)
      (isClosed_Icc.preimage continuous_im))⟩ ⟨0, div_pos Real.pi_pos (by linarith), 0, ?_⟩ (fun w hw => ?_) (fun w hw => ?_)
    hz.1 hz.2
  · refine Asymptotics.IsBigO.of_bound M ?_
    refine (mem_inf_of_right (mem_principal_self _) : _ ∈ _) |> fun h => Filter.mem_of_superset h ?_
    intro w hw
    simpa using hM w ⟨hw.1.le, hw.2.le⟩
  · have h2 : w = (w.re : ℂ) := Complex.ext rfl (by simpa using hw)
    rw [h2, hF.bot]; exact hp _
  · have h2 : w = (w.re : ℂ) + β * I := Complex.ext (by simp) (by simpa using hw)
    rw [h2, hF.top]; exact hq _

/-- **Uniform limits.** -/
theorem exists_joins_of_tendsto {P Q : ℕ → ℝ → ℂ} {Φ : ℕ → ℂ → ℂ} (h : ∀ n, Joins β (P n) (Q n) (Φ n))
    (hβ : 0 ≤ β) {ε : ℕ → ℝ} (hε : Tendsto ε atTop (𝓝 0)) (hP : ∀ n t, ‖P n t - p t‖ ≤ ε n)
    (hQ : ∀ n t, ‖Q n t - q t‖ ≤ ε n) : ∃ F, Joins β p q F := by
  have h1 : ∀ m n, ∀ z ∈ im ⁻¹' Icc 0 β, ‖Φ m z - Φ n z‖ ≤ ε m + ε n := fun m n z hz =>
    ((h m).sub (h n)).norm_le
      (fun t => by
        calc ‖P m t - P n t‖ = ‖(P m t - p t) - (P n t - p t)‖ := by rw [sub_sub_sub_cancel_right]
          _ ≤ _ := (norm_sub_le _ _).trans (add_le_add (hP m t) (hP n t)))
      (fun t => by
        calc ‖Q m t - Q n t‖ = ‖(Q m t - q t) - (Q n t - q t)‖ := by rw [sub_sub_sub_cancel_right]
          _ ≤ _ := (norm_sub_le _ _).trans (add_le_add (hQ m t) (hQ n t))) hz
  have h2 : ∀ z ∈ im ⁻¹' Icc 0 β, ∃ w, Tendsto (fun n => Φ n z) atTop (𝓝 w) := fun z hz => by
    refine cauchySeq_tendsto_of_complete (Metric.cauchySeq_iff'.2 fun δ hδ => ?_)
    obtain ⟨N, hN⟩ := (hε.eventually (gt_mem_nhds (half_pos hδ))).exists_forall_of_atTop
    refine ⟨N, fun n hn => ?_⟩
    rw [dist_eq_norm]
    linarith [h1 n N z hz, hN n hn, hN N le_rfl]
  have h2' : ∀ z, ∃ w, z ∈ im ⁻¹' Icc 0 β → Tendsto (fun n => Φ n z) atTop (𝓝 w) := fun z => by
    by_cases hz : z ∈ im ⁻¹' Icc 0 β
    · obtain ⟨w, hw⟩ := h2 z hz; exact ⟨w, fun _ => hw⟩
    · exact ⟨0, fun h => absurd h hz⟩
  choose F hF using h2'
  have h3 : ∀ n, ∀ z ∈ im ⁻¹' Icc 0 β, ‖Φ n z - F z‖ ≤ ε n := fun n z hz => by
    have h4 : Tendsto (fun m => ‖Φ n z - Φ m z‖) atTop (𝓝 ‖Φ n z - F z‖) :=
      (tendsto_const_nhds.sub (hF z hz)).norm
    have h5 : Tendsto (fun m => ε n + ε m) atTop (𝓝 (ε n + 0)) := tendsto_const_nhds.add hε
    rw [add_zero] at h5
    exact le_of_tendsto_of_tendsto' h4 h5 fun m => h1 n m z hz
  have h6 : TendstoUniformlyOn Φ F atTop (im ⁻¹' Icc 0 β) := by
    rw [Metric.tendstoUniformlyOn_iff]
    intro δ hδ
    filter_upwards [hε.eventually (gt_mem_nhds hδ)] with n hn z hz
    rw [dist_comm, dist_eq_norm]
    exact (h3 n z hz).trans_lt hn
  have hlim : ∀ {r : ℕ → ℂ} {a : ℂ}, (∀ n, ‖r n - a‖ ≤ ε n) → Tendsto r atTop (𝓝 a) := fun hr =>
    tendsto_iff_norm_sub_tendsto_zero.2 (squeeze_zero (fun _ => norm_nonneg _) hr hε)
  refine ⟨F, ⟨h6.continuousOn (Eventually.of_forall fun n => (h n).cont).frequently, ?_, ?_, fun t => ?_, fun t => ?_⟩⟩
  · exact (h6.mono (preimage_mono Ioo_subset_Icc_self)).tendstoLocallyUniformlyOn.differentiableOn
      (Eventually.of_forall fun n => (h n).diff) (isOpen_Ioo.preimage continuous_im)
  · obtain ⟨C, hC⟩ := (h 0).bdd
    refine ⟨C + ε 0, fun z hz => ?_⟩
    calc ‖F z‖ = ‖Φ 0 z - (Φ 0 z - F z)‖ := by rw [sub_sub_cancel]
      _ ≤ _ := (norm_sub_le _ _).trans (add_le_add (hC z hz) (h3 0 z hz))
  · have ht : (t : ℂ) ∈ im ⁻¹' Icc 0 β := by simp [hβ]
    refine tendsto_nhds_unique (hF _ ht) ?_
    simp only [(h _).bot]
    exact hlim fun n => hP n t
  · have ht : (t + β * I : ℂ) ∈ im ⁻¹' Icc 0 β := by simp [hβ]
    refine tendsto_nhds_unique (hF _ ht) ?_
    simp only [(h _).top]
    exact hlim fun n => hQ n t

theorem norm_exp_mul_I (l : ℝ) (z : ℂ) : ‖cexp (l * z * I)‖ = Real.exp (-(l * z.im)) := by
  rw [Complex.norm_exp]; simp

/-- The exponential function on the strip. -/
theorem joins_exp (l : ℝ) :
    Joins β (fun t => cexp (l * t * I)) (fun t => cexp (-(l * β) : ℝ) * cexp (l * t * I))
      fun z => cexp (l * z * I) where
  cont := by fun_prop
  diff := by fun_prop
  bdd := ⟨Real.exp (|l| * β), fun z hz => by
    rw [norm_exp_mul_I]
    refine Real.exp_le_exp.2 ?_
    calc -(l * z.im) ≤ |l * z.im| := neg_le_abs _
      _ = |l| * z.im := by rw [abs_mul, abs_of_nonneg hz.1]
      _ ≤ |l| * β := mul_le_mul_of_nonneg_left hz.2 (abs_nonneg _)⟩
  bot t := rfl
  top t := by
    rw [← Complex.exp_add]
    congr 1
    push_cast
    linear_combination (l * β : ℂ) * I_mul_I

/-- A function that vanishes on `ℝ` vanishes on the strip. -/
theorem Joins.eq_zero (hβ : 0 < β) (hF : Joins β (fun _ => 0) q F) (t : ℝ) : q t = 0 := by
  obtain ⟨C, hC⟩ := hF.bdd
  have hq : ∀ t, ‖q t‖ ≤ C := fun t => by rw [← hF.top]; exact hC _ (by simp [hβ.le])
  have hC0 : 0 ≤ C := (norm_nonneg _).trans (hq 0)
  -- inside the strip
  have h1 : ∀ z : ℂ, 0 ≤ z.im → z.im < β → F z = 0 := fun z hz0 hz => by
    have h2 : ∀ N : ℕ, ‖F z‖ ≤ C * Real.exp (-(β - z.im) * N) := fun N => by
      have hE := joins_exp (β := β) (N : ℝ)
      have hJ : Joins β (fun _ => 0) (fun t => q t * (cexp (-((N : ℝ) * β) : ℝ) * cexp ((N : ℝ) * t * I)))
          fun z => F z * cexp ((N : ℝ) * z * I) :=
        { cont := hF.cont.mul hE.cont
          diff := hF.diff.mul hE.diff
          bdd := by
            obtain ⟨D, hD⟩ := hE.bdd
            exact ⟨C * D, fun z hz => by
              rw [norm_mul]; exact mul_le_mul (hC z hz) (hD z hz) (norm_nonneg _) hC0⟩
          bot := fun t => by rw [hF.bot, zero_mul]
          top := fun t => by rw [hF.top, hE.top] }
      have h3 := hJ.norm_le (C := C * Real.exp (-(N * β))) (fun t => by rw [norm_zero]; positivity)
        (fun t => by
          rw [norm_mul, norm_mul, ← Complex.ofReal_exp, Complex.norm_real,
            Real.norm_of_nonneg (Real.exp_pos _).le, norm_exp_mul_I, ofReal_im, mul_zero, neg_zero,
            Real.exp_zero, mul_one]
          exact mul_le_mul_of_nonneg_right (hq t) (Real.exp_pos _).le) (z := z) ⟨hz0, hz.le⟩
      rw [norm_mul, norm_exp_mul_I] at h3
      calc ‖F z‖ = ‖F z‖ * Real.exp (-(N * z.im)) * Real.exp (N * z.im) := by
            rw [mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero, mul_one]
        _ ≤ C * Real.exp (-(N * β)) * Real.exp (N * z.im) :=
            mul_le_mul_of_nonneg_right h3 (Real.exp_pos _).le
        _ = _ := by rw [mul_assoc, ← Real.exp_add]; congr 2; ring
    have h4 : Tendsto (fun N : ℕ => C * Real.exp (-(β - z.im) * N)) atTop (𝓝 (C * 0)) :=
      tendsto_const_nhds.mul (Real.tendsto_exp_atBot.comp
        (tendsto_natCast_atTop_atTop.const_mul_atTop_of_neg (by linarith)))
    rw [mul_zero] at h4
    exact norm_le_zero_iff.1 (ge_of_tendsto' h4 h2)
  -- on the top line, by continuity
  have h5 : Tendsto (fun s : ℝ => F (t + s * I)) (𝓝[Ico 0 β] β) (𝓝 (F (t + β * I))) := by
    have h6 : ContinuousWithinAt F (im ⁻¹' Icc 0 β) (t + β * I) := hF.cont _ (by simp [hβ.le])
    refine h6.tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
    · exact ((by fun_prop : Continuous fun s : ℝ => (t + s * I : ℂ)).tendsto β).mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with s hs
      simpa using ⟨hs.1, hs.2.le⟩
  haveI : (𝓝[Ico 0 β] β).NeBot := by
    rw [← mem_closure_iff_nhdsWithin_neBot, closure_Ico hβ.ne]; exact ⟨hβ.le, le_rfl⟩
  have h7 : Tendsto (fun s : ℝ => F (t + s * I)) (𝓝[Ico 0 β] β) (𝓝 0) := by
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [self_mem_nhdsWithin] with s hs
    exact (h1 _ (by simpa using hs.1) (by simpa using hs.2)).symm
  rw [← hF.top]
  exact tendsto_nhds_unique h5 h7

/-- **Boundary values that are multiples of one exponential.** -/
theorem Joins.eq_of_exp (hβ : 0 < β) {c d : ℂ} {l : ℝ}
    (hF : Joins β (fun t => c * cexp (l * t * I)) (fun t => d * cexp (l * t * I)) F) :
    d = c * (Real.exp (-(l * β)) : ℝ) := by
  have h1 := hF.sub ((joins_exp l).const_mul c)
  simp only [sub_self] at h1
  have h2 := h1.eq_zero hβ 0
  simp only [ofReal_zero, mul_zero, zero_mul, Complex.exp_zero, mul_one, sub_eq_zero] at h2
  rw [h2, Complex.ofReal_exp]

end BostConnes
