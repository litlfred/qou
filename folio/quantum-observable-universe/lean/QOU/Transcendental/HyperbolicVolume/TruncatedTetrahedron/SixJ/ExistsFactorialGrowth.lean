import QOU.Transcendental.BraidKnotOctonion.Clausen.AbsDeviationLe
import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenEqOnCl2
import QOU.Transcendental.BraidKnotOctonion.Clausen.TendstoMasterError
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinEndpoint
import QOU.Transcendental.BraidKnotOctonion.LobachevskyMaximum.LobAddPi
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.LogRegFact
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactAdd
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.RegFactPos

/-!
# The growth of quantum factorials at a root of unity

Archimedean step: T3 exists_factorial_growth

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Lemma 3.7 (after Garoufalidis and Le).
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky ClausenFunctionMathlibFiller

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
