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
import QOU.Core.FiveTwoHornAlgebra
import QOU.Core.FiveTwoHornGeneric
import QOU.Transcendental.BraidKnotOctonion.KashaevFactorSigns

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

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

/-- The per-factor identity of `Core/FiveTwoHornGeneric` for `w = e^{iπ/(2N)}` and
`s j = 2 sin(jπ/N)`: `1 − (w⁴)^j = −i · 2 sin(jπ/N) · w^{2j}`. This is the module's one
analytic input to the Ohtsuki phase algebra. -/
theorem hornFactor (N j : ℕ) :
    1 - (hornUnit N ^ 4) ^ j
      = -Complex.I * ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ) * hornUnit N ^ (2 * j) := by
  have one_sub_exp_two_mul_I : ∀ φ : ℝ, 1 - Complex.exp (((2 * φ : ℝ) : ℂ) * Complex.I)
      = -Complex.I * ((2 * Real.sin φ : ℝ) : ℂ) * Complex.exp ((φ : ℂ) * Complex.I) := by
    intro φ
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
  have hz : (hornUnit N ^ 4) ^ j
      = Complex.exp (((2 * ((j : ℝ) * π / N) : ℝ) : ℂ) * Complex.I) := by
    rw [← pow_mul, hornUnit_pow]; congr 1; push_cast; ring
  have hw : hornUnit N ^ (2 * j) = Complex.exp ((((j : ℝ) * π / N : ℝ) : ℂ) * Complex.I) := by
    rw [hornUnit_pow]; congr 1; push_cast; ring
  rw [hz, hw, one_sub_exp_two_mul_I]

theorem qPochZ_polar (N n : ℕ) : qPochZ N n = hornPhase N n * (sinProd N n : ℂ) := by
  have h := QOU.Core.FiveTwoHornGeneric.qPochG_polar Complex.I (hornUnit N)
    (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) (hornFactor N) n
  have e1 : qPochZ N n = QOU.Core.FiveTwoHornGeneric.qPochG (hornUnit N) n := by
    unfold qPochZ QOU.Core.FiveTwoHornGeneric.qPochG; rw [zetaN_eq]
  have e2 : (sinProd N n : ℂ)
      = QOU.Core.FiveTwoHornGeneric.sp (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) n := by
    unfold sinProd QOU.Core.FiveTwoHornGeneric.sp; push_cast; rfl
  rw [e1, e2, h]; rfl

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
  have hS : (sinProd N i : ℂ) * (sinProd N j : ℂ) ^ 2 ≠ 0 := mul_ne_zero hSi (pow_ne_zero 2 hSj)
  have sp_eq : ∀ n, (sinProd N n : ℂ) = QOU.Core.FiveTwoHornGeneric.sp
      (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) n := fun n => by
    unfold sinProd QOU.Core.FiveTwoHornGeneric.sp; push_cast; rfl
  have hq : ∀ n, qPochZ N n = QOU.Core.FiveTwoHornGeneric.qPochG (hornUnit N) n := fun n => by
    unfold qPochZ QOU.Core.FiveTwoHornGeneric.qPochG; rw [zetaN_eq]
  let w : ℂˣ := Units.mk0 (hornUnit N) (hornUnit_ne_zero N)
  have hw : (w : ℂ) = hornUnit N := rfl
  have h := QOU.Core.FiveTwoHornGeneric.ohtsukiTermG_eq (N : ℂ) Complex.I w
    (fun j => ((2 * Real.sin ((j : ℝ) * π / N) : ℝ) : ℂ)) Complex.I_mul_I
    (by rw [hw]; exact hornFactor N) i j
  have hQ : ∀ {n}, n < N → qPochZ N n ≠ 0 := fun {n} hn h0 => by
    have := norm_qPochZ hn
    rw [h0, norm_zero] at this
    exact (sinProd_pos hn).ne' this.symm
  have hq2 : qPochZ N i * qPochZ N j ^ 2 ≠ 0 := mul_ne_zero (hQ hi) (pow_ne_zero 2 (hQ hj))
  rw [← sp_eq, ← sp_eq, hw, ← hq, ← hq] at h
  have hnum : QOU.Core.FiveTwoHornGeneric.ohtsukiNumG (N : ℂ) w i j
      = (N : ℂ) ^ 2 * zetaN N * (zetaN N)⁻¹ ^ (i * j) := by
    unfold QOU.Core.FiveTwoHornGeneric.ohtsukiNumG
    rw [zetaN_eq, hw, Units.val_inv_eq_inv_val, Units.val_pow_eq_pow_val, hw]
  have hph : QOU.Core.FiveTwoHornGeneric.ohtsukiPhaseG Complex.I w i j = ohtsukiPhase N i j := by
    unfold QOU.Core.FiveTwoHornGeneric.ohtsukiPhaseG ohtsukiPhase ohtsukiExponent
      QOU.Core.FiveTwoHornGeneric.ohtsukiExponentG
    rw [Units.val_zpow_eq_zpow_val, hw]
  rw [hnum, hph] at h
  unfold ohtsukiTerm ohtsukiAmp
  push_cast
  rw [← mul_div_assoc, div_eq_div_iff hq2 hS]
  linear_combination h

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
  have hdiv1 := Nat.div_add_mod N 6
  have hmod1 : N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  have hend : 1 ≤ kashaevProd N (N - 1) := by
    rw [kashaevProd_endpoint hN]
    have : (1 : ℝ) ≤ N := by exact_mod_cast Nat.one_le_iff_ne_zero.mpr hN
    nlinarith
  -- down–up–down argmin of the Kashaev factors (algebra: `Core/FiveTwoHornAlgebra`)
  have hn6 : 5 * N / 6 < N := by omega
  exact QOU.Core.FiveTwoHornAlgebra.levelProd_argmin_le (fun j => (kashaevFactor_signs hN j).1)
    (kstar := 5 * N / 6)
    (fun j _ hj => ((kashaevFactor_signs hN j).2 (by omega)).1 (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN j).2 (by omega)).2.1 (by omega) (by omega))
    (fun j hj1 hj2 => ((kashaevFactor_signs hN j).2 (by omega)).2.2 (by omega))
    hend hn6 hk

/-! ## The unconditional per-level bound -/

theorem norm_ohtsukiTerm_le {N i j : ℕ} (hi : i < N) (hj : j < N) :
    ‖ohtsukiTerm N i j‖ ≤ (N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3 := by
  have hN : N ≠ 0 := by omega
  have hs : 0 < sinProd N (N / 6) := sinProd_pos (by omega)
  -- `S_k ≥ s_N` from `S_k² = kashaevProd N k ≥ kashaevProd N (N/6) = s_N²` (algebra in Core)
  have hge : ∀ {k : ℕ}, k < N → sinProd N (N / 6) ≤ sinProd N k := fun {k} hk =>
    QOU.Core.FiveTwoHornAlgebra.le_of_sq_le hs (sinProd_pos hk) (by
      rw [sinProd_sq, sinProd_sq]; exact kashaevProd_ge_min hN hk)
  have hsi := hge hi
  have hsj := hge hj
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

/-- **Horn reflection.** `S_i · S_{N−1−i} = N` for `i < N`: the factor
`2 sin((N−j)π/N) = 2 sin(jπ/N)` moves from one product to the other, and the
endpoint is `∏_{j<N} 2 sin(jπ/N) = N`. The partial-product law and the endpoint root are
algebra of an abstract factor sequence (`Core/FiveTwoHornAlgebra`); this is its one
application to `2 sin(jπ/N)`. -/
theorem sinProd_reflect {N i : ℕ} (hi : i < N) :
    sinProd N i * sinProd N (N - 1 - i) = N := by
  have hN : N ≠ 0 := by omega
  have hend : sinProd N (N - 1) = N := by
    have h := kashaevProd_endpoint hN
    rw [← sinProd_sq] at h
    exact QOU.Core.FiveTwoHornAlgebra.eq_of_sq_eq (sinProd_pos (show N - 1 < N by omega))
      (Nat.cast_nonneg N) (by rw [h])
  have hNR : (N : ℝ) ≠ 0 := by exact_mod_cast hN
  exact QOU.Core.FiveTwoHornAlgebra.prod_reflect (fun j => 2 * Real.sin ((j : ℝ) * π / N)) hN
    (fun j hj1 hjN => by
      show 2 * Real.sin (((N - j : ℕ) : ℝ) * π / N) = 2 * Real.sin ((j : ℝ) * π / N)
      rw [show ((N - j : ℕ) : ℝ) * π / N = π - (j : ℝ) * π / N by
        rw [Nat.cast_sub hjN.le]; field_simp, Real.sin_pi_sub])
    hend hi

/-! The reflected amplitude `N²/(S_i S_j²) = S_{N−1−i} S_{N−1−j}² / N` is
`QOU.Core.FiveTwoHornAlgebra.amp_reflect` applied to `sinProd_reflect`. -/

end QOU.Knot.FiveTwoHorn
