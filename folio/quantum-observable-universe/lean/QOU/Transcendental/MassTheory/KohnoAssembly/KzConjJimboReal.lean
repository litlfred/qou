import QOU.Transcendental.MassTheory.KohnoAssembly.KzHeckeRepConjOfInterval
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
# `KohnoAssembly`, step 31 of 43: `kz_conj_jimbo_real`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo_real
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

/-- **Kohno comparison at every real coupling `κ = t/(2πi)`, `t ∈ ℝ`** (every real `q = e^t > 0`):
the KZ representation of `H_{m+1}(q)` on `V^{⊗(m+1)}` is conjugate to Jimbo's. -/
theorem kz_conj_jimbo_real (c : ℂ) (t : ℝ) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ h,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) * kzHeckeRep m c t h =
        jimboRep (qOf t) (qOf_ne_zero t) m h * U := by
  rcases lt_trichotomy t 0 with hneg | h0 | hpos
  · refine kzHeckeRep_conj_of_interval (S := Icc t 0) c isPreconnected_Icc ⟨hneg.le, le_rfl⟩ ?_
      ⟨le_rfl, hneg.le⟩ hneg.ne
    calc Icc t 0 = closure (Ico t 0) := (closure_Ico hneg.ne).symm
      _ ⊆ _ := closure_mono fun x (hx : x ∈ Ico t 0) =>
        (⟨Ico_subset_Icc_self hx, hx.2.ne⟩ : x ∈ Icc t 0 ∩ {x | x ≠ 0})
  · subst h0
    have he : kzHeckeRep m c 0 = jimboRep (qOf 0) (qOf_ne_zero 0) m :=
      Hecke.hom_ext _ _ _ _ (kzHeckeRep_zero_σ c)
    exact ⟨1, fun h => by rw [he]; simp⟩
  · refine kzHeckeRep_conj_of_interval (S := Icc 0 t) c isPreconnected_Icc ⟨le_rfl, hpos.le⟩ ?_
      ⟨hpos.le, le_rfl⟩ hpos.ne'
    calc Icc 0 t = closure (Ioc 0 t) := (closure_Ioc hpos.ne).symm
      _ ⊆ _ := closure_mono fun x (hx : x ∈ Ioc 0 t) =>
        (⟨Ioc_subset_Icc_self hx, hx.1.ne'⟩ : x ∈ Icc 0 t ∩ {x | x ≠ 0})

end Assembly

end QOU.Mass.KohnoAssembly
