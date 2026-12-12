import QOU.Transcendental.MassTheory.KohnoAssembly.JimboRepSigma
import QOU.MassTheory.KohnoComparison
import QOU.Core.KohnoAssembly
import QOU.Transcendental.MassTheory.KZHolonomy.Continuity
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy
import QOU.Transcendental.MassTheory.KZHolonomy.LocalMonodromy.HeckeOfKZSigma
import HeckeTemperleyLieb.BraidHeckeFactor
import BraidKnotOctonion.JMProjectorContinuity
import BraidKnotOctonion.TensorEmbedding
import BraidKnotOctonion.JimboActionKernel
import Mathlib.Analysis.Matrix
import Mathlib.Analysis.NormedSpace.Connected
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# `KohnoAssembly`, step 3 of 43: `jimboRep_eq_jimbo`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 jimboRep_eq_jimbo
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set
section JimboHecke
variable {K : Type*} [Field K]

/-- **`jimboRep` is the corpus's Jimbo action** `JimboActionKernel.jimbo` (`heckeActionN` read
through the balanced-presentation bridge): both send `σ_j` to `Ř_{j,j+1}`. -/
theorem jimboRep_eq_jimbo (q : K) (hq : q ≠ 0) (m : ℕ) :
    jimboRep q hq m = QOU.SchurWeyl.JimboActionKernel.jimbo q hq m :=
  Hecke.hom_ext _ _ _ _ fun j => by
    rw [jimboRep_σ, QOU.SchurWeyl.JimboActionKernel.jimbo_σ]

end JimboHecke


/-! ## The rigidity interface

Written by the gap-2/3 prover (PR #7738; posted as comment 6130311989 on PR #7673) and committed
here. Two families of Hecke representations over a preconnected parameter set, with continuous
generator matrices, conjugate on generators at one base point (which may be `q = 1`), are
conjugate at every generic parameter. -/

section Interface


open QOU.Mathlib (StandardYoungTableau)

open Hecke


variable {X : Type*} [TopologicalSpace X] {S : Set X} {q : X → ℂ} {n : ℕ}
  {m : Type*} [Fintype m] [DecidableEq m]


end Interface

end QOU.Mass.KohnoAssembly
