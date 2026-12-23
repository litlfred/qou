import QOU.Transcendental.BraidKnotOctonion.Clausen.AbsDeviationLe
import QOU.Transcendental.BraidKnotOctonion.Clausen.TendstoMasterError
import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenEqOnCl2
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinEndpoint

/-!
# The growth of quantum factorials at a root of unity

At `q = exp(2πi/n)` the quantum integer `{j} = q^{j/2} - q^{-j/2}` has absolute value
`2 |sin(πj/n)|`. For `k < 2n` the product `{1} ⋯ {k}`, without the factor `{n}` that vanishes, grows
like `exp(-(n/π) Λ(πk/n))`, uniformly in `k`.

Archimedean step: T3 exists_factorial_growth

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.6 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

/-- The absolute value of `{1} ⋯ {k}` at `exp(2πi/n)`, without the factor `{n}`. -/
noncomputable def regFact (n k : ℕ) : ℝ :=
  ∏ j ∈ Finset.range k, if j + 1 = n then 1 else 2 * |sin (π * (j + 1) / n)|

theorem regFact_nonneg (n k : ℕ) : 0 ≤ regFact n k :=
  Finset.prod_nonneg fun j _ => by split_ifs <;> positivity

theorem regFact_factor_pos {n j : ℕ} (hj : j + 1 < 2 * n) :
    0 < if j + 1 = n then (1 : ℝ) else 2 * |sin (π * (j + 1) / n)| := by
  split_ifs with h
  · exact one_pos
  have hn : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  refine mul_pos two_pos (abs_pos.2 fun h0 => ?_)
  obtain ⟨m, hm⟩ := sin_eq_zero_iff.1 h0
  have h1 : (m : ℝ) * n = (j + 1 : ℕ) := by
    push_cast
    field_simp at hm
    linarith
  have h2 : m * n = (j + 1 : ℕ) := by exact_mod_cast h1
  have h3 : 0 < m := by
    by_contra h3
    nlinarith [(by exact_mod_cast (by omega : 0 < n) : (0 : ℤ) < n),
      (by exact_mod_cast Nat.succ_pos j : (0 : ℤ) < (j + 1 : ℕ))]
  have h4 : m < 2 := by
    by_contra h4
    have : (2 * n : ℤ) ≤ (j + 1 : ℕ) := by nlinarith [(by positivity : (0 : ℤ) ≤ n)]
    omega
  obtain rfl : m = 1 := by omega
  exact h (by omega)

theorem regFact_pos {n k : ℕ} (hk : k < 2 * n) : 0 < regFact n k :=
  Finset.prod_pos fun j hj => regFact_factor_pos (by have := Finset.mem_range.1 hj; omega)

theorem regFact_eq_zero {n k : ℕ} (hn : 0 < n) (hk : 2 * n ≤ k) : regFact n k = 0 := by
  refine Finset.prod_eq_zero (Finset.mem_range.2 (by omega : 2 * n - 1 < k)) ?_
  have h : (0 : ℝ) < n := by exact_mod_cast hn
  rw [if_neg (by omega)]
  have h1 : ((2 * n - 1 : ℕ) : ℝ) + 1 = 2 * n := by
    have : 2 * n - 1 + 1 = 2 * n := by omega
    exact_mod_cast this
  rw [h1, show π * (2 * (n : ℝ)) / n = 2 * π by field_simp, sin_two_pi]
  simp

theorem log_regFact {n k : ℕ} (hk : k < n) :
    log (regFact n k) = ∑ j ∈ Finset.Icc 1 k, log (2 * sin ((j : ℝ) * (π / n))) := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  rw [regFact, log_prod _ _ fun j hj =>
    (regFact_factor_pos (by have := Finset.mem_range.1 hj; omega)).ne']
  refine Finset.sum_nbij (· + 1) (fun j hj => ?_) (fun a _ b _ h => by simpa using h)
    (fun j hj => ?_) fun j hj => ?_
  · have := Finset.mem_range.1 hj
    exact Finset.mem_Icc.2 ⟨Nat.succ_pos j, this⟩
  · have := Finset.mem_Icc.1 (Finset.mem_coe.1 hj)
    exact ⟨j - 1, Finset.mem_coe.2 (Finset.mem_range.2 (by omega)), Nat.sub_add_cancel this.1⟩
  · have hj := Finset.mem_range.1 hj
    have h : ((j + 1 : ℕ) : ℝ) < n := by exact_mod_cast (by omega : j + 1 < n)
    push_cast at h ⊢
    rw [if_neg (show ¬j + 1 = n by omega), show π * ((j : ℝ) + 1) / n = (j + 1) * (π / n) by ring,
      abs_of_pos (sin_pos_of_pos_of_lt_pi (by positivity) ?_)]
    rw [← mul_div_assoc, div_lt_iff₀ hn]
    nlinarith [pi_pos]

theorem regFact_add {n k : ℕ} (hn : 0 < n) (hk : k < n) :
    regFact n (n + k) = regFact n (n - 1) * regFact n k := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  rw [regFact, Finset.prod_range_add, show n = n - 1 + 1 by omega, Finset.prod_range_succ]
  simp only [show n - 1 + 1 = n by omega, if_true, mul_one]
  congr 1
  refine Finset.prod_congr rfl fun j hj => ?_
  have := Finset.mem_range.1 hj
  rw [if_neg (by omega), if_neg (by omega)]
  push_cast
  rw [show π * ((n : ℝ) + j + 1) / n = π * (j + 1) / n + π by field_simp; ring, sin_add_pi, abs_neg]

/-- **Quantum factorials grow at the rate `-Λ`**, uniformly. -/
theorem exists_factorial_growth : ∃ e : ℕ → ℝ, Tendsto e atTop (𝓝 0) ∧
    ∀ᶠ n in atTop, ∀ k < 2 * n, |π / n * log (regFact n k) + Lob (π * k / n)| ≤ e n := by
  let E : ℕ → ℝ := fun N => |(-QOU.Knot.clausen (2 * (π / N)) / 2)|
    + (π / N) * |log (2 * sin (π / N))| + 7 * ((π / N) * (|log (2 * sin (π / N))| + log 2))
  have hE : Tendsto E atTop (𝓝 0) := QOU.Knot.tendsto_master_error
  have hE0 : ∀ n, 0 ≤ E n := fun n => by have := log_nonneg one_le_two; positivity
  have hl : Tendsto (fun n : ℕ => π * (log n / n)) atTop (𝓝 0) := by
    simpa using ((isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp
      tendsto_natCast_atTop_atTop).const_mul π
  have key : ∀ n, 4 ≤ n → ∀ k < n, |π / n * log (regFact n k) + Lob (π * k / n)| ≤ E n := by
    intro n hn k hk
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · simpa [regFact] using hE0 n
    rw [log_regFact hk]
    have h := QOU.Knot.abs_deviation_le hn hk0 (by omega)
    have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
    have hkn : (k : ℝ) < n := by exact_mod_cast hk
    rw [QOU.Knot.clausen_eqOn_Cl_2 ⟨by positivity, by
      rw [← mul_div_assoc, ← mul_div_assoc, div_lt_iff₀ hn0]; nlinarith [pi_pos]⟩] at h
    convert h using 2
    rw [show π * (k : ℝ) / n = k * (π / n) by ring, Lob]
    ring
  refine ⟨fun n => E n + π * (log n / n), by simpa using hE.add hl, ?_⟩
  filter_upwards [eventually_ge_atTop 4] with n hn k hk
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hln : 0 ≤ π * (log n / n) := by
    have : 0 ≤ log (n : ℝ) := log_nonneg (by exact_mod_cast (by omega : 1 ≤ n))
    positivity
  rcases lt_or_ge k n with hkn | hkn
  · linarith [key n hn k hkn]
  obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le hkn
  have hi : i < n := by omega
  have h1 : log (regFact n (n - 1)) = log n := by
    rw [log_regFact (by omega), ← QOU.Knot.FigureEightVolume.sum_log_two_sin_endpoint
      (by omega : n ≠ 0)]
    refine Finset.sum_congr ?_ fun j _ => by rw [mul_div_assoc]
    ext j
    simp only [Finset.mem_Icc, Finset.mem_Ico]
    omega
  rw [regFact_add (by omega) hi, log_mul (regFact_pos (by omega)).ne' (regFact_pos (by omega)).ne',
    h1, show π * ((n + i : ℕ) : ℝ) / n = π * i / n + π by push_cast; field_simp; ring,
    IdealTetrahedronConcavity.Lob_add_pi,
    show π / n * (log n + log (regFact n i)) + Lob (π * i / n) =
      (π / n * log (regFact n i) + Lob (π * i / n)) + π * (log n / n) by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_of_nonneg hln]
  linarith [key n hn i hi]

end QOU.HyperbolicVolume.TruncatedTetrahedron
