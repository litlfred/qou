import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJFactor
import Mathlib.Analysis.SpecialFunctions.Complex.Analytic

/-!
# The evaluation of the 6j-symbol at a root of unity

The leading coefficient of the square of the `6j`-symbol at `q = exp(2πi/n)` has as absolute value
a product of sines times the square of a sum of products of sines.

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, the proof of Theorem 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Finset Filter Topology

/-- The root `exp(πi/n)`. -/
noncomputable def root (n : ℕ) : ℂ := Complex.exp (Real.pi * Complex.I / n)

theorem root_pow_sub (n j : ℕ) :
    root n ^ j - (root n ^ j)⁻¹ = Complex.I * (2 * Real.sin (Real.pi * j / n) : ℝ) := by
  rw [root, ← Complex.exp_nat_mul, ← Complex.exp_neg,
    show (j : ℂ) * (Real.pi * Complex.I / n) = ((Real.pi * j / n : ℝ) : ℂ) * Complex.I by
      push_cast; ring, ← neg_mul, Complex.exp_mul_I, Complex.exp_mul_I]
  push_cast
  rw [Complex.cos_neg, Complex.sin_neg]
  ring

theorem cFact_root_lt {n k : ℕ} (hk : k < n) :
    cFact n (root n) k = Complex.I ^ k * regFact n k := by
  have hn : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hI : Complex.I ^ k = ∏ _j ∈ range k, Complex.I := by simp
  rw [cFact, regFact, Complex.ofReal_prod, hI, ← prod_mul_distrib]
  refine prod_congr rfl fun j hj => ?_
  have hj := mem_range.1 hj
  have h : ((j : ℝ) + 1) < n := by exact_mod_cast (by omega : j + 1 < n)
  rw [if_neg (by omega), if_neg (by omega), root_pow_sub, abs_of_pos]
  · push_cast
    ring
  refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
  rw [div_lt_iff₀ hn]
  nlinarith [Real.pi_pos]

theorem cFact_root_ge {n k : ℕ} (hn : 0 < n) (hk : n ≤ k) :
    cFact n (root n) k = Complex.I ^ (k - 1) * (-1) ^ (k - n) * regFact n k := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  induction k, hk using Nat.le_induction with
  | base =>
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
    have h := cFact_root_lt (Nat.lt_succ_self m)
    rw [cFact, regFact, prod_range_succ, prod_range_succ]
    simpa [cFact, regFact] using h
  | succ k hk ih =>
    have h1 : cFact n (root n) (k + 1) =
        cFact n (root n) k * (root n ^ (k + 1) - (root n ^ (k + 1))⁻¹) := by
      rw [cFact, prod_range_succ, if_neg (by omega)]
      rfl
    have h2 : regFact n (k + 1) = regFact n k * (2 * |Real.sin (Real.pi * (k + 1) / n)|) := by
      rw [regFact, prod_range_succ, if_neg (by omega)]
      rfl
    rcases lt_or_ge (k + 1) (2 * n) with h | h
    · have hs : Real.sin (Real.pi * (k + 1) / n) < 0 := by
        have a : ((k : ℝ) + 1) < 2 * n := by exact_mod_cast h
        have b : (n : ℝ) < k + 1 := by exact_mod_cast Nat.lt_succ_of_le hk
        rw [← neg_pos, ← Real.sin_sub_pi]
        refine Real.sin_pos_of_pos_of_lt_pi ?_ ?_
        · rw [sub_pos, lt_div_iff₀ hn']
          nlinarith [Real.pi_pos]
        · rw [sub_lt_iff_lt_add, div_lt_iff₀ hn']
          nlinarith [Real.pi_pos]
      rw [h1, h2, ih, root_pow_sub, abs_of_neg hs, show k + 1 - 1 = k - 1 + 1 by omega,
        show k + 1 - n = k - n + 1 by omega, pow_succ, pow_succ]
      push_cast
      ring
    · rw [regFact_eq_zero hn h, Complex.ofReal_zero, mul_zero]
      refine prod_eq_zero (mem_range.2 (by omega : 2 * n - 1 < k + 1)) ?_
      rw [if_neg (by omega), show 2 * n - 1 + 1 = 2 * n by omega, root_pow_sub]
      push_cast
      rw [show (Real.pi : ℂ) * (2 * n) / n = 2 * Real.pi by
        field_simp [(by exact_mod_cast hn.ne' : (n : ℂ) ≠ 0)], Complex.sin_two_pi]
      simp

/-- The absolute value of the term of the sum in the `6j`-symbol. -/
noncomputable def absTerm (n : ℕ) (c : Fin 6 → ℕ) (z : ℕ) : ℝ :=
  regFact n (z + 1) / ((∏ i, regFact n (z - halfSum (c ∘ triple i))) *
    ∏ i, regFact n (quadSum c i - z))

/-- **All terms of the sum have the same phase.** -/
theorem racahTerm_root {n : ℕ} (hn : 0 < n) {c : Fin 6 → ℕ}
    (hc : ∀ i, Admissible (c ∘ triple i)) (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n) {z : ℕ} (hz : z ∈ racahRange c) :
    racahTerm n (root n) c z = (-1) ^ (n + 1) * (absTerm n c z : ℂ) := by
  obtain ⟨-, hz1, hz2⟩ := mem_filter.1 hz
  have e1 : ∀ i, cFact n (root n) (z - halfSum (c ∘ triple i)) =
      Complex.I ^ (z - halfSum (c ∘ triple i)) * regFact n (z - halfSum (c ∘ triple i)) :=
    fun i => cFact_root_lt (by have := h2 i 0; have := hz2 0; have := h1 i; omega)
  have e2 : ∀ i, cFact n (root n) (quadSum c i - z) =
      Complex.I ^ (quadSum c i - z) * regFact n (quadSum c i - z) :=
    fun i => cFact_root_lt (by have := h2 0 i; have := hz1 0; have := h1 0; omega)
  have hle : n ≤ z + 1 := by have := h1 0; have := hz1 0; omega
  have e4 : (-1 : ℂ) ^ z * (-1) ^ (z + 1 - n) = (-1) ^ (n + 1) := by
    obtain ⟨m, hm⟩ := Nat.exists_eq_add_of_le hle
    rw [show z + 1 - n = m by omega, ← pow_add]
    exact (Nat.even_or_odd (n + 1)).elim
      (fun h => by rw [h.neg_one_pow, Even.neg_one_pow]; grind)
      (fun h => by rw [h.neg_one_pow, Odd.neg_one_pow]; grind)
  simp only [racahTerm, e1, e2, prod_mul_distrib]
  rw [prod_pow_eq_pow_sum, prod_pow_eq_pow_sum, mul_mul_mul_comm, ← pow_add,
    sum_sub (sum_half hc).1 hz1 hz2, cFact_root_ge hn hle, Nat.add_sub_cancel, absTerm, ← e4]
  push_cast
  have hI : Complex.I ^ z ≠ 0 := pow_ne_zero _ Complex.I_ne_zero
  field_simp

/-- The absolute value of the evaluation of the square of the `6j`-symbol. -/
noncomputable def absSixJ (n : ℕ) (c : Fin 6 → ℕ) : ℝ :=
  (2 * Real.sin (Real.pi / n)) ^ 2 * (∏ i, (∏ j, regFact n (excess (c ∘ triple i) j)) /
    regFact n (halfSum (c ∘ triple i) + 1)) * (∑ z ∈ racahRange c, absTerm n c z) ^ 2 / (n : ℝ) ^ 2

theorem norm_cFact_root {n : ℕ} (hn : 0 < n) (k : ℕ) : ‖cFact n (root n) k‖ = regFact n k := by
  rcases lt_or_ge k n with h | h
  · rw [cFact_root_lt h]
    simp [abs_of_nonneg (regFact_nonneg n k)]
  · rw [cFact_root_ge hn h]
    simp [abs_of_nonneg (regFact_nonneg n k)]

theorem absTerm_nonneg (n : ℕ) (c : Fin 6 → ℕ) (z : ℕ) : 0 ≤ absTerm n c z :=
  div_nonneg (regFact_nonneg _ _) (mul_nonneg (prod_nonneg fun _ _ => regFact_nonneg _ _)
    (prod_nonneg fun _ _ => regFact_nonneg _ _))

theorem exp_mem_slitPlane {n : ℕ} (hn : 3 ≤ n) :
    Complex.exp (2 * Real.pi * Complex.I / n) ∈ Complex.slitPlane ∧
      Complex.exp (2 * Real.pi * Complex.I / n) ^ (1 / 2 : ℂ) = root n := by
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have h0 : (0 : ℝ) < n := by linarith
  have e : 2 * Real.pi * Complex.I / n = ((2 * Real.pi / n : ℝ) : ℂ) * Complex.I := by
    push_cast
    ring
  have h1 : 2 * Real.pi / n < Real.pi := by
    rw [div_lt_iff₀ h0]
    nlinarith [Real.pi_pos]
  have h2 : 0 < 2 * Real.pi / n := by positivity
  have hl : Complex.log (Complex.exp (2 * Real.pi * Complex.I / n)) =
      2 * Real.pi * Complex.I / n := by
    rw [e]
    refine Complex.log_exp ?_ ?_ <;> simp only [Complex.im_ofReal_mul,
      Complex.I_im, mul_one] <;> linarith
  refine ⟨?_, ?_⟩
  · rw [Complex.mem_slitPlane_iff_arg]
    refine ⟨?_, Complex.exp_ne_zero _⟩
    rw [← Complex.log_im, hl, e]
    simp only [Complex.im_ofReal_mul, Complex.I_im, mul_one]
    exact h1.ne
  · rw [Complex.cpow_def_of_ne_zero (Complex.exp_ne_zero _), hl, root]
    congr 1
    ring

/-- The vanishing factor `r^n - r⁻ⁿ` has a simple zero with derivative of absolute value `n`. -/
theorem exists_vanishing {n : ℕ} {q₀ : ℂ} (hslit : q₀ ∈ Complex.slitPlane)
    (hroot : q₀ ^ (1 / 2 : ℂ) = root n) (hq1 : q₀ ^ n = 1) (hqn : ‖q₀‖ = 1) :
    ∃ G : ℂ → ℂ, AnalyticAt ℂ G q₀ ∧ ‖G q₀‖ = n ∧ ∀ᶠ q in 𝓝 q₀,
      (q ^ (1 / 2 : ℂ)) ^ n - ((q ^ (1 / 2 : ℂ)) ^ n)⁻¹ = (q - q₀) * G q := by
  have hrn : ‖root n‖ = 1 := by
    rw [root, show (Real.pi : ℂ) * Complex.I / n = ((Real.pi / n : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.norm_exp_ofReal_mul_I]
  let ρ : ℂ → ℂ := fun q => q ^ (1 / 2 : ℂ)
  have hρq : ρ q₀ = root n := hroot
  have hρ : AnalyticAt ℂ ρ q₀ := AnalyticAt.cpow analyticAt_id analyticAt_const hslit
  have hρ0 : ρ q₀ ≠ 0 := by
    rw [hρq]
    exact Complex.exp_ne_zero _
  let G : ℂ → ℂ := fun q => (∑ i ∈ range n, q ^ i * q₀ ^ (n - 1 - i)) / ρ q ^ n
  have hG : AnalyticAt ℂ G q₀ :=
    (Finset.analyticAt_fun_sum _ fun i _ => (analyticAt_id.pow i).mul analyticAt_const).div
      (hρ.pow n) (pow_ne_zero _ hρ0)
  have hGn : ‖G q₀‖ = n := by
    have : ∑ i ∈ range n, q₀ ^ i * q₀ ^ (n - 1 - i) = n * q₀ ^ (n - 1) := by
      rw [sum_congr rfl fun i hi => by
        rw [← pow_add, show i + (n - 1 - i) = n - 1 by have := mem_range.1 hi; omega]]
      simp
    change ‖(∑ i ∈ range n, q₀ ^ i * q₀ ^ (n - 1 - i)) / ρ q₀ ^ n‖ = n
    rw [this, hρq, norm_div, norm_mul, norm_pow, norm_pow, hqn, hrn]
    simp
  refine ⟨G, hG, hGn, ?_⟩
  filter_upwards [hρ.continuousAt.eventually_ne hρ0] with q hq3
  have hsq : ρ q ^ 2 = q := by
    change (q ^ (1 / 2 : ℂ)) ^ 2 = q
    rw [← Complex.cpow_nat_mul]
    norm_num
  change ρ q ^ n - (ρ q ^ n)⁻¹ = _
  have hp : ρ q ^ n ≠ 0 := pow_ne_zero _ hq3
  change _ = (q - q₀) * ((∑ i ∈ range n, q ^ i * q₀ ^ (n - 1 - i)) / ρ q ^ n)
  rw [← mul_div_assoc, mul_comm (q - q₀), geom_sum₂_mul, hq1, eq_div_iff hp, sub_mul,
    inv_mul_cancel₀ hp, ← mul_pow, ← pow_two, hsq]

/-- The regular part of the square of the `6j`-symbol. -/
theorem exists_regular {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (hc : ∀ i, Admissible (c ∘ triple i)) (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) {q₀ : ℂ} (hslit : q₀ ∈ Complex.slitPlane)
    (hroot : q₀ ^ (1 / 2 : ℂ) = root n) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g q₀ ∧ ‖g q₀‖ * ((n : ℝ)⁻¹) ^ 2 = absSixJ n c ∧ ∀ᶠ q in 𝓝 q₀,
      (q ^ (1 / 2 : ℂ)) ^ n - ((q ^ (1 / 2 : ℂ)) ^ n)⁻¹ ≠ 0 → sixJSq (q ^ (1 / 2 : ℂ)) c =
        g q * (((q ^ (1 / 2 : ℂ)) ^ n - ((q ^ (1 / 2 : ℂ)) ^ n)⁻¹)⁻¹) ^ 2 := by
  have hn0 : 0 < n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
  have hsin : 0 < Real.sin (Real.pi / n) := by
    refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
    rw [div_lt_iff₀ hnR]
    have : (3 : ℝ) ≤ n := by exact_mod_cast hn
    nlinarith [Real.pi_pos]
  have hd : ‖root n - (root n)⁻¹‖ = 2 * Real.sin (Real.pi / n) := by
    have := root_pow_sub n 1
    rw [pow_one, Nat.cast_one, mul_one] at this
    rw [this, norm_mul, Complex.norm_I, one_mul, Complex.norm_real, Real.norm_of_nonneg]
    positivity
  let ρ : ℂ → ℂ := fun q => q ^ (1 / 2 : ℂ)
  have hρq : ρ q₀ = root n := hroot
  have hρ : AnalyticAt ℂ ρ q₀ := AnalyticAt.cpow analyticAt_id analyticAt_const hslit
  have hρ0 : ρ q₀ ≠ 0 := by
    rw [hρq]
    exact Complex.exp_ne_zero _
  have hF : ∀ k, AnalyticAt ℂ (fun q => cFact n (ρ q) k) q₀ := fun k => by
    refine Finset.analyticAt_fun_prod _ fun j _ => ?_
    split_ifs
    · exact analyticAt_const
    · exact (hρ.pow _).sub ((hρ.pow _).inv (pow_ne_zero _ hρ0))
  have hFn : ∀ k, k < 2 * n → cFact n (ρ q₀) k ≠ 0 := fun k hk => by
    rw [hρq, ← norm_ne_zero_iff, norm_cFact_root hn0]
    exact (regFact_pos hk).ne'
  have hD : AnalyticAt ℂ (fun q => ρ q - (ρ q)⁻¹) q₀ := hρ.sub (hρ.inv hρ0)
  have hT : ∀ z ∈ racahRange c, AnalyticAt ℂ (fun q => racahTerm n (ρ q) c z) q₀ := by
    intro z hz
    obtain ⟨-, hz1, hz2⟩ := mem_filter.1 hz
    refine (analyticAt_const.mul (hF _)).div ((Finset.analyticAt_fun_prod _ fun i _ => hF _).mul
      (Finset.analyticAt_fun_prod _ fun i _ => hF _)) (mul_ne_zero
        (prod_ne_zero_iff.2 fun i _ => hFn _ ?_) (prod_ne_zero_iff.2 fun i _ => hFn _ ?_))
    · have := h2 i 0
      have := hz2 0
      omega
    · have := h2 0 i
      have := hz1 0
      omega
  let g : ℂ → ℂ := fun q => (ρ q - (ρ q)⁻¹) ^ 2 *
    (∏ i, (∏ j, cFact n (ρ q) (excess (c ∘ triple i) j)) /
      cFact n (ρ q) (halfSum (c ∘ triple i) + 1)) *
        ((Complex.I ^ (∑ i, c i))⁻¹ * ∑ z ∈ racahRange c, racahTerm n (ρ q) c z) ^ 2
  have hg : AnalyticAt ℂ g q₀ :=
    ((hD.pow 2).mul (Finset.analyticAt_fun_prod _ fun i _ =>
      (Finset.analyticAt_fun_prod _ fun j _ => hF _).div (hF _) (hFn _ (h1' i)))).mul
        ((analyticAt_const.mul (Finset.analyticAt_fun_sum _ hT)).pow 2)
  have hD0 : ρ q₀ - (ρ q₀)⁻¹ ≠ 0 := by
    rw [hρq, ← norm_ne_zero_iff, hd]
    positivity
  refine ⟨g, hg, ?_, ?_⟩
  · have hs : ∑ z ∈ racahRange c, racahTerm n (root n) c z =
        (-1) ^ (n + 1) * ((∑ z ∈ racahRange c, absTerm n c z : ℝ) : ℂ) := by
      rw [Complex.ofReal_sum, mul_sum]
      exact sum_congr rfl fun z hz => racahTerm_root hn0 hc h1 h2 hz
    simp only [g, hρq, hs, norm_mul, norm_pow, norm_prod, norm_div, norm_cFact_root hn0, hd,
      norm_inv, Complex.norm_I, one_pow, inv_one, one_mul, norm_neg, norm_one, Complex.norm_real,
      Real.norm_of_nonneg (sum_nonneg fun z _ => absTerm_nonneg n c z), absSixJ]
    ring
  · filter_upwards [hD.continuousAt.eventually_ne hD0] with q hq hu
    exact sixJSq_eq hn0 hc h1 h2 h3 hq hu

theorem trailingCoeff_of_simple_zero {f u g G : ℂ → ℂ} {q₀ : ℂ} (hg : AnalyticAt ℂ g q₀)
    (hG : AnalyticAt ℂ G q₀) (hg0 : g q₀ ≠ 0) (hG0 : G q₀ ≠ 0)
    (hu : ∀ᶠ q in 𝓝 q₀, u q = (q - q₀) * G q)
    (hf : ∀ᶠ q in 𝓝 q₀, u q ≠ 0 → f q = g q * (u q)⁻¹ ^ 2) :
    meromorphicTrailingCoeffAt f q₀ = g q₀ * (G q₀)⁻¹ ^ 2 := by
  refine AnalyticAt.meromorphicTrailingCoeffAt_of_ne_zero_of_eq_nhdsNE (n := -2)
    (g := fun q => g q * (G q)⁻¹ ^ 2) (hg.mul ((hG.inv hG0).pow 2))
    (mul_ne_zero hg0 (pow_ne_zero _ (inv_ne_zero hG0))) ?_
  filter_upwards [self_mem_nhdsWithin, nhdsWithin_le_nhds hu, nhdsWithin_le_nhds hf,
    nhdsWithin_le_nhds (hG.continuousAt.eventually_ne hG0)] with q hq hq1 hq2 hq3
  rw [hq1] at hq2
  rw [hq2 (mul_ne_zero (sub_ne_zero.2 hq) hq3), smul_eq_mul, zpow_neg, mul_inv, mul_pow, inv_pow,
    inv_pow]
  norm_cast
  ring

theorem absSixJ_ne_zero {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) (hS : ∑ z ∈ racahRange c, absTerm n c z ≠ 0) :
    absSixJ n c ≠ 0 := by
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hsin : 0 < Real.sin (Real.pi / n) := by
    refine Real.sin_pos_of_pos_of_lt_pi (by positivity) ?_
    rw [div_lt_iff₀ (by linarith)]
    nlinarith [Real.pi_pos]
  exact div_ne_zero (mul_ne_zero (mul_ne_zero (by positivity) (prod_ne_zero_iff.2 fun i _ =>
    div_ne_zero (prod_ne_zero_iff.2 fun j _ =>
      (regFact_pos (lt_of_lt_of_le (h3 i j) (by omega))).ne')
        (regFact_pos (h1' i)).ne')) (pow_ne_zero _ hS)) (by positivity)

/-- **The evaluation of the square of the `6j`-symbol** at `exp(2πi/n)`. -/
theorem norm_trailingCoeff {n : ℕ} (hn : 3 ≤ n) {c : Fin 6 → ℕ}
    (hc : ∀ i, Admissible (c ∘ triple i)) (h1 : ∀ i, n ≤ halfSum (c ∘ triple i) + 1)
    (h1' : ∀ i, halfSum (c ∘ triple i) + 1 < 2 * n)
    (h2 : ∀ i j, quadSum c j < halfSum (c ∘ triple i) + n)
    (h3 : ∀ i j, excess (c ∘ triple i) j < n) (hS : ∑ z ∈ racahRange c, absTerm n c z ≠ 0) :
    ‖meromorphicTrailingCoeffAt (fun q : ℂ => sixJSq (q ^ (1 / 2 : ℂ)) c)
      (Complex.exp (2 * Real.pi * Complex.I / n))‖ = absSixJ n c := by
  have hn0 : n ≠ 0 := by omega
  obtain ⟨hslit, hroot⟩ := exp_mem_slitPlane hn
  have hq1 : Complex.exp (2 * Real.pi * Complex.I / n) ^ n = 1 := by
    rw [← Complex.exp_nat_mul, mul_div_cancel₀ _ (by exact_mod_cast hn0), Complex.exp_two_pi_mul_I]
  have hqn : ‖Complex.exp (2 * Real.pi * Complex.I / n)‖ = 1 := by
    rw [show 2 * Real.pi * Complex.I / n = ((2 * Real.pi / n : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.norm_exp_ofReal_mul_I]
  obtain ⟨G, hG, hGn, hGu⟩ := exists_vanishing hslit hroot hq1 hqn
  obtain ⟨g, hg, hgn, hgu⟩ := exists_regular hn hc h1 h1' h2 h3 hslit hroot
  have hG0 : G (Complex.exp (2 * Real.pi * Complex.I / n)) ≠ 0 :=
    norm_ne_zero_iff.1 (by rw [hGn]; exact_mod_cast hn0)
  have hg0 : g (Complex.exp (2 * Real.pi * Complex.I / n)) ≠ 0 := by
    refine norm_ne_zero_iff.1 (left_ne_zero_of_mul (b := ((n : ℝ)⁻¹) ^ 2) ?_)
    rw [hgn]
    exact absSixJ_ne_zero hn h1' h3 hS
  rw [trailingCoeff_of_simple_zero hg hG hg0 hG0 hGu hgu, norm_mul, norm_pow, norm_inv, hGn, hgn]

end QOU.HyperbolicVolume.TruncatedTetrahedron
