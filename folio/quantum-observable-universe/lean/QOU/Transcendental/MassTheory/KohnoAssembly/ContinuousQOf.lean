import QOU.Transcendental.MassTheory.KohnoAssembly.QOfNeOne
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
# `KohnoAssembly`, step 12 of 43: `continuous_qOf`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_qOf
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoAssembly

open QOU.IwahoriHecke.TensorEmbed QOU.IwahoriHecke.RMatrix
open QOU.SchurWeyl QOU.SchurWeyl.JMProjector
open _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set
section Assembly
attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

theorem continuous_qOf : Continuous qOf :=
  Complex.continuous_exp.comp ((continuous_const.mul continuous_kappa).mul continuous_const)

variable {m : ℕ}


/-- The scalar `s = e^{2πiκc}` by which each KZ crossing is rescaled. -/
noncomputable def kzScale (c : ℂ) (t : ℝ) : ℂ := Complex.exp (2 * kappa t * (Real.pi * I) * c)

/-- **Hypothesis H1 (gap 1).** At coupling `κ(t)`, the first KZ generator on `m + 1` strands
(with `ρ = permRep`, i.e. on `V^{⊗(m+1)}`, `V = ℂ²`), rescaled by `e^{2πiκc}`, satisfies the
Hecke quadratic with `q = e^{2πiκ}`. Proved for `m = 1` (`kzTwoStrand_isHeckeQuad`); open for
`m ≥ 2`. This is exactly the shape of `KZTwoStrandHecke.kzTwoStrand_isHeckeQuad`. -/
def KZQuad (m : ℕ) (c : ℂ) (t : ℝ) : Prop :=
  ∀ hm : 0 < m, IsHeckeQuad (kzScale c t) (qOf t) (qOf t)⁻¹
    ((kzBraidRep (permRep (R := ℂ) (k := m + 1)) (kappa t) c (σ ⟨0, hm⟩) :
      (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
      Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)

/-- The KZ representation through `H_{m+1}(q)` along the segment (`σ_j ↦ e^{2πiκc} θ_κ(σ_j)`);
off the segment it is set to the Jimbo map, which plays no role. -/
noncomputable def kzHecke (c : ℂ) {L : ℝ} (H1 : ∀ t ∈ Icc (0 : ℝ) L, KZQuad m c t) (t : ℝ) :
    Hecke ℂ (qOf t) (qOf t)⁻¹ m →ₐ[ℂ] Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ :=
  if h : t ∈ Icc (0 : ℝ) L then
    heckeOfBraidRepOfZero (s := kzScale c t) (kzBraidRep permRep (kappa t) c) (H1 t h)
  else jimboRep (qOf t) (qOf_ne_zero t) m

end Assembly

end QOU.Mass.KohnoAssembly
