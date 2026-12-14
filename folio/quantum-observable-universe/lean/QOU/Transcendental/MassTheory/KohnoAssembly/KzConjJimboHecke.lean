import QOU.Transcendental.MassTheory.KohnoAssembly.KzHeckeRepSigma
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
# `KohnoAssembly`, step 21 of 43: `kz_conj_jimbo_hecke`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_hecke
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

/-- **Kohno comparison, unconditional, for all real couplings `κ = t/(2πi)`, `t ≥ 0`.**
For every number of strands `m + 1`, every Casimir shift `c ∈ ℂ` and every `t ≥ 0`, the KZ
representation of `H_{m+1}(q)`, `q = e^t`, on `V^{⊗(m+1)}`, `V = ℂ²`, is conjugate to the Jimbo
representation by an invertible matrix. -/
theorem kz_conj_jimbo_hecke (c : ℂ) {t : ℝ} (ht : 0 ≤ t) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ h,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) * kzHeckeRep m c t h =
        jimboRep (qOf t) (qOf_ne_zero t) m h * U := by
  have H1 : ∀ s ∈ Icc (0 : ℝ) t, KZQuad m c s := fun s _ => kzQuad_holds m c s
  have hmem : t ∈ Icc (0 : ℝ) t := ⟨ht, le_rfl⟩
  have he : kzHecke c H1 t = kzHeckeRep m c t :=
    Hecke.hom_ext _ _ _ _ fun j => by rw [kzHecke_σ c H1 hmem, kzHeckeRep_σ]
  obtain ⟨U, hU⟩ := kz_conj_jimbo c H1 hmem
  exact ⟨U, fun h => by rw [← he]; exact hU h⟩

end Assembly

end QOU.Mass.KohnoAssembly
