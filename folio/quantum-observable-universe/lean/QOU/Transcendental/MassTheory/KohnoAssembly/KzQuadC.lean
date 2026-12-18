import QOU.Transcendental.MassTheory.KohnoAssembly.CountableRootOfUnityCouplings
import QOU.MassTheory.KohnoComparison
import QOU.Core.KohnoAssembly
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma
import HeckeTemperleyLieb.BraidHeckeFactor
import BraidKnotOctonion.JMProjectorContinuity
import BraidKnotOctonion.TensorEmbedding
import BraidKnotOctonion.JimboActionKernel
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Module.Connected
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `KohnoAssembly`, step 37 of 43: `kzQuadC`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzQuadC
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set
section Assembly
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra
variable {m : ℕ}

theorem kzQuadC (m : ℕ) (c κ : ℂ) :
    ∀ hm : 0 < m, IsHeckeQuad (Complex.exp (2 * κ * (Real.pi * I) * c)) (qC κ) (qC κ)⁻¹
      ((kzBraidRep (permRep (R := ℂ) (k := m + 1)) κ c (σ ⟨0, hm⟩) :
        (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) := by
  intro hm
  cases m with
  | zero => exact absurd hm (lt_irrefl 0)
  | succ k => exact LocalMonodromy.kzBraidRep_sigma_isHeckeQuad (permRep (R := ℂ) (k := k + 2)) κ c 0

/-- The KZ representation of `H_{m+1}(q(κ))` at a complex coupling `κ`. -/
noncomputable def kzHeckeC (m : ℕ) (c κ : ℂ) :
    Hecke ℂ (qC κ) (qC κ)⁻¹ m →ₐ[ℂ] Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ :=
  heckeOfBraidRepOfZero (s := Complex.exp (2 * κ * (Real.pi * I) * c))
    (kzBraidRep permRep κ c) (kzQuadC m c κ)

end Assembly

end QOU.Mass.KohnoAssembly
