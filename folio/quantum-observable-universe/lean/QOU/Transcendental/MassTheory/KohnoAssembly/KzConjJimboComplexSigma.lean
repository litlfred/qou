import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplex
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
# `KohnoAssembly`, step 43 of 43: `kz_conj_jimbo_complex_σ`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_complex_σ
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

/-- **Generator form at a complex coupling.** If `q = e^{2πiκ}` is not a root of unity, one
invertible `U` satisfies `U · (e^{2πiκc} θ_κ(σ_j)) = Ř_{j,j+1}(q) · U` for every `j`. -/
theorem kz_conj_jimbo_complex_σ (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ j : Fin m,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) *
        (Complex.exp (2 * κ * (Real.pi * I) * c) • ((kzBraidRep permRep κ c (σ j) :
          (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ) :
          Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)) =
        strandBraid (qC κ) (qC κ)⁻¹ j * U := by
  obtain ⟨U, hU⟩ := kz_conj_jimbo_complex (m := m) c κ hκ
  refine ⟨U, fun j => ?_⟩
  have := hU (Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m j)
  rwa [kzHeckeC_σ, jimboRep_σ] at this

end Assembly



end QOU.Mass.KohnoAssembly
