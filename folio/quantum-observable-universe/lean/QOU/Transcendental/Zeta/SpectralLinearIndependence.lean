import QOU.Core.SpectralLISimple
import QOU.Core.SpectralLIGeneric
import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module
import QOU.Transcendental.Zeta.SpectralLinearIndependence.LogPrimeLinearIndependent
import QOU.Transcendental.Zeta.SpectralLinearIndependence.ZetaZerosLIOrdinates
import QOU.Transcendental.Zeta.SpectralLinearIndependence.NotMertensEpsZeroBound
import QOU.Transcendental.Zeta.SpectralLinearIndependence.RhLiMertens

/-!
# Linear independence on both sides of the explicit formula

The explicit formula pairs the zeros of `ζ` with the primes, and the Selberg trace formula
pairs the Laplace eigenvalues of `SL₂(ℤ)\ℍ` with its closed geodesics. In characteristic `p`
the Lefschetz trace formula pairs Frobenius eigenvalues with point counts. On each geometric
side the relations among the "frequencies" are known; on each spectral side the expectation is
that there are no relations beyond the forced ones. This file states every such statement
together with its dual.

**Primes and zeros of `ζ`.**
* Geometric side, proved: `log_prime_linearIndependent`, the numbers `log p` are linearly
  independent over `ℚ`. This is unique factorisation
  (`MathlibExt.PrimePowerIndependence`) exponentiated.
* Spectral side, named: `ZetaZerosLI`, the linear independence hypothesis of Wintner and
  Ingham. The positive ordinates of the nontrivial zeros are `ℚ`-linearly independent, every
  zero is simple, and no two nontrivial zeros share an ordinate. `GrandSimplicity` is the
  version over all primitive Dirichlet characters (Rubinstein–Sarnak 1994). Proved:
  `GrandSimplicity.zetaZerosLI_ordinates`, its `ζ` component.

**Mertens.** `InghamLI` cites Ingham (1942): LI implies `M(x)/√x` is unbounded above and below,
so it refutes the `ε = 0` bound `MertensEpsZeroBound`. It does not touch the `ε`-form
`MertensSqrtBound`, which is RH by Littlewood; `rh_li_mertens` proves the two are consistent:
under both cited classes, RH and LI give the `ε`-form and the failure of the `ε = 0` form.

**Selberg / Maass.** The spectral statements `SpectralLI` and `SimpleSpectrum` are stated for a
sequence of spectral parameters; Mathlib has no Laplacian on the modular surface, so
`MaassSpectralLI` and `MaassSimpleSpectrum` (Cartier, Sarnak) are those predicates applied to
the Maass spectral parameters, given as data. Proved: `SpectralLI.simpleSpectrum`
(independence implies simplicity). On the geometric side, the norm of a hyperbolic element of
`SL₂(ℤ)` depends only on its trace (`QOU.Core.SpectralLIGeneric.hyp_add_inv`), and only `√X + 1` traces give norm
`≤ X` (`QOU.Core.SpectralLIGeneric.trace_le_of_hyp_norm_le`): the length spectrum is very degenerate, which is the
arithmetic multiplicity that separates `SL₂(ℤ)` from a generic surface.

**Characteristic `p`.** `FrobeniusAnglesLI θ` says `π, θ₁, …, θ_g` are `ℚ`-linearly
independent. Kowalski (2008) proved this for most curves in families with large monodromy;
Mathlib has no moduli of curves over `𝔽_q`, so the theorem is cited in the remark
`rem:rh-period-spectral-duality`, not stated here. Proved: the supersingular angle `π/2`
carries a forced relation (`QOU.Core.SpectralLIGeneric.not_linearIndependent_pair_half`), and a zero trace forces
that angle (`frobeniusAngle_eq_pi_div_two`). The ring algebra of the trace formula is
`MathlibExt.FrobeniusPowerSums`.

Algebraic independence of the ordinates is not a standard conjecture and is not stated.

Archimedean step: T2 frobeniusAngle_eq_pi_div_two (exponential of a real logarithm).
Sorry-free. The named Props and the class `InghamLI` carry no instance.

The other archimedean statements of this file are a chain of modules under
`SpectralLinearIndependence/`, one each (`qou-lean-rules` §7e).
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence

open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-! ## Geometric side: primes -/

/-- The `ε = 0` bound would imply RH under Littlewood: it implies the `ε`-form. -/
theorem riemannHypothesis_of_epsZero [LittlewoodMertens] (h : MertensEpsZeroBound) :
    RiemannHypothesis :=
  LittlewoodMertens.equiv.mpr h.mertensSqrtBound

/-! ## Selberg / Maass -/

/-- The larger eigenvalue `λ = (t + √(t² - 4))/2` of a hyperbolic element of `SL₂(ℤ)` of trace
`t`; its norm is `λ²` and its geodesic length is `2 log λ`. -/
noncomputable def hypEigen (t : ℝ) : ℝ := (t + Real.sqrt (t ^ 2 - 4)) / 2

/-- The norm `N = λ²` of a hyperbolic class of trace `t`. -/
noncomputable def hypNorm (t : ℝ) : ℝ := hypEigen t ^ 2

/- `hypEigen t ^ 2 = t ^ 2 - 4` under the square root, the input to the two generic
statements `QOU.Core.SpectralLIGeneric.hyp_add_inv` (`λ + λ⁻¹ = t`, so the norm depends only on
the trace) and `trace_le_of_hyp_norm_le` (norm `≤ X` forces `t ≤ √X + 1`), applied at
`s = √(t² - 4)`, `r = √X`. -/

/-! ## Characteristic `p` -/

/-- Frobenius angles `θ₁, …, θ_g` of a curve over `𝔽_q` are independent: `π, θ₁, …, θ_g` are
linearly independent over `ℚ`. -/
def FrobeniusAnglesLI {g : ℕ} (θ : Fin g → ℝ) : Prop :=
  LinearIndependent ℚ (Fin.cons Real.pi θ : Fin (g + 1) → ℝ)

/-- A Frobenius angle `θ ∈ [0, π]` with `cos θ = a / (2√q)` and trace `a = 0` is `π/2`. -/
theorem frobeniusAngle_eq_pi_div_two {θ : ℝ} (hθ : θ ∈ Set.Icc 0 Real.pi)
    (hcos : Real.cos θ = 0) : θ = Real.pi / 2 :=
  Real.injOn_cos hθ ⟨by positivity, by linarith [Real.pi_pos]⟩
    (hcos.trans Real.cos_pi_div_two.symm)

/- The supersingular angle `π/2` carries a forced relation: `FrobeniusAnglesLI ![π/2]` fails by
`QOU.Core.SpectralLIGeneric.not_linearIndependent_pair_half` at `p = π`
(`1·π - 2·(π/2) = 0`), since `π/2 = (1/2 : ℚ) • π`. -/

end QOU.Transcendental.Zeta.SpectralLinearIndependence
