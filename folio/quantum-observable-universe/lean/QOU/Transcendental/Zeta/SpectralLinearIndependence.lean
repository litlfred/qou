import MathlibExt.PrimePowerIndependence
import MathlibExt.MertensEpsZero
import QOU.Transcendental.Zeta.MertensForm
import Mathlib.NumberTheory.LSeries.DirichletContinuation
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.RingTheory.Localization.Module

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
`SL₂(ℤ)` depends only on its trace (`hypEigen_add_inv`), and only `√X + 1` traces give norm
`≤ X` (`trace_le_of_hypNorm_le`): the length spectrum is very degenerate, which is the
arithmetic multiplicity that separates `SL₂(ℤ)` from a generic surface.

**Characteristic `p`.** `FrobeniusAnglesLI θ` says `π, θ₁, …, θ_g` are `ℚ`-linearly
independent. Kowalski (2008) proved this for most curves in families with large monodromy;
Mathlib has no moduli of curves over `𝔽_q`, so the theorem is cited in the remark
`rem:rh-period-spectral-duality`, not stated here. Proved: the supersingular angle `π/2`
carries a forced relation (`not_frobeniusAnglesLI_supersingular`), and a zero trace forces
that angle (`frobeniusAngle_eq_pi_div_two`). The ring algebra of the trace formula is
`MathlibExt.FrobeniusPowerSums`.

Algebraic independence of the ordinates is not a standard conjecture and is not stated.

Archimedean step: T2 `log_prime_linearIndependent_int` (exponential of a real logarithm).
Sorry-free. The named Props and the class `InghamLI` carry no instance.
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence

open QOU.Infra.MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-! ## Geometric side: primes -/

/-- **`log p` are `ℤ`-linearly independent.** If `Σ_{p ∈ s} a_p log p = 0` with integer `a_p`,
exponentiate: `∏ p^{a_p} = 1` in `ℚ`, so every `a_p = 0` by unique factorisation. -/
theorem log_prime_linearIndependent_int :
    LinearIndependent ℤ (fun p : Nat.Primes => Real.log ((p : ℕ) : ℝ)) := by
  rw [linearIndependent_iff']
  intro s g hsum
  apply MathlibExt.PrimePowerIndependence.primes_exponents_eq_zero_of_prod_eq_one s g
  have hexp := congrArg Real.exp hsum
  rw [Real.exp_sum, Real.exp_zero] at hexp
  have hterm : ∀ p ∈ s, Real.exp (g p • Real.log ((p : ℕ) : ℝ)) = ((p : ℕ) : ℝ) ^ g p := by
    intro p _
    have hp : (0 : ℝ) < ((p : ℕ) : ℝ) := by exact_mod_cast p.2.pos
    rw [zsmul_eq_mul, mul_comm, ← Real.rpow_def_of_pos hp, Real.rpow_intCast]
  rw [Finset.prod_congr rfl hterm] at hexp
  have hq : ((∏ p ∈ s, ((p : ℕ) : ℚ) ^ g p : ℚ) : ℝ) = ((1 : ℚ) : ℝ) := by
    push_cast; exact hexp
  exact_mod_cast hq

/-- **`log p` are `ℚ`-linearly independent** (the geometric side of the explicit formula). -/
theorem log_prime_linearIndependent :
    LinearIndependent ℚ (fun p : Nat.Primes => Real.log ((p : ℕ) : ℝ)) :=
  (LinearIndependent.iff_fractionRing ℤ ℚ).mp log_prime_linearIndependent_int

/-! ## Spectral side: zeros of `ζ` and of Dirichlet `L`-functions -/

/-- A nontrivial zero of `ζ`: a zero in the critical strip `0 < Re ρ < 1`. -/
def IsNontrivialZero (ρ : ℂ) : Prop := riemannZeta ρ = 0 ∧ 0 < ρ.re ∧ ρ.re < 1

/-- The positive ordinates `γ > 0` of nontrivial zeros of `ζ`. -/
def zetaOrdinates : Set ℝ := {γ | 0 < γ ∧ ∃ ρ, IsNontrivialZero ρ ∧ ρ.im = γ}

/-- **The linear independence hypothesis (LI) for `ζ`** (Wintner 1935, Ingham 1942): every
nontrivial zero is simple, distinct nontrivial zeros have distinct ordinates, and the positive
ordinates are linearly independent over `ℚ`. Open. -/
def ZetaZerosLI : Prop :=
  (∀ ρ, IsNontrivialZero ρ → deriv riemannZeta ρ ≠ 0) ∧
  (∀ ρ ρ', IsNontrivialZero ρ → IsNontrivialZero ρ' → ρ.im = ρ'.im → ρ = ρ') ∧
  LinearIndependent ℚ (fun γ : zetaOrdinates => (γ : ℝ))

/-- A positive ordinate of a nontrivial zero of `L(s, χ)` for a primitive Dirichlet character
`χ` of some modulus `N`. -/
structure PrimitiveOrdinate where
  /-- The modulus. -/
  N : ℕ+
  /-- The character. -/
  χ : DirichletCharacter ℂ N
  primitive : χ.IsPrimitive
  /-- The ordinate. -/
  γ : ℝ
  pos : 0 < γ
  zero : ∃ ρ : ℂ, χ.LFunction ρ = 0 ∧ 0 < ρ.re ∧ ρ.re < 1 ∧ ρ.im = γ

/-- **Grand simplicity hypothesis** (Rubinstein–Sarnak 1994), linear part: the positive
ordinates of the nontrivial zeros of all primitive Dirichlet `L`-functions, each labelled by its
character, are linearly independent over `ℚ`. Open. -/
def GrandSimplicity : Prop :=
  LinearIndependent ℚ (fun o : PrimitiveOrdinate => o.γ)

/-- The `ζ` component of a `PrimitiveOrdinate`: the trivial character mod `1`, whose
`L`-function is `ζ`. -/
noncomputable def zetaOrdinateEmbed (γ : zetaOrdinates) : PrimitiveOrdinate where
  N := 1
  χ := 1
  primitive := DirichletCharacter.isPrimitive_one_level_one
  γ := γ
  pos := γ.2.1
  zero := by
    obtain ⟨ρ, ⟨hz, h0, h1⟩, him⟩ := γ.2.2
    refine ⟨ρ, ?_, h0, h1, him⟩
    have : DirichletCharacter.LFunction (1 : DirichletCharacter ℂ ((1 : ℕ+) : ℕ)) = riemannZeta :=
      DirichletCharacter.LFunction_modOne_eq
    rw [this]; exact hz

/-- Grand simplicity contains the linear part of LI for `ζ`. -/
theorem GrandSimplicity.zetaZerosLI_ordinates (h : GrandSimplicity) :
    LinearIndependent ℚ (fun γ : zetaOrdinates => (γ : ℝ)) := by
  have := h.comp zetaOrdinateEmbed (fun a b hab => by
    have := congrArg PrimitiveOrdinate.γ hab
    exact Subtype.ext this)
  exact this

/-! ## Mertens: the `ε = 0` and `ε`-forms under LI -/

/-- **Ingham's theorem (cited, not formalised).** If the ordinates are `ℚ`-linearly independent
then `limsup M(x)/√x = +∞` and `liminf M(x)/√x = -∞`; in particular the `ε = 0` bound fails.
Ingham proved this under RH; without RH the bound fails by the classical `Ω`-theorem for `M`.
Ref: A. E. Ingham, *On two conjectures in the theory of numbers*, Amer. J. Math. 64 (1942)
313–319; Titchmarsh §14.28. -/
class InghamLI : Prop where
  /-- LI refutes `|M(n)| = O(√n)`. -/
  not_epsZero : ZetaZerosLI → ¬ MertensEpsZeroBound

theorem not_mertensEpsZeroBound [InghamLI] (h : ZetaZerosLI) : ¬ MertensEpsZeroBound :=
  InghamLI.not_epsZero h

/-- **Consistency of the two Mertens forms with LI.** Under Littlewood's and Ingham's cited
theorems, RH and LI together give the `ε`-form of the Mertens bound and the failure of the
`ε = 0` form. Neither hypothesis is claimed. -/
theorem rh_li_mertens [LittlewoodMertens] [InghamLI] (hRH : RiemannHypothesis)
    (hLI : ZetaZerosLI) : MertensSqrtBound ∧ ¬ MertensEpsZeroBound :=
  ⟨LittlewoodMertens.equiv.mp hRH, InghamLI.not_epsZero hLI⟩

/-- The `ε = 0` bound would imply RH under Littlewood: it implies the `ε`-form. -/
theorem riemannHypothesis_of_epsZero [LittlewoodMertens] (h : MertensEpsZeroBound) :
    RiemannHypothesis :=
  LittlewoodMertens.equiv.mpr h.mertensSqrtBound

/-! ## Selberg / Maass -/

/-- Spectral linear independence of a family of spectral parameters. -/
def SpectralLI {ι : Type*} (r : ι → ℝ) : Prop := LinearIndependent ℚ r

/-- Simple spectrum: distinct labels give distinct spectral parameters. -/
def SimpleSpectrum {ι : Type*} (r : ι → ℝ) : Prop := Function.Injective r

/-- Linear independence implies simplicity. -/
theorem SpectralLI.simpleSpectrum {ι : Type*} {r : ι → ℝ} (h : SpectralLI r) :
    SimpleSpectrum r := LinearIndependent.injective h

/-- **Maass spectral LI** (conjecture): the spectral parameters `r_j` (eigenvalue
`1/4 + r_j²`) of the Maass cusp forms on `SL₂(ℤ)\ℍ`, listed with multiplicity, are linearly
independent over `ℚ`. Stated for the parameter sequence as data, since Mathlib has no
Laplacian on the modular surface. Open. -/
def MaassSpectralLI (r : ℕ → ℝ) : Prop := SpectralLI r

/-- **Maass simple spectrum** (Cartier; Sarnak): the cusp spectrum of `SL₂(ℤ)\ℍ` is simple.
Stated for the parameter sequence as data. Open. -/
def MaassSimpleSpectrum (r : ℕ → ℝ) : Prop := SimpleSpectrum r

theorem MaassSpectralLI.simple {r : ℕ → ℝ} (h : MaassSpectralLI r) : MaassSimpleSpectrum r :=
  SpectralLI.simpleSpectrum h

/-- The larger eigenvalue `λ = (t + √(t² - 4))/2` of a hyperbolic element of `SL₂(ℤ)` of trace
`t`; its norm is `λ²` and its geodesic length is `2 log λ`. -/
noncomputable def hypEigen (t : ℝ) : ℝ := (t + Real.sqrt (t ^ 2 - 4)) / 2

/-- The norm `N = λ²` of a hyperbolic class of trace `t`. -/
noncomputable def hypNorm (t : ℝ) : ℝ := hypEigen t ^ 2

/-- **The norm depends only on the trace**: `λ + λ⁻¹ = t` for `t ≥ 2`. -/
theorem hypEigen_add_inv {t : ℝ} (ht : 2 ≤ t) : hypEigen t + (hypEigen t)⁻¹ = t := by
  have hd : 0 ≤ t ^ 2 - 4 := by nlinarith
  have hs := Real.mul_self_sqrt hd
  have hpos : 0 < hypEigen t := by
    unfold hypEigen; have := Real.sqrt_nonneg (t ^ 2 - 4); linarith
  have hinv : (hypEigen t)⁻¹ = (t - Real.sqrt (t ^ 2 - 4)) / 2 := by
    apply inv_eq_of_mul_eq_one_right
    unfold hypEigen; nlinarith
  rw [hinv]; unfold hypEigen; ring

/-- **Few distinct norms.** For a trace `t ≥ 3`, `λ ≥ t - 1`, so norm `≤ X` forces
`t ≤ √X + 1`: at most `√X + 1` traces, hence at most that many distinct lengths, give norm
`≤ X`. -/
theorem trace_le_of_hypNorm_le {t X : ℝ} (ht : 3 ≤ t) (h : hypNorm t ≤ X) :
    t ≤ Real.sqrt X + 1 := by
  have hd : (t - 2) ^ 2 ≤ t ^ 2 - 4 := by nlinarith
  have hs : t - 2 ≤ Real.sqrt (t ^ 2 - 4) :=
    (Real.le_sqrt (by linarith) (by nlinarith)).mpr hd
  have hl : t - 1 ≤ hypEigen t := by unfold hypEigen; linarith
  have hsq : (t - 1) ^ 2 ≤ X := by
    unfold hypNorm at h; nlinarith
  have := (Real.le_sqrt (by linarith) (le_trans (sq_nonneg _) hsq)).mpr hsq
  linarith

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

/-- **Supersingular forced relation.** The angle `π/2` is not independent of `π`:
`1·π - 2·(π/2) = 0`. -/
theorem not_frobeniusAnglesLI_supersingular : ¬ FrobeniusAnglesLI ![Real.pi / 2] := by
  intro h
  have h2 : LinearIndependent ℚ ![Real.pi, Real.pi / 2] := h
  have := (LinearIndependent.pair_iff.mp h2) 1 (-2) (by
    simp only [one_smul, neg_smul]; rw [show (2 : ℚ) • (Real.pi / 2) = Real.pi by
      rw [Rat.smul_def]; push_cast; ring]; ring)
  norm_num at this

end QOU.Transcendental.Zeta.SpectralLinearIndependence
