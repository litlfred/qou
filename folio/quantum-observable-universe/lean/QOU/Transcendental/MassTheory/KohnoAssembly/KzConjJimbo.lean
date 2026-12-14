import QOU.Transcendental.MassTheory.KohnoAssembly.KzHeckeZeroSigma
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
# `KohnoAssembly`, step 17 of 43: `kz_conj_jimbo`

Split from `QOU.Transcendental.MassTheory.KohnoAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kz_conj_jimbo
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

/-- **The assembled Kohno comparison on the real segment.** Fix `c ∈ ℂ` and `L ≥ 0`. Assume
only **H1**: along the couplings `κ(t) = t/(2πi)`, `t ∈ [0, L]`, the first KZ generator
satisfies the Hecke quadratic with `q = e^{t}` (gap 1). Then at every `t ∈ [0, L]` the KZ
representation of `H_{m+1}(e^t)` on `V^{⊗(m+1)}` is conjugate to the Jimbo representation by
an invertible matrix.

The Wedderburn continuity and the base point at `q = 1` (gaps 2 and 3) are not hypotheses:
they are discharged by `JMProjectorContinuity` and `permRep_adjSwap`. -/
theorem kz_conj_jimbo (c : ℂ) {L : ℝ} (H1 : ∀ t ∈ Icc (0 : ℝ) L, KZQuad m c t)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) L) :
    ∃ U : (Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ)ˣ, ∀ h,
      (U : Matrix (Fin (m + 1) → Fin 2) (Fin (m + 1) → Fin 2) ℂ) * kzHecke c H1 t h = jimboRep (qOf t) (qOf_ne_zero t) m h * U := by
  have hL : 0 ≤ L := ht.1.trans ht.2
  rcases eq_or_lt_of_le ht.1 with h0 | hpos
  · -- base point: the two maps are equal
    subst h0
    have he : kzHecke c H1 0 = jimboRep (qOf 0) (qOf_ne_zero 0) m :=
      Hecke.hom_ext _ _ _ _ (kzHecke_zero_σ c hL H1)
    exact ⟨1, fun h => by rw [he]; simp⟩
  have hLpos : 0 < L := hpos.trans_le ht.2
  have hposq : ∀ x ∈ Icc (0 : ℝ) L, ∃ s : ℝ, 0 < s ∧ qOf x = s :=
    fun x _ => ⟨Real.exp x, Real.exp_pos x, qOf_eq x⟩
  have hdense : Icc (0 : ℝ) L ⊆
      closure (Icc (0 : ℝ) L ∩ {x | GenericParameter.NotRootOfUnity (qOf x)}) := by
    have h1 : Ioc (0 : ℝ) L ⊆ Icc (0 : ℝ) L ∩ {x | GenericParameter.NotRootOfUnity (qOf x)} := by
      intro x hx
      exact (generic_of_pos (S := Icc (0 : ℝ) L) hposq
        ⟨Ioc_subset_Icc_self hx, qOf_ne_one (ne_of_gt hx.1)⟩)
    calc Icc (0 : ℝ) L = closure (Ioc 0 L) := (closure_Ioc hLpos.ne).symm
      _ ⊆ _ := closure_mono h1
  have hgen : GenericParameter.NotRootOfUnity (qOf t) := by
    have := generic_of_pos (S := Icc (0 : ℝ) L) hposq ⟨ht, qOf_ne_one (ne_of_gt hpos)⟩
    exact this.2
  exact conj_of_isPreconnected_hecke (n := m) isPreconnected_Icc continuous_qOf.continuousOn
    (fun x _ => qOf_ne_zero x) (sep_of_pos hposq) hdense
    (kzHecke c H1) (fun x => jimboRep (qOf x) (qOf_ne_zero x) m)
    (continuousOn_kzHecke_σ c H1) (fun j => (continuous_jimboRep_σ j).continuousOn)
    (fun _ => Nonempty.some inferInstance) (x₀ := 0) ⟨le_rfl, hL⟩ 1
    (fun j => by rw [kzHecke_zero_σ c hL H1]; simp) ht hgen

end Assembly

end QOU.Mass.KohnoAssembly
