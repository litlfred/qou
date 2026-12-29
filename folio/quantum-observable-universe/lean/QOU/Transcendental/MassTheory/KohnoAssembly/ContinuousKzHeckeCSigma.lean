import QOU.Transcendental.MassTheory.KohnoAssembly.KzHeckeCSigma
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
# `KohnoAssembly`, step 39 of 43: `continuous_kzHeckeC_σ`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_kzHeckeC_σ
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

theorem continuous_kzHeckeC_σ (c : ℂ) (j : Fin m) :
    Continuous (fun κ => kzHeckeC m c κ (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j)) := by
  have hk := continuous_kzBraidRep_σ
    (A := Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)
    (permRep (R := ℂ) (k := m + 1)) c j
  have hc : Continuous (fun κ : ℂ => Complex.exp (2 * κ * (Real.pi * I) * c) •
      ((kzBraidRep permRep κ c (σ j) :
      (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) := by
    refine Continuous.fun_smul ?_ hk
    exact Complex.continuous_exp.comp
      (((continuous_const.mul continuous_id).mul continuous_const).mul continuous_const)
  simpa only [kzHeckeC_σ] using hc

end Assembly

end QOU.Mass.KohnoAssembly
