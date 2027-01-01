import BraidKnotOctonion.WhiteheadChainGaussian
import BraidKnotOctonion.WhiteheadChainJones
import QOU.Transcendental.BraidKnotOctonion.CatalanValueBounds.Cl2PiDivTwoPos
import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptotic
import QOU.Transcendental.BraidKnotOctonion.LobachevskyDerivative
import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.FinalLe
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma1RootOfUnityKashaev.VdvWhiteheadLinkJonesAtKashaevPoint
import QOU.Transcendental.BraidKnotOctonion.WhiteheadLemma4Reduction.NormWhiteheadLinkPhase
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2AddTwoPi
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.Cl2Neg
import QOU.Transcendental.MathlibExt.BlochWignerLobachevsky.LobPiDivTwo
import QOU.Transcendental.MathlibExt.ComplexGaussianSumNonCancellation.NormTsumSubFinsetSumLe

/-!
# The volume conjecture for every Whitehead chain

The Whitehead chain `W_{a,b,c,d}` is the closure of `a` full twists, `b` belts, `c` clasps and `d`
mirror clasps. The Whitehead link is `W_{0,1,1,0}`. van der Veen expands the coloured Jones
polynomial `J_N` of each chain at `t = e^{2πi/N}`. This file and the files in `WhiteheadChains/`
prove the expansion for `chainJones` (`BraidKnotOctonion/WhiteheadChainJones.lean`), for every
`a ∈ ℤ`, `b ≥ 1` and `c + d ≥ 1`. `BraidKnotOctonion/WhiteheadChainLink.lean` proves that `chainJones` is the
coloured Jones polynomial of the diagram of the chain, computed by the coloured `U_q(sl₂)` state sum.

**Lemma 1** (`lemma_1_one_belt`, `lemma_1_even`, `lemma_1_odd`). At `t = e^{2πi/N}` the value is a sum
of positive numbers `S_{n,k}` with explicit phases `φ_N` and `χ_{N,n}`. With two or more belts it is
zero for even `N`, and a single positive sum for `N = 2M + 1`: the belt is `N` when `2n + 1 = N` and
zero for the other `n < N`.

**The expansion** (`main_theorem_one_belt`, `main_theorem_many_belts`). Put `m = 4a − c + d`,
`p = c + d` and `Vol = 8p Λ(π/4)`. Then `J_N` divided by

* `E' N^{3/2} exp((Vol + i CS) N/(2π))`, `E' = (−1)^p 2^{−p} e^{iπm/4} ((p − im)/2)^{−1/2}`, if `b = 1`;
* `E' N^b exp((Vol + i CS) N/(2π))`, `E' = (−1)^p 2^{−p} e^{iπm/4}`, if `b ≥ 2` and `N` is odd,

tends to `1`. So `(2π/N) log|J_N| → Vol` for one belt and along odd `N` for more (`volume_one_belt`,
`volume_many_belts`), and the `lim sup` over all `N` is `Vol` for every chain (`limsup_volume`).

**In terms of the central value** `S̃_N = S_{⌊N/2⌋,⌊N/4⌋}`: `lemma_2a` and `lemma_2b` compare `S_{n,k}`
with `S̃_N` near the centre and far from it, and `lemma_4` and `lemma_5` are the expansions of `J_N` by the
power `S̃_N^{c+d}`.

**Why it holds.** Near `n = N/2`, `k = N/4` the numbers `S_{n,k}` are `S̃_N` times the Gaussian
`exp(−(π/N)(x² + 2xy + 2y²))` in the signed distances `x`, `y` from the centre, and far from it they are
negligible (`term_bound`, van der Veen's Lemma 2). Summing over `k` leaves `exp(−πx²/(2N))` times the
constant `S̃_N √(N/2)`, with an error that tends to zero (`innerSum_near`). The `p`-th power of this,
times `χ_{N,n}^m`, is again a Gaussian, with the complex parameter `(p − im)/(2N)`. Poisson summation
turns its sum over `n` into one term and an exponentially small rest (`tendsto_gauss_sum`). The size
of `S̃_N` is Stirling's formula for the products of sines (`lemma_3`): the terms of order `N`
add up to `4Λ(π/4)`, and the logarithms of `N` cancel up to `−½ log(2N)`.

**Compared with the source.**

* For `b ≥ 2` the source prints `E = +2π(c+d) log 2 + …` in the main theorem. The sign is a misprint: its
  own Lemmas 3 and 5 each give a factor `2^{−(c+d)/2}`, so the term is `−2π(c+d) log 2`, as proved here.
* The source's Lemma 2 takes `x` and `y` as absolute values. The expansion `x² + 2xy + 2y²` holds for signed
  distances, and this changes the constant for one belt. Its `g_N` has `4a + c − d` where `4a − c + d` is
  meant.
* The expansion needs a clasp. For `a = c = d = 0` and `b = 1` the value is `N²` (`no_clasp`), without the
  factor `N^{3/2}`.
* `Vol` is defined here by the formula `8(c+d) Λ(π/4)`. That it is the hyperbolic volume of the complement
  is the octahedral decomposition of the source's reference [10], which is not proved here.

-- Ref: [vanderveen2008] van der Veen, *Proof of the volume conjecture for Whitehead chains*,
--      AGT 8 (2008) 603–624, arXiv math/0611181: Lemmas 1 to 5, main theorem, Conjecture 2
-/

namespace QOU.Knot.WhiteheadChain

open Real Filter Topology QOU.Knot.FigureEightVolume QOU.Knot.WhiteheadInner
  ClausenFunctionMathlibFiller BlochWignerLobachevsky _root_.MathlibExt

/-- The Kashaev point `s = e^{πi/N}`, so that `t = s² = e^{2πi/N}`. -/
noncomputable def rootPoint (N : ℕ) : ℂ := Complex.exp (((π / N : ℝ) : ℂ) * Complex.I)

/-- `χ_{N,n} = exp(n(n+1−N)πi/(2N))`. -/
noncomputable def chi (N n : ℕ) : ℂ :=
  Complex.exp ((((n : ℝ) * ((n : ℝ) + 1 - N) * π / (2 * N) : ℝ) : ℂ) * Complex.I)

/-- `φ_N = exp((N−1)(c−d)πi/N)` if `c + d = 1`, and `(−1)^{(N−1)(c−d)}` otherwise. -/
noncomputable def phi (N c d : ℕ) : ℂ :=
  if c + d = 1 then Complex.exp ((((N : ℝ) - 1) * ((c : ℝ) - d) * π / N : ℝ) * Complex.I)
  else (-1) ^ (((N : ℤ) - 1) * ((c : ℤ) - d))

/-- The positive inner sum `Σ_{k<N−n} S_{n,k}`. -/
noncomputable def innerSum (N n : ℕ) : ℝ := ∑ k ∈ Finset.range (N - n), whiteheadTerm N n k

/-- The window radius `N^{3/5}`. -/
noncomputable def rad (N : ℕ) : ℝ := ((N : ℝ) ^ ((1 : ℝ) / 5)) ^ 3

/-- The width `√(N/2)` of the inner Gaussian sum. -/
noncomputable def wid (N : ℕ) : ℝ := Real.sqrt ((N : ℝ) / 2)

/-- Relative error of the Gaussian model of the inner sum. -/
noncomputable def eps (N : ℕ) : ℝ := 2 * winF N (rad N) + 3 * Real.exp (-(π * N / 2))

/-- Absolute error of the Gaussian model of the inner sum. -/
noncomputable def tau (N : ℕ) : ℝ :=
  N * tailF N (rad N) / wid N + 4 * Real.exp (-(π * N / 24))

/-- The inner sum, divided by its maximal size. -/
noncomputable def nrm (N n : ℕ) : ℝ := innerSum N n / (ampB N * wid N)

/-- The volume `8(c+d) Λ(π/4) = 4(c+d) Cl₂(π/2)` in van der Veen's expansion. The source quotes from
elsewhere that this is the hyperbolic volume of the complement of `W_{a,b,c,d}`; here it is
defined by this formula. -/
noncomputable def chainVol (c d : ℕ) : ℝ := (c + d) * (Vol_Borromean / 2)

/-- The constant `CS`: `(−4a+c−d)/8 · 2π²` if `c + d = 1`, and `(−4a−7c+7d)/8 · 2π²` otherwise. -/
noncomputable def chainCS (a : ℤ) (c d : ℕ) : ℝ :=
  if c + d = 1 then (-4 * a + c - d) / 8 * (2 * π ^ 2) else (-4 * a - 7 * c + 7 * d) / 8 * (2 * π ^ 2)

/-- The leading exponential `exp((Vol + i CS) N/(2π))`. -/
noncomputable def lead (N : ℕ) (a : ℤ) (c d : ℕ) : ℂ :=
  Complex.exp (((chainVol c d : ℂ) + Complex.I * chainCS a c d) * N / (2 * π))

/-- The constant of the one-belt expansion:
`(−1)^{c+d} 2^{−(c+d)} e^{iπm/4} ((c+d−im)/2)^{−1/2}`, `m = 4a−c+d`. -/
noncomputable def constOne (a : ℤ) (c d : ℕ) : ℂ :=
  (-1) ^ (c + d) * (1 / 2) ^ (c + d)
    * (Complex.exp ((((4 * a - c + d : ℤ) : ℝ) * π / 4 : ℝ) * Complex.I)
        / kap (c + d) (4 * a - c + d) ^ (1 / 2 : ℂ))

/-- The constant of the expansion with at least two belts: `(−1)^{c+d} 2^{−(c+d)} e^{iπm/4}`. -/
noncomputable def constMany (a : ℤ) (c d : ℕ) : ℂ :=
  (-1) ^ (c + d) * (1 / 2) ^ (c + d)
    * Complex.exp ((((4 * a - c + d : ℤ) : ℝ) * π / 4 : ℝ) * Complex.I)

end QOU.Knot.WhiteheadChain
