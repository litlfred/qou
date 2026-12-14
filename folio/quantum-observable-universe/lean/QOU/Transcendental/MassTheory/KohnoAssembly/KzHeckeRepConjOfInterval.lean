import QOU.Transcendental.MassTheory.KohnoAssembly.KzHeckeRepZeroSigma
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
# `KohnoAssembly`, step 30 of 43: `kzHeckeRep_conj_of_interval`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kzHeckeRep_conj_of_interval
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

/-- Rigidity on a closed interval `S` through the base point `0`, given that the points with
`t ≠ 0` are dense in `S`. -/
theorem kzHeckeRep_conj_of_interval (c : ℂ) {S : Set ℝ} (hS : IsPreconnected S) (h0 : (0 : ℝ) ∈ S)
    (hdense0 : S ⊆ closure (S ∩ {x | x ≠ 0})) {t : ℝ} (ht : t ∈ S) (ht0 : t ≠ 0) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ h,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) * kzHeckeRep m c t h =
        jimboRep (qOf t) (qOf_ne_zero t) m h * U := by
  have hposq : ∀ x ∈ S, ∃ s : ℝ, 0 < s ∧ qOf x = s :=
    fun x _ => ⟨Real.exp x, Real.exp_pos x, qOf_eq x⟩
  have hdense : S ⊆ closure (S ∩ {x | GenericParameter.NotRootOfUnity (qOf x)}) := by
    refine hdense0.trans (closure_mono fun x hx => ?_)
    exact generic_of_pos (S := S) hposq ⟨hx.1, qOf_ne_one hx.2⟩
  have hgen : GenericParameter.NotRootOfUnity (qOf t) :=
    (generic_of_pos (S := S) hposq ⟨ht, qOf_ne_one ht0⟩).2
  exact conj_of_isPreconnected_hecke (n := m) hS continuous_qOf.continuousOn
    (fun x _ => qOf_ne_zero x) (sep_of_pos hposq) hdense
    (kzHeckeRep m c) (fun x => jimboRep (qOf x) (qOf_ne_zero x) m)
    (fun j => (continuous_kzHeckeRep_σ c j).continuousOn)
    (fun j => (continuous_jimboRep_σ j).continuousOn)
    (fun _ => Nonempty.some inferInstance) (x₀ := 0) h0 1
    (fun j => by rw [kzHeckeRep_zero_σ c j]; simp) ht hgen

end Assembly

end QOU.Mass.KohnoAssembly
