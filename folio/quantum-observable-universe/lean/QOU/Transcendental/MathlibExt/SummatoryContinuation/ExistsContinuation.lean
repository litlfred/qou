import QOU.Transcendental.MathlibExt.SummatoryContinuation.HasMellinMax
import QOU.Transcendental.MathlibExt.SummatoryContinuation.ContEqLSeries

/-!
# A Dirichlet series with linear summatory function

It has at most a simple pole at `1` and is otherwise holomorphic on `Re s > 0`, with linear growth
in `|Im s|`.

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 exists_continuation
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Filter Topology Asymptotics Set Complex MeasureTheory

/-- **A Dirichlet series with linear summatory function.** If `∑_{k ≤ n} f(k) = κ n + O(1)`, then
the Dirichlet series of `f` is `κ/(s - 1)` plus a function that is holomorphic on `Re s > 0` and
grows at most linearly in `|Im s|` on each closed half-plane inside. -/
theorem exists_continuation {f : ℕ → ℂ} {κ : ℂ} {B : ℝ}
    (hB : ∀ n : ℕ, ‖∑ k ∈ Finset.Icc 1 n, f k - κ * n‖ ≤ B) :
    ∃ E : ℂ → ℂ, DifferentiableOn ℂ E {s | 0 < s.re} ∧
      (∀ σ : ℝ, 0 < σ → ∃ C : ℝ, ∀ s : ℂ, σ ≤ s.re → ‖E s‖ ≤ C * (1 + |s.im|)) ∧
      ∀ s : ℂ, 1 < s.re → LSeriesSummable f s → LSeries f s = κ / (s - 1) + E s := by
  set S : ℝ → ℂ := fun t => ∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k
  set P : ℝ → ℂ := fun t => ((max (t - 1) 0 : ℝ) : ℂ)
  set D : ℝ → ℂ := fun t => S t - κ * P t
  have hB0 : 0 ≤ B := (norm_nonneg _).trans (hB 0)
  have hD0 : ∀ t < 1, D t = 0 := fun t ht => by
    simp [D, S, P, Nat.floor_eq_zero.2 ht, max_eq_right (sub_nonpos.2 ht.le)]
  set M := B + ‖κ‖
  have hD1 : ∀ t : ℝ, 1 ≤ t → ‖D t‖ ≤ M := fun t ht => by
    have e : D t = (∑ k ∈ Finset.Icc 1 ⌊t⌋₊, f k - κ * ⌊t⌋₊) + κ * ((⌊t⌋₊ - (t - 1) : ℝ) : ℂ) := by
      simp only [D, S, P, max_eq_left (sub_nonneg.2 ht)]; push_cast; ring
    have h1 := Nat.floor_le (by linarith : 0 ≤ t)
    have h2 := Nat.lt_floor_add_one t
    rw [e]
    refine (norm_add_le _ _).trans (add_le_add (hB _) ?_)
    rw [norm_mul, norm_real]
    refine mul_le_of_le_one_right (norm_nonneg _) ?_
    rw [Real.norm_eq_abs, abs_le]; constructor <;> linarith
  have hM : 0 ≤ M := by positivity
  have hDloc : LocallyIntegrableOn D (Ioi 0) := by
    refine LocallyIntegrableOn.sub ?_ ?_
    · have := locallyIntegrableOn_mul_sum_Icc f (m := 1) (a := 0) le_rfl (g := fun _ => (1 : ℂ))
        (locallyIntegrableOn_const _)
      simpa using this.mono_set Ioi_subset_Ici_self
    · exact (Continuous.locallyIntegrable (by fun_prop)).locallyIntegrableOn _
  have hDtop : D =O[atTop] fun t : ℝ => t ^ (-(0 : ℝ)) := by
    refine IsBigO.of_bound M ?_
    filter_upwards [eventually_ge_atTop 1] with t ht
    simpa using hD1 t ht
  have hDbot : ∀ b : ℝ, D =O[𝓝[>] 0] fun t : ℝ => t ^ (-b) := fun b => by
    refine IsBigO.of_bound 0 ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (Iio_mem_nhds one_pos)] with t ht
    simp [hD0 t ht]
  refine ⟨fun s => s * mellin D (-s), fun s hs => ?_, fun σ hσ => ?_, fun s hs hS => ?_⟩
  · suffices h : DifferentiableAt ℂ (mellin D) (-s) from
      (differentiableAt_id.mul (h.comp s (differentiable_neg s))).differentiableWithinAt
    exact mellin_differentiableAt_of_isBigO_rpow (a := 0) (b := -s.re - 1) hDloc hDtop
      (by simpa using hs) (hDbot _) (by simp)
  · refine ⟨M * (1 + 1 / σ), fun s hs => ?_⟩
    have hs0 : 0 < s.re := hσ.trans_le hs
    have hm : ‖mellin D (-s)‖ ≤ M / s.re := by
      have hv : ∀ t ∈ Ioi (0 : ℝ) \ Ici 1, (t : ℂ) ^ (-s - 1) • D t = 0 := fun t ht => by
        rw [hD0 t (not_le.1 ht.2), smul_zero]
      have he : mellin D (-s) = ∫ t : ℝ in Ioi 1, (t : ℂ) ^ (-s - 1) • D t :=
        (setIntegral_eq_of_subset_of_forall_diff_eq_zero measurableSet_Ioi
          (Ici_subset_Ioi.2 (zero_lt_one (α := ℝ))) hv).trans integral_Ici_eq_integral_Ioi
      rw [he]
      have hi : IntegrableOn (fun t : ℝ => t ^ (-s.re - 1)) (Ioi 1) :=
        integrableOn_Ioi_rpow_of_lt (by linarith) one_pos
      refine (norm_integral_le_of_norm_le (hi.const_mul M) ?_).trans ?_
      · refine (ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun t ht => ?_)
        have ht' : 1 < t := ht
        rw [norm_smul, norm_cpow_eq_rpow_re_of_pos (by linarith), mul_comm]
        simp only [sub_re, neg_re, one_re]
        gcongr
        exact hD1 t ht'.le
      · rw [integral_const_mul, integral_Ioi_rpow_of_lt (by linarith) one_pos]
        simp [div_eq_mul_inv]
    have hn : ‖s‖ ≤ s.re + |s.im| := by
      simpa [abs_of_pos hs0] using norm_le_abs_re_add_abs_im s
    rw [norm_mul]
    calc ‖s‖ * ‖mellin D (-s)‖ ≤ (s.re + |s.im|) * (M / s.re) := by gcongr
      _ = M * (1 + |s.im| * (1 / s.re)) := by field_simp
      _ ≤ M * (1 + |s.im| * (1 / σ)) := by gcongr
      _ ≤ M * (1 + 1 / σ) * (1 + |s.im|) := by
          rw [mul_assoc]; gcongr
          nlinarith [abs_nonneg s.im, one_div_pos.2 hσ]
  · have hO : (fun n : ℕ => ∑ k ∈ Finset.Icc 1 n, f k) =O[atTop] fun n : ℕ => (n : ℝ) ^ (1 : ℝ) := by
      refine IsBigO.of_bound M ?_
      filter_upwards [eventually_ge_atTop 1] with n hn
      have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have h := norm_add_le (∑ k ∈ Finset.Icc 1 n, f k - κ * n) (κ * n)
      rw [sub_add_cancel, norm_mul, Complex.norm_natCast] at h
      rw [Real.rpow_one, Real.norm_of_nonneg (by linarith)]
      nlinarith [hB n]
    have hP : HasMellin P (-s) (1 / (s - 1) - 1 / s) := hasMellin_max hs
    have hDm : MellinConvergent D (-s) := mellinConvergent_of_isBigO_rpow (a := 0)
      (b := -s.re - 1) hDloc hDtop (by simp; linarith) (hDbot _) (by simp)
    have hsplit : mellin S (-s) = mellin D (-s) + κ * (1 / (s - 1) - 1 / s) := by
      have h := hasMellin_add hDm (hP.1.const_smul κ)
      rw [mellin_const_smul, hP.2] at h
      rw [← smul_eq_mul, ← h.2]
      congr 1; ext t; simp [D, P]
    have h0 : s ≠ 0 := fun h => by simp [h] at hs; linarith
    have h1 : s - 1 ≠ 0 := fun h => by rw [sub_eq_zero.1 h] at hs; simp at hs
    rw [← cont_eq_LSeries hO zero_le_one hs hS, cont]
    change s * mellin S (-s) = _
    rw [hsplit]; field_simp; ring

end SummatoryContinuation
