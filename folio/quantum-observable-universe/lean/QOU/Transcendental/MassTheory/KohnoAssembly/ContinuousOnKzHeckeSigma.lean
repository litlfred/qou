import QOU.Transcendental.MassTheory.KohnoAssembly.KzHeckeSigma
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
# `KohnoAssembly`, step 14 of 43: `continuousOn_kzHecke_σ`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuousOn_kzHecke_σ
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

theorem continuousOn_kzHecke_σ (c : ℂ) {L : ℝ} (H1 : ∀ t ∈ Icc (0 : ℝ) L, KZQuad m c t)
    (j : Fin m) :
    ContinuousOn (fun t => kzHecke c H1 t (Hecke.σ ℂ (qOf t) (qOf t)⁻¹ m j)) (Icc 0 L) := by
  have hc : Continuous (fun t : ℝ => kzScale c t • ((kzBraidRep permRep (kappa t) c (σ j) :
      (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
        Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) := by
    have hk := (continuous_kzBraidRep_σ
      (A := Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)
      (permRep (R := ℂ) (k := m + 1)) c j).comp continuous_kappa
    refine Continuous.fun_smul ?_ hk
    exact Complex.continuous_exp.comp
      (((continuous_const.mul continuous_kappa).mul continuous_const).mul continuous_const)
  exact hc.continuousOn.congr fun t ht => kzHecke_σ c H1 ht j

end Assembly

end QOU.Mass.KohnoAssembly
