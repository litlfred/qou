import QOU.Transcendental.MassTheory.BlochRigidity.Derivative.HasFDerivAtCompHolo
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Complex.RealDeriv
import QOU.MassTheory.BlochRigidity.ComplexAlgebra
import QOU.Core.BlochRigidityAlgebra

/-!
# `Derivative`, step 3 of 13: `isOpen_U`

Split from `QOU.Transcendental.MassTheory.BlochRigidity.Derivative` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isOpen_U
-/

set_option autoImplicit false

open Complex
open QOU.Core.BlochRigidityAlgebra (mem_compl_zero_one)

namespace QOU.Archimedean.BlochRigidity


/-- The punctured plane is open. -/
theorem isOpen_U : IsOpen ({0, 1}ᶜ : Set ℂ) := (Set.toFinite _).isClosed.isOpen_compl

/-! The algebra of the five-term arguments lives in `QOU.Core.BlochRigidityAlgebra`, over a
commutative ring with explicit inverses; the `ℂ` forms below instantiate it. -/


end QOU.Archimedean.BlochRigidity
