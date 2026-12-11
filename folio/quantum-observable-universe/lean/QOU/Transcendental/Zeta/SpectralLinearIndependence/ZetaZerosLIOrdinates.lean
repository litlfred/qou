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

/-!
# `zetaZerosLI_ordinates`

One link of `QOU.Transcendental.Zeta.SpectralLinearIndependence`:
Linear independence on both sides of the explicit formula.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T2 zetaZerosLI_ordinates
-/

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- A nontrivial zero of `ζ`: a zero in the critical strip `0 < Re ρ < 1`. -/
def IsNontrivialZero (ρ : ℂ) : Prop := riemannZeta ρ = 0 ∧ 0 < ρ.re ∧ ρ.re < 1

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- The positive ordinates `γ > 0` of nontrivial zeros of `ζ`. -/
def zetaOrdinates : Set ℝ := {γ | 0 < γ ∧ ∃ ρ, IsNontrivialZero ρ ∧ ρ.im = γ}

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- **The linear independence hypothesis (LI) for `ζ`** (Wintner 1935, Ingham 1942): every
nontrivial zero is simple, distinct nontrivial zeros have distinct ordinates, and the positive
ordinates are linearly independent over `ℚ`. Open. -/
def ZetaZerosLI : Prop :=
  (∀ ρ, IsNontrivialZero ρ → deriv riemannZeta ρ ≠ 0) ∧
  (∀ ρ ρ', IsNontrivialZero ρ → IsNontrivialZero ρ' → ρ.im = ρ'.im → ρ = ρ') ∧
  LinearIndependent ℚ (fun γ : zetaOrdinates => (γ : ℝ))

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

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

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- **Grand simplicity hypothesis** (Rubinstein–Sarnak 1994), linear part: the positive
ordinates of the nontrivial zeros of all primitive Dirichlet `L`-functions, each labelled by its
character, are linearly independent over `ℚ`. Open. -/
def GrandSimplicity : Prop :=
  LinearIndependent ℚ (fun o : PrimitiveOrdinate => o.γ)

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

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

end QOU.Transcendental.Zeta.SpectralLinearIndependence

namespace QOU.Transcendental.Zeta.SpectralLinearIndependence
open MertensConvolution MertensFunction QOU.Transcendental.Zeta.MertensForm

/-- Grand simplicity contains the linear part of LI for `ζ`. -/
theorem GrandSimplicity.zetaZerosLI_ordinates (h : GrandSimplicity) :
    LinearIndependent ℚ (fun γ : zetaOrdinates => (γ : ℝ)) := by
  have := h.comp zetaOrdinateEmbed (fun a b hab => by
    have := congrArg PrimitiveOrdinate.γ hab
    exact Subtype.ext this)
  exact this

/-! ## Mertens: the `ε = 0` and `ε`-forms under LI -/

end QOU.Transcendental.Zeta.SpectralLinearIndependence
