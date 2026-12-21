import QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid.IntegralLogTwoSin
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint.SumLogTwoSinReflect
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative

/-!
# `KashaevReflectionTrapezoid`, step 3 of 3: `kashaevErr_add_reflect`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevReflectionTrapezoid` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevErr_add_reflect
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller


/-- **`ε_k + ε_{N−1−k}` is exactly the trapezoid remainder on `[θ, θ+h]`.**

    ε_k + ε_{N−1−k} = ½[f(θ) + f(θ+h)] − (1/h)·∫_θ^{θ+h} f,   f = log(2 sin)

with `θ = kπ/N`, `h = π/N`, so `θ+h = (k+1)π/N` and `1/h = N/π`.  An identity,
for every `N` and every `0 < k` with `k+1 < N` — no asymptotics anywhere.

Hence the symmetric half of `qou-mlgp` (A)'s error is a trapezoid remainder,
`O(h²csc²θ)` in the interior, and all of (A)'s remaining difficulty is
antisymmetric. -/
theorem kashaevErr_add_reflect {N k : ℕ} (hk0 : 0 < k) (hkN : k + 1 < N) :
    kashaevErr N k + kashaevErr N (N - 1 - k)
      = (Real.log (2 * Real.sin ((k : ℝ) * π / N))
          + Real.log (2 * Real.sin (((k : ℝ) + 1) * π / N))) / 2
        - ((N : ℝ) / π) * ∫ t in ((k : ℝ) * π / N)..(((k : ℝ) + 1) * π / N),
            Real.log (2 * Real.sin t) := by
  have hN : N ≠ 0 := by omega
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hpi : (0 : ℝ) < π := Real.pi_pos
  have hkR : (0 : ℝ) < (k : ℝ) := by exact_mod_cast hk0
  have hk1R : (k : ℝ) + 1 < (N : ℝ) := by exact_mod_cast hkN
  -- the two angles and their basic position
  have hθ0 : 0 < (k : ℝ) * π / N := by positivity
  have hθ'0 : 0 < ((k : ℝ) + 1) * π / N := by positivity
  have hθ'lt : ((k : ℝ) + 1) * π / N < π := by
    rw [div_lt_iff₀ hNR]
    nlinarith
  have hθlt : (k : ℝ) * π / N < π := by
    rw [div_lt_iff₀ hNR]
    nlinarith
  have hθle : (k : ℝ) * π / N ≤ ((k : ℝ) + 1) * π / N := by
    have hd : (0 : ℝ) < π / N := div_pos hpi hNR
    have hgap : ((k : ℝ) + 1) * π / N - (k : ℝ) * π / N = π / N := by
      field_simp
      ring
    linarith
  have hsin : 0 < Real.sin ((k : ℝ) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi hθ0 hθlt
  have hsin' : 0 < Real.sin (((k : ℝ) + 1) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi hθ'0 hθ'lt
  -- (i) the reflection, on the log-sums
  have hidx : (N - 1 - k) + 1 = N - k := by omega
  have hLogSum : kashaevLogSum N k + kashaevLogSum N (N - 1 - k)
      = -Real.log N := by
    unfold kashaevLogSum
    rw [hidx]
    have := sum_log_two_sin_reflect hN (by omega : k < N)
    linarith
  -- (ii) the reflected angle
  have hcast : ((N - 1 - k : ℕ) : ℝ) = (N : ℝ) - 1 - (k : ℝ) := by
    have h1 : k ≤ N - 1 := by omega
    have h2 : 1 ≤ N := by omega
    rw [Nat.cast_sub h1, Nat.cast_sub h2, Nat.cast_one]
  have hangle : ((N - 1 - k : ℕ) : ℝ) * π / N = π - ((k : ℝ) + 1) * π / N := by
    rw [hcast]
    field_simp
    ring
  have hsinref : Real.sin (((N - 1 - k : ℕ) : ℝ) * π / N)
      = Real.sin (((k : ℝ) + 1) * π / N) := by
    rw [hangle, Real.sin_pi_sub]
  have hlobref : Lob (((N - 1 - k : ℕ) : ℝ) * π / N)
      = -Lob (((k : ℝ) + 1) * π / N) := by
    rw [hangle, Lob_pi_sub]
  -- (iii) the main terms
  have hMain : kashaevMainTerm N k + kashaevMainTerm N (N - 1 - k)
      = ((N : ℝ) / π) * (Lob ((k : ℝ) * π / N) - Lob (((k : ℝ) + 1) * π / N))
        - Real.log (2 * N * Real.sin ((k : ℝ) * π / N)) / 2
        - Real.log (2 * N * Real.sin (((k : ℝ) + 1) * π / N)) / 2 := by
    unfold kashaevMainTerm
    rw [hsinref, hlobref]
    ring
  -- (iv) peel the `log N` out of each `log(2N sin)`
  have hsplit : ∀ s : ℝ, 0 < s →
      Real.log (2 * N * s) = Real.log N + Real.log (2 * s) := by
    intro s hs
    rw [show (2 : ℝ) * N * s = (N : ℝ) * (2 * s) by ring]
    exact Real.log_mul (ne_of_gt hNR) (by positivity)
  rw [hsplit _ hsin, hsplit _ hsin'] at hMain
  -- (v) the fundamental theorem of calculus
  rw [integral_log_two_sin hθ0 hθ'lt hθle]
  -- (vi) assemble
  unfold kashaevErr
  rw [show kashaevLogSum N k - kashaevMainTerm N k
        + (kashaevLogSum N (N - 1 - k) - kashaevMainTerm N (N - 1 - k))
      = (kashaevLogSum N k + kashaevLogSum N (N - 1 - k))
        - (kashaevMainTerm N k + kashaevMainTerm N (N - 1 - k)) by ring]
  rw [hLogSum, hMain]
  ring


end QOU.Knot.FigureEightVolume
