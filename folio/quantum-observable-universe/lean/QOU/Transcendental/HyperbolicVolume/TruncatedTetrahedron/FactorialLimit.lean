import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.FactorialGrowth

/-!
# The growth rate of one quantum factorial, and of a sum of positive terms

Archimedean step: T3 tendsto_log_regFact

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemmas 3.7 and 3.11.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky

/-- If `kₙ / n → κ` and `kₙ < 2n`, then `(π/n) log |{kₙ}!| → -Λ(πκ)`. -/
theorem tendsto_log_regFact {k : ℕ → ℕ} {κ : ℝ} (hk : ∀ᶠ n in atTop, k n < 2 * n)
    (h : Tendsto (fun n : ℕ => (k n : ℝ) / n) atTop (𝓝 κ)) :
    Tendsto (fun n : ℕ => π / n * log (regFact n (k n))) atTop (𝓝 (-Lob (π * κ))) := by
  obtain ⟨e, he, H⟩ := exists_factorial_growth
  have h1 : Tendsto (fun n : ℕ => π / n * log (regFact n (k n)) + Lob (π * k n / n)) atTop
      (𝓝 0) := by
    refine squeeze_zero_norm' ?_ he
    filter_upwards [H, hk] with n hn hkn using hn _ hkn
  have h2 : Tendsto (fun n : ℕ => Lob (π * k n / n)) atTop (𝓝 (Lob (π * κ))) := by
    refine (IdealTetrahedronConcavity.continuous_Lob.tendsto _).comp ?_
    simpa only [mul_div_assoc] using h.const_mul π
  simpa using h1.sub h2

/-- **The largest term decides** the exponential growth of a sum of polynomially many terms. -/
theorem tendsto_log_sum {R : ℕ → Finset ℕ} {w : ℕ → ℕ → ℝ} {M : ℝ}
    (h0 : ∀ n z, 0 ≤ w n z) (hR : ∀ᶠ n in atTop, (R n).card ≤ 3 * n)
    (hup : ∀ δ > 0, ∀ᶠ n : ℕ in atTop, ∀ z ∈ R n, w n z ≤ exp (n / π * (M + δ)))
    (hlo : ∀ δ > 0, ∀ᶠ n : ℕ in atTop, ∃ z ∈ R n, exp (n / π * (M - δ)) ≤ w n z) :
    Tendsto (fun n : ℕ => π / n * log (∑ z ∈ R n, w n z)) atTop (𝓝 M) := by
  have hl : Tendsto (fun n : ℕ => π * (log (3 * n) / n)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun n : ℕ => log (n : ℝ) / n) atTop (𝓝 0) :=
      (isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp tendsto_natCast_atTop_atTop
    have h2 := ((tendsto_const_div_atTop_nhds_zero_nat (log 3)).add h1).const_mul π
    rw [add_zero, mul_zero] at h2
    refine h2.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with n hn
    rw [log_mul (by norm_num) (by exact_mod_cast hn.ne'), add_div]
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [hup (ε / 2) (by positivity), hlo (ε / 2) (by positivity), hR,
    eventually_gt_atTop 0, hl.eventually_lt_const (by positivity : (0 : ℝ) < ε / 2)]
    with n h1 ⟨z, hz, h2⟩ h3 hn h4
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hS : exp (n / π * (M - ε / 2)) ≤ ∑ z ∈ R n, w n z :=
    h2.trans (Finset.single_le_sum (fun z _ => h0 n z) hz)
  have hS' : ∑ z ∈ R n, w n z ≤ 3 * n * exp (n / π * (M + ε / 2)) := by
    refine (Finset.sum_le_card_nsmul _ _ _ h1).trans ?_
    rw [nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast h3) (exp_pos _).le
  have hpos := (exp_pos _).trans_le hS
  have l1 := (le_log_iff_exp_le hpos).2 hS
  have l2 := log_le_log hpos hS'
  rw [log_mul (by positivity) (exp_ne_zero _), log_exp] at l2
  have hpn : 0 < π / n := by positivity
  have m1 := mul_le_mul_of_nonneg_left l1 hpn.le
  have m2 := mul_le_mul_of_nonneg_left l2 hpn.le
  have e1 : ∀ x : ℝ, π / n * (n / π * x) = x := fun x => by field_simp
  have e2 : π / n * log (3 * n) = π * (log (3 * n) / n) := by ring
  rw [e1] at m1
  rw [mul_add, e1, e2] at m2
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

end QOU.HyperbolicVolume.TruncatedTetrahedron
