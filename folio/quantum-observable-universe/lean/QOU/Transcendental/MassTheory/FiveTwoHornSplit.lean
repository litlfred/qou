/-
  5₂ HORN SPLIT — the modulus of every term of Ohtsuki's sum, exactly, and an
  unconditional per-level upper bound on the 5₂ Kashaev invariant.

  WHAT THIS PROVES (sorry-free, no measured values).

  Ohtsuki's form of the 5₂ Kashaev invariant (Ohtsuki 2016, eq. (7) after the
  `q ↦ q⁻¹` simplification recorded in `docs/audits/2026-12-04-five-two-formal-gaussian.md`) is

      O_N = N² ζ Σ_{i+j<N} ζ^{−ij} / ((ζ;ζ)_i (ζ;ζ)_j²),     ζ = e^{2πi/N}.

  1. Horn polar form (`qPochZ_polar`):
         (ζ;ζ)_n = (−i)ⁿ · w^{n(n+1)} · ∏_{j=1}^{n} 2 sin(jπ/N),   w = e^{iπ/(2N)}.
     Per factor this is `1 − e^{2iφ} = −i·2 sin φ·e^{iφ}`. So `|(ζ;ζ)_n|` is the
     horn product `sinProd N n`, and `sinProd N n ² = kashaevProd N n`, the 4₁
     Kashaev term (`sinProd_sq`).

  2. Phase × amplitude (`ohtsukiTerm_eq`, `ohtsukiSum_eq`):
         term(i,j) = i^{i+2j} · w^{Φ(i,j)} · N² / (S_i S_j²),
         Φ(i,j) = 4 − 4ij − i(i+1) − 2j(j+1) ∈ ℤ,
     with `S_k = sinProd N k > 0`. The phase is an explicit unit (a power of the
     8N-th root of unity w times a power of i); the amplitude is a positive real
     horn product. Every transcendental question about O_N is now a question
     about the phase sum: steepest descent of Σ i^{i+2j} w^{Φ} A_{ij}.

  3. Minimum of the horn product (`kashaevProd_ge_min`, `sinProd_ge_min`): for
     every k < N, `S_k ≥ s_N := S_{⌊N/6⌋}`. This is the unimodality of the 4₁
     terms (`KashaevArgmax`) read from below.

  4. Unconditional upper bound at every level (`norm_ohtsukiSum_le`):
         |O_N| ≤ N⁴ / s_N³,
     and with `kashaev_log_sum_asymptotic` (O(1/N²) explicit error),
         |O_N| ≤ N⁴ · exp((3N/π)Λ(π/6) − (3/2)(log(2N sin θ_N) + (π/6N)cot θ_N)
                          + (3/2)·err_N),     θ_N = ⌊N/6⌋π/N
     (`norm_ohtsukiSum_le_rate`). So the growth rate of |⟨5₂⟩_N| is at most
     3Λ(π/6)/π = 0.48460 per unit N. The true rate Vol(5₂)/2π = 0.45011 (Ohtsuki)
     is smaller: the gap 0.0345 is exactly the cancellation in the phase sum,
     which this file does not touch.

  WHAT IT DOES NOT DO. It does not prove that O_N equals the coloured Jones
  value J_N(5₂; ζ) in Masbaum's form (`AJFiveTwoAnnihilation`); that identity
  is Ohtsuki's and stays cited. It does not discharge `OhtsukiAsymptotic`
  (`FiveTwoOhtsukiBridge`): the residual is now the phase statement only.

  NUMERICS. `computations/probes/five_two_horn_split/probe.py` checks (1) and (2)
  to 1e-80 and the bound for N ≤ 160: log(bound)/N = 0.564 at N = 160 against
  log|O_N|/N = 0.495, both decreasing to 0.4846 and 0.4501.

  -- Ref: [ohtsuki2016] T. Ohtsuki, On the asymptotic expansion of the Kashaev invariant of the 5₂ knot, Quantum Topol. 7 (2016)
  -- Ref: [leitner2026] QOU/Transcendental/BraidKnotOctonion/KashaevAsymptotic.lean
  -- Ref: [leitner2026] QOU/Transcendental/BraidKnotOctonion/KashaevArgmax.lean
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-! ## The horn unit and the polar form of `(ζ;ζ)_n` -/

/-- `w = e^{iπ/(2N)}`, a primitive `4N`-th root of unity; `ζ = w⁴`. -/
noncomputable def hornUnit (N : ℕ) : ℂ := Complex.exp (((π / (2 * N) : ℝ) : ℂ) * Complex.I)

noncomputable def zetaN (N : ℕ) : ℂ := Complex.exp (2 * π * Complex.I / N)

noncomputable def qPochZ (N n : ℕ) : ℂ := ∏ j ∈ Finset.Icc 1 n, (1 - zetaN N ^ j)

noncomputable def sinProd (N n : ℕ) : ℝ :=
  ∏ j ∈ Finset.Icc 1 n, 2 * Real.sin ((j : ℝ) * π / N)

noncomputable def hornPhase (N n : ℕ) : ℂ := (-Complex.I) ^ n * hornUnit N ^ (n * (n + 1))

theorem hornUnit_pow (N m : ℕ) :
    hornUnit N ^ m = Complex.exp ((((m : ℝ) * π / (2 * N) : ℝ) : ℂ) * Complex.I) := by
  rw [hornUnit, ← Complex.exp_nat_mul]; congr 1; push_cast; ring

theorem hornUnit_ne_zero (N : ℕ) : hornUnit N ≠ 0 := Complex.exp_ne_zero _

theorem norm_hornUnit (N : ℕ) : ‖hornUnit N‖ = 1 := Complex.norm_exp_ofReal_mul_I _

theorem zetaN_eq (N : ℕ) : zetaN N = hornUnit N ^ 4 := by
  rw [hornUnit_pow, zetaN]; congr 1; push_cast; ring

theorem one_sub_exp_two_mul_I (φ : ℝ) :
    1 - Complex.exp (((2 * φ : ℝ) : ℂ) * Complex.I)
      = -Complex.I * ((2 * Real.sin φ : ℝ) : ℂ) * Complex.exp ((φ : ℂ) * Complex.I) := by
  set E := Complex.exp ((φ : ℂ) * Complex.I) with hE
  set a := Complex.exp (-(φ : ℂ) * Complex.I) with ha
  have e1 : Complex.exp (((2 * φ : ℝ) : ℂ) * Complex.I) = E ^ 2 := by
    rw [hE, ← Complex.exp_nat_mul]; push_cast; ring_nf
  have e2 : a * E = 1 := by
    rw [ha, hE, ← Complex.exp_add]; ring_nf; exact Complex.exp_zero
  have hs : ((2 * Real.sin φ : ℝ) : ℂ) = 2 * ((a - E) * Complex.I / 2) := by
    push_cast; rw [Complex.sin]
  rw [e1, hs]
  linear_combination (-1 : ℂ) * e2 + (a * E - E ^ 2) * Complex.I_sq

theorem qPochZ_polar (N n : ℕ) : qPochZ N n = hornPhase N n * (sinProd N n : ℂ) := by
  induction n with
  | zero => simp [qPochZ, hornPhase, sinProd]
  | succ n ih =>
    have hq : qPochZ N (n + 1) = qPochZ N n * (1 - zetaN N ^ (n + 1)) := by
      unfold qPochZ; rw [Finset.prod_Icc_succ_top (by omega)]
    have hs : sinProd N (n + 1)
        = sinProd N n * (2 * Real.sin (((n + 1 : ℕ) : ℝ) * π / N)) := by
      unfold sinProd; rw [Finset.prod_Icc_succ_top (by omega)]
    have hz : zetaN N ^ (n + 1)
        = Complex.exp (((2 * (((n + 1 : ℕ) : ℝ) * π / N) : ℝ) : ℂ) * Complex.I) := by
      rw [zetaN, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
    have hw : hornUnit N ^ (2 * (n + 1))
        = Complex.exp (((((n + 1 : ℕ) : ℝ) * π / N : ℝ) : ℂ) * Complex.I) := by
      rw [hornUnit_pow]; congr 1; push_cast; ring
    have hp : hornPhase N (n + 1)
        = hornPhase N n * (-Complex.I * hornUnit N ^ (2 * (n + 1))) := by
      unfold hornPhase
      rw [show (n + 1) * (n + 1 + 1) = n * (n + 1) + 2 * (n + 1) by ring, pow_add, pow_succ]
      ring
    rw [hq, ih, hz, one_sub_exp_two_mul_I, hs, hp, hw]; push_cast; ring

theorem norm_hornPhase (N n : ℕ) : ‖hornPhase N n‖ = 1 := by
  simp [hornPhase, norm_hornUnit]

theorem sinProd_pos {N n : ℕ} (hn : n < N) : 0 < sinProd N n := by
  unfold sinProd
  refine Finset.prod_pos (fun j hj => ?_)
  obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hj1' : (1 : ℝ) ≤ j := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
  have hpi := Real.pi_pos
  have h1 : 0 < (j : ℝ) * π / N := by positivity
  have h2 : (j : ℝ) * π / N < π := by
    rw [div_lt_iff₀ hN]; nlinarith
  have := Real.sin_pos_of_pos_of_lt_pi h1 h2
  linarith

theorem norm_qPochZ {N n : ℕ} (hn : n < N) : ‖qPochZ N n‖ = sinProd N n := by
  rw [qPochZ_polar, norm_mul, norm_hornPhase, one_mul, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos (sinProd_pos hn)]


noncomputable def ohtsukiTerm (N i j : ℕ) : ℂ :=
  (N : ℂ) ^ 2 * zetaN N * (zetaN N)⁻¹ ^ (i * j) / (qPochZ N i * qPochZ N j ^ 2)

def ohtsukiExponent (i j : ℕ) : ℤ :=
  4 - 4 * (i : ℤ) * j - (i : ℤ) * (i + 1) - 2 * (j : ℤ) * (j + 1)

noncomputable def ohtsukiPhase (N i j : ℕ) : ℂ :=
  Complex.I ^ (i + 2 * j) * hornUnit N ^ ohtsukiExponent i j

noncomputable def ohtsukiAmp (N i j : ℕ) : ℝ :=
  (N : ℝ) ^ 2 / (sinProd N i * sinProd N j ^ 2)

theorem norm_ohtsukiPhase (N i j : ℕ) : ‖ohtsukiPhase N i j‖ = 1 := by
  simp [ohtsukiPhase, norm_zpow, norm_hornUnit]

theorem ohtsukiTerm_eq {N i j : ℕ} (hi : i < N) (hj : j < N) :
    ohtsukiTerm N i j = ohtsukiPhase N i j * (ohtsukiAmp N i j : ℂ) := by
  have hSi : (sinProd N i : ℂ) ≠ 0 := by exact_mod_cast (sinProd_pos hi).ne'
  have hSj : (sinProd N j : ℂ) ≠ 0 := by exact_mod_cast (sinProd_pos hj).ne'
  set w := hornUnit N with hwdef
  have hw : w ≠ 0 := hornUnit_ne_zero N
  have key : w ^ ohtsukiExponent i j * w ^ (i * (i + 1)) * (w ^ (j * (j + 1))) ^ 2
      = w ^ 4 * (w ^ 4)⁻¹ ^ (i * j) := by
    simp only [← zpow_natCast, ← zpow_mul, inv_zpow', ← zpow_add₀ hw]
    congr 1; unfold ohtsukiExponent; push_cast; ring
  have hI : Complex.I ^ (i + 2 * j) * ((-Complex.I) ^ i * ((-Complex.I) ^ j) ^ 2) = 1 := by
    have h1 : -Complex.I * Complex.I = 1 := by rw [neg_mul, Complex.I_mul_I]; ring
    calc Complex.I ^ (i + 2 * j) * ((-Complex.I) ^ i * ((-Complex.I) ^ j) ^ 2)
        = (-Complex.I * Complex.I) ^ i * (-Complex.I * Complex.I) ^ (2 * j) := by
          rw [mul_pow, mul_pow, pow_add]; ring
      _ = 1 := by rw [h1]; simp
  unfold ohtsukiTerm ohtsukiPhase ohtsukiAmp
  rw [qPochZ_polar, qPochZ_polar, zetaN_eq, hornPhase, hornPhase, ← hwdef]
  push_cast
  field_simp
  rw [one_div]
  linear_combination (-(N : ℂ) ^ 2) * key
    + (-(N : ℂ) ^ 2 * (w ^ ohtsukiExponent i j * w ^ (i * (i + 1)) * (w ^ (j * (j + 1))) ^ 2)) * hI


/-- The Ohtsuki sum of the 5₂ knot at `ζ = e^{2πi/N}`. -/
noncomputable def ohtsukiSum (N : ℕ) : ℂ :=
  ∑ p ∈ (Finset.range N ×ˢ Finset.range N).filter (fun p => p.1 + p.2 < N),
    ohtsukiTerm N p.1 p.2

/-- **Only the phase is left.** `O_N` is a sum of explicit unit phases
`i^{i+2j}·w^{Φ(i,j)}` weighted by positive horn amplitudes `N²/(S_i S_j²)`. -/
theorem ohtsukiSum_eq (N : ℕ) :
    ohtsukiSum N
      = ∑ p ∈ (Finset.range N ×ˢ Finset.range N).filter (fun p => p.1 + p.2 < N),
          ohtsukiPhase N p.1 p.2 * (ohtsukiAmp N p.1 p.2 : ℂ) := by
  unfold ohtsukiSum
  refine Finset.sum_congr rfl (fun p hp => ?_)
  obtain ⟨hp1, -⟩ := Finset.mem_filter.mp hp
  obtain ⟨hi, hj⟩ := Finset.mem_product.mp hp1
  exact ohtsukiTerm_eq (Finset.mem_range.mp hi) (Finset.mem_range.mp hj)

/-! ## The horn product is the 4₁ Kashaev term; its minimum -/

theorem sinProd_sq (N n : ℕ) : sinProd N n ^ 2 = kashaevProd N n := by
  induction n with
  | zero => simp [sinProd]
  | succ n ih =>
    have hs : sinProd N (n + 1)
        = sinProd N n * (2 * Real.sin (((n + 1 : ℕ) : ℝ) * π / N)) := by
      unfold sinProd; rw [Finset.prod_Icc_succ_top (by omega)]
    rw [hs, kashaevProd_succ, ← ih]; push_cast; ring

/-- The 4₁ terms never dip below their value at `⌊N/6⌋` (the left minimum):
falling to `N/6`, rising to `5N/6`, then falling only to `kashaevProd N (N−1) = N²`. -/
theorem kashaevProd_ge_min {N k : ℕ} (hN : N ≠ 0) (hk : k < N) :
    kashaevProd N (N / 6) ≤ kashaevProd N k := by
  rcases le_or_gt k (N / 6) with h1 | h1
  · exact kashaevProd_le_of_falling_small hN h1 (fun j _ hj => by
      exact_mod_cast (by omega : 6 * j ≤ N))
  rcases le_or_gt (6 * k) (5 * N) with h2 | h2
  · exact kashaevProd_le_of_rising hN (le_of_lt h1) (fun j hj1 hj2 =>
      ⟨by exact_mod_cast (by omega : N ≤ 6 * j), by exact_mod_cast (by omega : 6 * j ≤ 5 * N)⟩)
  · have hlow : kashaevProd N (N / 6) ≤ 1 := by
      have := kashaevProd_le_of_falling_small hN (Nat.zero_le (N / 6)) (fun j _ hj => by
        exact_mod_cast (by omega : 6 * j ≤ N))
      simpa using this
    have hfall : kashaevProd N (N - 1) ≤ kashaevProd N k :=
      kashaevProd_le_of_falling hN (by omega) (by omega) (fun j hj _ => by
        exact_mod_cast (by omega : 5 * N ≤ 6 * j))
    rw [kashaevProd_endpoint hN] at hfall
    have hN1 : (1 : ℝ) ≤ (N : ℝ) ^ 2 := by
      have : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hN
      nlinarith
    linarith

theorem sinProd_ge_min {N k : ℕ} (hN : N ≠ 0) (hk : k < N) :
    sinProd N (N / 6) ≤ sinProd N k := by
  have h0 : 0 < sinProd N (N / 6) := sinProd_pos (by omega)
  have hk0 : 0 < sinProd N k := sinProd_pos hk
  have hsq := kashaevProd_ge_min hN hk
  rw [← sinProd_sq, ← sinProd_sq] at hsq
  nlinarith

/-! ## The unconditional per-level bound -/

theorem norm_ohtsukiTerm_le {N i j : ℕ} (hi : i < N) (hj : j < N) :
    ‖ohtsukiTerm N i j‖ ≤ (N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3 := by
  have hN : N ≠ 0 := by omega
  have hs : 0 < sinProd N (N / 6) := sinProd_pos (by omega)
  have hsi := sinProd_ge_min hN hi
  have hsj := sinProd_ge_min hN hj
  have hamp : 0 < ohtsukiAmp N i j := by
    unfold ohtsukiAmp
    have := sinProd_pos hi
    have := sinProd_pos hj
    have : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    positivity
  rw [ohtsukiTerm_eq hi hj, norm_mul, norm_ohtsukiPhase, one_mul, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos hamp]
  unfold ohtsukiAmp
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  calc sinProd N (N / 6) ^ 3 = sinProd N (N / 6) * sinProd N (N / 6) ^ 2 := by ring
    _ ≤ sinProd N i * sinProd N j ^ 2 := by
        apply mul_le_mul hsi (pow_le_pow_left₀ hs.le hsj 2) (by positivity) (by linarith)

/-- **`|⟨5₂⟩_N| ≤ N⁴ / s_N³` at every level**, `s_N = ∏_{j ≤ N/6} 2 sin(jπ/N)`. -/
theorem norm_ohtsukiSum_le (N : ℕ) :
    ‖ohtsukiSum N‖ ≤ (N : ℝ) ^ 4 / sinProd N (N / 6) ^ 3 := by
  unfold ohtsukiSum
  set F := (Finset.range N ×ˢ Finset.range N).filter (fun p => p.1 + p.2 < N)
  have hcard : (F.card : ℝ) ≤ (N : ℝ) ^ 2 := by
    have : F.card ≤ N * N := by
      calc F.card ≤ (Finset.range N ×ˢ Finset.range N).card := Finset.card_filter_le _ _
        _ = N * N := by rw [Finset.card_product, Finset.card_range]
    calc (F.card : ℝ) ≤ ((N * N : ℕ) : ℝ) := by exact_mod_cast this
      _ = (N : ℝ) ^ 2 := by push_cast; ring
  calc ‖∑ p ∈ F, ohtsukiTerm N p.1 p.2‖
      ≤ ∑ p ∈ F, ‖ohtsukiTerm N p.1 p.2‖ := norm_sum_le _ _
    _ ≤ ∑ _p ∈ F, (N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3 := by
        refine Finset.sum_le_sum (fun p hp => ?_)
        obtain ⟨hp1, -⟩ := Finset.mem_filter.mp hp
        obtain ⟨hi, hj⟩ := Finset.mem_product.mp hp1
        exact norm_ohtsukiTerm_le (Finset.mem_range.mp hi) (Finset.mem_range.mp hj)
    _ = (F.card : ℝ) * ((N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3) := by
        rw [Finset.sum_const, nsmul_eq_mul]
    _ ≤ (N : ℝ) ^ 2 * ((N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3) := by
        apply mul_le_mul_of_nonneg_right hcard
        rcases Nat.eq_zero_or_pos N with h | h
        · subst h; simp
        · have := sinProd_pos (show N / 6 < N by omega); positivity
    _ = (N : ℝ) ^ 4 / sinProd N (N / 6) ^ 3 := by ring

/-- The same bound in exponential form through the explicit `O(1/N²)` horn
asymptotic of the minimum (`log_kashaevProd_asymptotic`). -/
theorem norm_ohtsukiSum_le_exp {N : ℕ} (hN : 6 ≤ N) :
    ‖ohtsukiSum N‖
      ≤ (N : ℝ) ^ 4 * Real.exp (-(3 / 2) * (logKashaevMain N (N / 6) - logKashaevErr N (N / 6))) := by
  have hk1 : 1 ≤ N / 6 := by omega
  have hkN : N / 6 < N := by omega
  have hs := sinProd_pos hkN
  have hlog := abs_log_kashaevProd_sub_main_le hk1 hkN (by omega)
  rw [← sinProd_sq, Real.log_pow] at hlog
  have hlo : logKashaevMain N (N / 6) - logKashaevErr N (N / 6)
      ≤ 2 * Real.log (sinProd N (N / 6)) := by
    have := (abs_le.mp hlog).1; push_cast at this; linarith
  have hcube : sinProd N (N / 6) ^ 3 = Real.exp (3 * Real.log (sinProd N (N / 6))) := by
    rw [show 3 * Real.log (sinProd N (N / 6)) = ((3 : ℕ) : ℝ) * Real.log (sinProd N (N / 6))
      by norm_num, Real.exp_nat_mul, Real.exp_log hs]
  refine le_trans (norm_ohtsukiSum_le N) ?_
  rw [hcube, div_eq_mul_inv, ← Real.exp_neg]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  linarith

/-! ## The rate: `Λ` is increasing on `(0, π/6]` -/

theorem Lob_le_Lob_pi_div_six {θ : ℝ} (h0 : 0 < θ) (h1 : θ ≤ π / 6) :
    Lob θ ≤ Lob (π / 6) := by
  have hpi := Real.pi_pos
  have hmono : MonotoneOn Lob (Set.Icc θ (π / 6)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc θ (π / 6))
      continuous_Lob.continuousOn
    · intro t ht
      rw [interior_Icc] at ht
      exact (differentiableAt_Lob (by linarith [ht.1]) (by linarith [ht.2])).differentiableWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have ht0 : 0 < t := by linarith [ht.1]
      have htpi : t < π := by linarith [ht.2]
      rw [deriv_Lob ht0 htpi]
      have hsin0 : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi ht0 htpi
      have hsin : Real.sin t ≤ 1 / 2 := by
        rw [← Real.sin_pi_div_six]
        exact Real.sin_le_sin_of_le_of_le_pi_div_two (by linarith) (by linarith) ht.2.le
      have : Real.log (2 * Real.sin t) ≤ 0 := Real.log_nonpos (by positivity) (by linarith)
      linarith
  exact hmono (Set.left_mem_Icc.mpr h1) (Set.right_mem_Icc.mpr h1) h1

/-- **Rate form.** `|⟨5₂⟩_N|` grows at most like `exp((3N/π)·Λ(π/6))`, times
`N⁴`, an explicit `θ_N` factor, and `exp((3/2)·err_N)` with `err_N = O(1/N²)`. -/
theorem norm_ohtsukiSum_le_rate {N : ℕ} (hN : 6 ≤ N) :
    ‖ohtsukiSum N‖
      ≤ (N : ℝ) ^ 4 * Real.exp (3 * (N : ℝ) / π * Lob (π / 6)
          - 3 / 2 * (Real.log (2 * (N : ℝ) * Real.sin (((N / 6 : ℕ) : ℝ) * π / N))
              + (π / (6 * (N : ℝ))) * (Real.cos (((N / 6 : ℕ) : ℝ) * π / N)
                  / Real.sin (((N / 6 : ℕ) : ℝ) * π / N)))
          + 3 / 2 * logKashaevErr N (N / 6)) := by
  refine le_trans (norm_ohtsukiSum_le_exp hN) ?_
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.exp_le_exp.mpr
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hθ0 : 0 < ((N / 6 : ℕ) : ℝ) * π / N := by
    have : (1 : ℝ) ≤ ((N / 6 : ℕ) : ℝ) := by exact_mod_cast (by omega : 1 ≤ N / 6)
    positivity
  have hθ1 : ((N / 6 : ℕ) : ℝ) * π / N ≤ π / 6 := by
    have : 6 * ((N / 6 : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : 6 * (N / 6) ≤ N)
    rw [div_le_div_iff₀ hNR (by norm_num)]; nlinarith
  have hL := Lob_le_Lob_pi_div_six hθ0 hθ1
  have hc : 0 ≤ 3 * (N : ℝ) / π := by positivity
  have e : -(3 / 2) * (logKashaevMain N (N / 6) - logKashaevErr N (N / 6))
      = 3 * (N : ℝ) / π * Lob (((N / 6 : ℕ) : ℝ) * π / N)
        - 3 / 2 * (Real.log (2 * (N : ℝ) * Real.sin (((N / 6 : ℕ) : ℝ) * π / N))
            + (π / (6 * (N : ℝ))) * (Real.cos (((N / 6 : ℕ) : ℝ) * π / N)
                / Real.sin (((N / 6 : ℕ) : ℝ) * π / N)))
        + 3 / 2 * logKashaevErr N (N / 6) := by
    unfold logKashaevMain; ring
  rw [e]
  linarith [mul_le_mul_of_nonneg_left hL hc]

/-! ## Reflection: `S_i · S_{N−1−i} = N`, so the amplitudes are 4₁ terms read backwards -/

theorem sinProd_endpoint {N : ℕ} (hN : N ≠ 0) : sinProd N (N - 1) = N := by
  have h := kashaevProd_endpoint hN
  rw [← sinProd_sq] at h
  have hpos := sinProd_pos (show N - 1 < N by omega)
  have hN0 : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  nlinarith [sq_nonneg (sinProd N (N - 1) - N), sq_nonneg (sinProd N (N - 1) + N)]

/-- **Horn reflection.** `S_i · S_{N−1−i} = N` for `i < N`: the factor
`2 sin((N−j)π/N) = 2 sin(jπ/N)` moves from one product to the other, and the
endpoint is `∏_{j<N} 2 sin(jπ/N) = N`. -/
theorem sinProd_reflect {N i : ℕ} (hi : i < N) :
    sinProd N i * sinProd N (N - 1 - i) = N := by
  have hN : N ≠ 0 := by omega
  induction i with
  | zero =>
    have h0 : sinProd N 0 = 1 := by simp [sinProd]
    simp only [Nat.sub_zero, h0, one_mul, sinProd_endpoint hN]
  | succ i ih =>
    have ih := ih (by omega)
    have h1 : sinProd N (i + 1)
        = sinProd N i * (2 * Real.sin (((i + 1 : ℕ) : ℝ) * π / N)) := by
      unfold sinProd; rw [Finset.prod_Icc_succ_top (by omega)]
    have h2 : sinProd N (N - 1 - i)
        = sinProd N (N - 1 - (i + 1)) * (2 * Real.sin (((N - 1 - i : ℕ) : ℝ) * π / N)) := by
      rw [show N - 1 - i = (N - 1 - (i + 1)) + 1 by omega]
      unfold sinProd; rw [Finset.prod_Icc_succ_top (by omega)]
    have hsin : Real.sin (((N - 1 - i : ℕ) : ℝ) * π / N)
        = Real.sin (((i + 1 : ℕ) : ℝ) * π / N) := by
      have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN
      rw [show ((N - 1 - i : ℕ) : ℝ) * π / N = π - ((i + 1 : ℕ) : ℝ) * π / N by
        rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega)]; field_simp; push_cast; ring,
        Real.sin_pi_sub]
    rw [h2, hsin] at ih
    rw [h1]; linarith

/-- The Ohtsuki amplitude in reflected form: `N²/(S_i S_j²) = S_{N−1−i} S_{N−1−j}² / N`. -/
theorem ohtsukiAmp_reflect {N i j : ℕ} (hi : i < N) (hj : j < N) :
    ohtsukiAmp N i j = sinProd N (N - 1 - i) * sinProd N (N - 1 - j) ^ 2 / N := by
  have hri := sinProd_reflect hi
  have hrj := sinProd_reflect hj
  have hSi := (sinProd_pos hi).ne'
  have hSj := (sinProd_pos hj).ne'
  have hN : (N : ℝ) ≠ 0 := by exact_mod_cast (show N ≠ 0 by omega)
  have ei : sinProd N (N - 1 - i) = N / sinProd N i := by
    rw [eq_div_iff hSi, ← hri]; ring
  have ej : sinProd N (N - 1 - j) = N / sinProd N j := by
    rw [eq_div_iff hSj, ← hrj]; ring
  unfold ohtsukiAmp
  rw [ei, ej]
  field_simp

end QOU.Knot.FiveTwoHorn
