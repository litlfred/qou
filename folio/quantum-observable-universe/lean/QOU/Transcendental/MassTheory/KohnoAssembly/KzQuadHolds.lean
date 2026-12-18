import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboSigma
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
# `KohnoAssembly`, step 19 of 43: `kzQuad_holds`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzQuad_holds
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

/-- **H1 holds unconditionally.** -/
theorem kzQuad_holds (m : ℕ) (c : ℂ) (t : ℝ) : KZQuad m c t := by
  intro hm
  cases m with
  | zero => exact absurd hm (lt_irrefl 0)
  | succ k =>
      exact LocalMonodromy.kzBraidRep_sigma_isHeckeQuad (permRep (R := ℂ) (k := k + 2)) (kappa t) c 0

/-- The KZ representation through `H_{m+1}(q)`, `q = e^{2πiκ(t)}`, for every `t`:
`σ_j ↦ e^{2πiκc} θ_κ(σ_j)`. -/
noncomputable def kzHeckeRep (m : ℕ) (c : ℂ) (t : ℝ) :
    Hecke ℂ (qOf t) (qOf t)⁻¹ m →ₐ[ℂ] Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ :=
  heckeOfBraidRepOfZero (s := kzScale c t) (kzBraidRep permRep (kappa t) c) (kzQuad_holds m c t)

end Assembly

end QOU.Mass.KohnoAssembly
