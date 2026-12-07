import QOU.Transcendental.MassTheory.FiveTwoHornSplit.NormOhtsukiSumLeRate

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

The earlier steps of this file are a chain of modules under `FiveTwoHornSplit/`, one
archimedean step each (issue #12834).

Archimedean step: T3 sinProd_reflect
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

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
