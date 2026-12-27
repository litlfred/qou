/-
  Whitehead link — Volume Conjecture, van der Veen positive-sum route (start of
  the Lean squeeze proof, bean qou-t2sc).

  The Whitehead link is W_{0,1,1,0} in van der Veen's Whitehead-chain notation.
  Its N-colored Jones at the Kashaev point has the POSITIVE-sum form
  (arXiv:math/0611181, Lemma 1):

      J_N(W) = φ_N · Σ_{n=0}^{N-1} (2n+1) · χ_{N,n}^{-1} · ( Σ_{k=0}^{N-1-n} S_{n,k} ),
      S_{n,k} = ∏_{j=1}^{n} 2 sin²((k+j)π/N) / sin(jπ/N)  >  0.

  The volume-conjecture limit  (2π/N)·log|J_N| → Vol(W) = 4G  is PROVED in van
  der Veen's paper; formalizing it here mirrors the landed 4₁
  (`FigureEightVolumeSqueeze`, E1-E5d) and Borromean (B1-B5) squeeze proofs,
  which use the SAME `log(2 sin)` Riemann-sum-vs-Clausen machinery:
      log S_{n,k} = Σ_{j=1}^n [ log 2 + 2 log sin((k+j)π/N) − log sin(jπ/N) ].

  This file establishes the foundational sorry-free brick — the positivity of
  the van der Veen kernel `whiteheadS` (the analogue of `kashaevProd_pos`) — on
  the summation range `k + n ≤ N − 1` where every `(k+j)π/N ∈ (0, π)`.  The
  reusable Clausen bricks + a `whiteheadS` max-term saddle-location lemma are
  the remaining work.

  ⚠ **Stale-claim correction (2026-08-31).**  This paragraph used to say the
  full limit theorem is "state-and-queued (`sorry` + Ref)".  There is **no
  `sorry` token anywhere in this file** — `whitehead_volume_conjecture` is
  proved by `exact hi.limit` from the §3b conjecture carrier
  `WhiteheadVolumeConjectureLimit`.  That is the class-carrier pattern, not a
  `sorry`, and the difference is not cosmetic: a corpus `sorry`-audit reads the
  old wording as a hit, and a reader hunting the gap looks in the wrong place.
  The gap is the *class*, and it sits in the theorem's type where §3b wants it.

  Archimedean (ℝ).  Mathlib-only imports (verifiable standalone).

  -- Ref: [vanderveen2008] arXiv:math/0611181 (Alg. Geom. Topol.)
-/

/-
**CROSS-REFERENCE (2026-08-19) — a second Whitehead-link VC program exists.**

`QOU/Knot/WhiteheadLinkScaffold.lean` + `QOU/Knot/WhiteheadMajorantRate.lean`
(epic `qou-u1b5`) attack the same theorem from the OPPOSITE end, via the
phase/majorant route:

* this program has the MAGNITUDE — `whitehead_vc_innerSum_half`, sorry-free;
* that one has the PHASES — `‖J_N(W)‖ ≤ majorant`,
  `tendsto_log_whiteheadLinkMajorant_vol` (`→ 4G`), and the residue isolated as
  the conditional class `VdVWhiteheadLemma4` (open: no instance in the corpus).

The gap between the two ends — non-cancellation of the phased outer sum
`Σ_n (2n+1)·χ_{N,n}^{-1}·(Σ_k S_{n,k})` — is exactly what `VdVWhiteheadLemma4`
states. Discharging it is what would join the two halves into the VC for
`J_N(W)` proper. COMPLEMENTARY, not redundant; coordinate before extending.
Audit: `docs/audits/2026-08-19-volume-conjecture-work-overlap-sweep.md`.
-/

import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.InfiniteSum.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.SummableInvSuccSq

namespace QOU.Knot.WhiteheadVC

/-! Archimedean step: T3 `whiteheadS_factor_pos`. The remaining 10 statement(s) of this file are one per module in the `WhiteheadVolumeConjecture/` chain; import `QOU.Transcendental.BraidKnotOctonion.WhiteheadVolumeConjecture.WhiteheadVolumeConjecture` for all of them. -/

open Real Finset

/-- Catalan's constant `G = Σ (-1)ⁿ/(2n+1)²`.  `Vol(Whitehead) = 4G`.
    A definitional alias of the one series definition
    `QOU.Transcendental.Volumes.catalanConstant`. -/
noncomputable def catalanG : ℝ := QOU.Transcendental.Volumes.catalanConstant

/-- van der Veen's positive-sum kernel for the Whitehead colored Jones
    (arXiv:math/0611181, Lemma 1):
    `S_{n,k} = ∏_{j=1}^{n} 2 sin²((k+j)π/N) / sin(jπ/N)`. -/
noncomputable def whiteheadS (N n k : ℕ) : ℝ :=
  ∏ j ∈ Finset.Icc 1 n,
    (2 * Real.sin (((k : ℝ) + j) * π / N) ^ 2 / Real.sin ((j : ℝ) * π / N))

/-- Each factor of `whiteheadS` is strictly positive on the summation range:
    for `1 ≤ j ≤ n` with `k + n ≤ N − 1`, both `jπ/N` and `(k+j)π/N` lie in
    `(0, π)`, so `sin > 0`. -/
theorem whiteheadS_factor_pos {N n k j : ℕ} (hN : 2 ≤ N) (hj1 : 1 ≤ j)
    (hjn : j ≤ n) (hkn : k + n ≤ N - 1) :
    0 < 2 * Real.sin (((k : ℝ) + j) * π / N) ^ 2 / Real.sin ((j : ℝ) * π / N) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hpi := Real.pi_pos
  -- denominator: 0 < sin(jπ/N)
  have hj1' : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by
    have : j ≤ N - 1 := le_trans hjn (le_trans (Nat.le_add_left n k) hkn)
    have : j < N := by omega
    exact_mod_cast this
  have hden : 0 < Real.sin ((j : ℝ) * π / N) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · positivity
    · rw [div_lt_iff₀ hNpos]; nlinarith [Real.pi_pos]
  -- numerator argument in (0, π)
  have hkj1 : (1 : ℝ) ≤ (k : ℝ) + j := by
    have : (0 : ℝ) ≤ (k : ℝ) := by positivity
    linarith
  have hkjN : (k : ℝ) + j < N := by
    have h1 : k + j ≤ N - 1 := le_trans (by omega : k + j ≤ k + n) hkn
    have h2 : k + j < N := by omega
    exact_mod_cast h2
  have hnum_sin : 0 < Real.sin (((k : ℝ) + j) * π / N) := by
    apply Real.sin_pos_of_pos_of_lt_pi
    · positivity
    · rw [div_lt_iff₀ hNpos]; nlinarith [Real.pi_pos]
  have hnum : 0 < 2 * Real.sin (((k : ℝ) + j) * π / N) ^ 2 := by positivity
  exact div_pos hnum hden


end QOU.Knot.WhiteheadVC
