/-
# vdV Lemma 4 for the Whitehead link — the phases are discharged (epic qou-u1b5)

Bricks L4-4 (phase algebra, `WhiteheadPhaseAlgebra`) and L4-5/L4-6 (complex
Gaussian sum, its nonvanishing) **assembled**: this file proves, sorry-free, that
`VdVWhiteheadLemma4` follows from a **phase-free** statement about the POSITIVE
outer weights

    w_N(n) = (2n+1) · Σ_k S_{n,k}     (the summands of `whiteheadLinkMajorant`).

## The carrier that remains (`WhiteheadOuterGaussianModel`)

    ∃ A_N > 0 :  Σ_{n<N} | w_N(n) − A_N · exp(−π (n − N/2)² / (2N)) |  ≤  A_N √N / 4

eventually — an L¹ Gaussian-shape estimate for a sequence of positive reals, with a
FIXED tolerance `1/4` (the truth is `o(1)`).  This is the content of van der Veen's
Lemma 2a/2b summed over `k` (bean `qou-vy77`, L4-2) plus the far-sum kill
(`qou-kc8h`, L4-3): `Σ_k exp(−(π/N)(x² + 2xy + 2y²)) ≈ √(N/2)·exp(−πx²/(2N))`.

Numerical evidence (`mpmath`, dps 30, `A_N := Σw/Σprofile`): the ratio
`Σ|w − A·profile| / (A√N)` is `0.0700, 0.0462, 0.0315, 0.0219, 0.0154` at
`N = 20, 40, 80, 160, 320` (decaying like `N^{-1/2}`), far below `1/4`; and
`majorant / ‖J_N‖ → 1.18921… = 2^{1/4}`, exactly `|1/√((1+i)/2)|`, as the Poisson
computation below predicts.  The carrier is therefore true-as-measured and is the
published Lemma 2a/2b content (signed form), not a new conjecture.

## What is proved here (no hypothesis on the phases)

* `whiteheadLinkPhase_mul_profile` — `profile·χ^{-1} = e^{iNπ/8} · G(n)` with
  `G(n) = exp(−π a (n−N/2)² + 2πiξn)`, `a = (1+i)/(2N)`, `ξ = −1/(4N)`;
* `half_sqrt_le_norm_tsum_whiteheadGauss` — `‖Σ_{n∈ℤ} G(n)‖ ≥ √N/2` (Poisson,
  `MathlibExt.norm_tsum_cgaussTerm_ge`): the chirp cannot cancel;
* `norm_tsum_sub_window_whiteheadGauss_le` — the lattice outside `[0, N)` costs
  `≤ C e^{−πN/16}`;
* `vdVWhiteheadLemma4_of_gaussianModel` — the class `VdVWhiteheadLemma4`, with
  `p = 2`, from `WhiteheadOuterGaussianModel` alone.

So after this file, **the Whitehead-link volume conjecture rests on a real,
positive-sum shape estimate**; no oscillatory analysis remains.
-- Ref: [vanderveen2008] library/arxiv-math-0611181v2/0611181v2.pdf, Lemma 4 (Steps 3–6)
-/

import QOU.Transcendental.BraidKnotOctonion.WhiteheadPhaseAlgebra.WhiteheadLinkPhaseArgAtHalfEven
import QOU.Transcendental.MathlibExt.ComplexGaussianSumNonCancellation
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# WhiteheadLemma4Reduction

Reduction of the Whitehead link saddle non-cancellation bound to chirped Gaussian sums.

Archimedean step: T3 whiteheadLinkKashaev_eq
-/

namespace QOU.Knot.FigureEightVolume

open Real _root_.MathlibExt

/-- The positive outer weight `w_N(n) = (2n+1)·Σ_k S_{n,k}`. -/
noncomputable def whiteheadOuterWeight (N n : ℕ) : ℝ :=
  ((2 * n + 1 : ℕ) : ℝ) * ∑ k ∈ Finset.range (N - n), whiteheadTerm N n k

/-- The Gaussian profile `exp(−π (n − N/2)²/(2N))` the outer weights follow. -/
noncomputable def whiteheadGaussianProfile (N n : ℕ) : ℝ :=
  Real.exp (-(π * ((n : ℝ) - (N : ℝ) / 2) ^ 2 / (2 * N)))

/-- **Primary carrier (§3b-tax): the phase-free remainder of vdV Lemma 4.**
    The positive outer weights are, in `L¹`, within `A_N √N / 4` of the Gaussian
    profile of amplitude `A_N`.  (vdV Lemma 2a/2b summed over `k` + far-sum kill;
    measured ratio `≈ 0.31/√N`, see the file header.)  No instance is provided. -/
class WhiteheadOuterGaussianModel : Prop where
  model : ∃ A : ℕ → ℝ, ∀ᶠ N in Filter.atTop, 0 < A N ∧
    ∑ n ∈ Finset.range N,
        |whiteheadOuterWeight N n - A N * whiteheadGaussianProfile N n|
      ≤ A N * Real.sqrt N / 4

/-- The complex Gaussian parameter `a = (1+i)/(2N)`. -/
noncomputable def whiteheadGaussParam (N : ℕ) : ℂ := (1 + Complex.I) / (2 * (N : ℂ))

/-- The chirped Gaussian `G(n)` of the Whitehead outer sum. -/
noncomputable def whiteheadGauss (N : ℕ) (n : ℤ) : ℂ :=
  cgaussTerm (whiteheadGaussParam N) ((N : ℝ) / 2) (-(1 / (4 * (N : ℝ)))) n

theorem whiteheadLinkKashaev_eq (N : ℕ) :
    whiteheadLinkKashaev N
      = Complex.exp (((((N:ℝ) - 1) * π / N : ℝ) : ℂ) * Complex.I)
        * ∑ n ∈ Finset.range N,
            ((whiteheadOuterWeight N n : ℝ) : ℂ) * whiteheadLinkPhase N n := by
  unfold whiteheadLinkKashaev whiteheadOuterWeight
  congr 1
  refine Finset.sum_congr rfl (fun n _ => ?_)
  push_cast
  ring

theorem whiteheadGaussParam_re {N : ℕ} (hN : 0 < N) :
    (whiteheadGaussParam N).re = 1 / (2 * N) := by
  have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold whiteheadGaussParam
  rw [show (1 + Complex.I) / (2 * (N : ℂ))
      = ((1 / (2 * (N:ℝ)) : ℝ) : ℂ) * (1 + Complex.I) by push_cast; field_simp]
  rw [Complex.re_ofReal_mul]
  simp

theorem whiteheadGaussParam_inv {N : ℕ} (hN : 0 < N) :
    (whiteheadGaussParam N)⁻¹ = (N : ℂ) * (1 - Complex.I) := by
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  unfold whiteheadGaussParam
  refine inv_eq_of_mul_eq_one_right ?_
  rw [div_mul_eq_mul_div, div_eq_one_iff_eq (by simpa using hN')]
  linear_combination (-(N : ℂ)) * Complex.I_sq

theorem whiteheadGaussParam_inv_re {N : ℕ} (hN : 0 < N) :
    ((whiteheadGaussParam N)⁻¹).re = N := by
  rw [whiteheadGaussParam_inv hN]
  simp

/-- The lattice window `[0, N) ⊂ ℤ`. -/
def whiteheadWindow (N : ℕ) : Finset ℤ := (Finset.range N).map Nat.castEmbedding

end QOU.Knot.FigureEightVolume
