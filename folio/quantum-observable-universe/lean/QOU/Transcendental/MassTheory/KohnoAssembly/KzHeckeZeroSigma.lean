import QOU.Transcendental.MassTheory.KohnoAssembly.ContinuousJimboRepSigma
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
# `KohnoAssembly`, step 16 of 43: `kzHecke_zero_σ`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzHecke_zero_σ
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

/-- **The base point.** At `t = 0` (coupling `0`, `q = 1`) the KZ and Jimbo maps agree on the
generators: both send `σ_j` to the permutation matrix of `(j, j+1)`. -/
theorem kzHecke_zero_σ (c : ℂ) {L : ℝ} (hL : 0 ≤ L) (H1 : ∀ t ∈ Icc (0 : ℝ) L, KZQuad m c t)
    (j : Fin m) :
    kzHecke c H1 0 (Hecke.σ ℂ (qOf 0) (qOf 0)⁻¹ m j) =
      jimboRep (qOf 0) (qOf_ne_zero 0) m (Hecke.σ ℂ (qOf 0) (qOf 0)⁻¹ m j) := by
  rw [kzHecke_σ c H1 ⟨le_rfl, hL⟩, jimboRep_σ]
  have hs : kzScale c 0 = 1 := by simp [kzScale, kappa_zero]
  rw [hs, one_smul, kappa_zero, kzBraidRep_zero_σ, permRep_adjSwap, qOf_zero, inv_one]

end Assembly

end QOU.Mass.KohnoAssembly
