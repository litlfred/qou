import QOU.Transcendental.MassTheory.KohnoAssembly.ContinuousJimboRepCSigma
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
# `KohnoAssembly`, step 41 of 43: `kzHeckeC_zero_σ`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzHeckeC_zero_σ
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

theorem kzHeckeC_zero_σ (c : ℂ) (j : Fin m) :
    kzHeckeC m c 0 (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ m j) =
      jimboRep (qC 0) (qC_ne_zero 0) m (Hecke.σ ℂ (qC 0) (qC 0)⁻¹ m j) := by
  rw [kzHeckeC_σ, jimboRep_σ]
  have hs : Complex.exp (2 * (0 : ℂ) * (Real.pi * I) * c) = 1 := by simp
  rw [hs, one_smul, kzBraidRep_zero_σ, permRep_adjSwap, qC_zero, inv_one]

end Assembly

end QOU.Mass.KohnoAssembly
