import QOU.Transcendental.MassTheory.KohnoWeighted.WPJimboRep
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# `KohnoWeighted`, step 4 of 7: `trace_res_kz_eq_jimbo`

Split from `QOU.Transcendental.MassTheory.KohnoWeighted` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 trace_res_kz_eq_jimbo
-/


namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section Main

variable {m : ℕ}


/-- **On each weight space the KZ and Jimbo representations have the same trace**, at every
complex coupling with `q` not a root of unity. -/
theorem trace_res_kz_eq_jimbo (c κ : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) (k : ℕ)
    (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) :
    LinearMap.trace ℂ _ (res k (kzEnd m c κ x)) =
      LinearMap.trace ℂ _ (res k (jimboEnd (qC κ) (qC_ne_zero κ) m x)) := by
  obtain ⟨U, hU⟩ := conj_of_eq_at_zero (n := m) (M := Wt (m + 1) k)
    (fun κ => resHom k (kzEnd m c κ) (WP_kzHeckeC c κ))
    (fun κ => resHom k (jimboEnd (qC κ) (qC_ne_zero κ) m) (WP_jimboRep _ _))
    (fun j v => by
      simp only [resHom_apply, kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
      exact continuous_res_apply k (continuous_kzHeckeC_σ c j) v)
    (fun j v => by
      simp only [resHom_apply, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
      exact continuous_res_apply k (continuous_jimboRepC_σ j) v)
    (fun j => by simp only [resHom_apply, kzEnd, jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, kzHeckeC_zero_σ c j]) hκ
  exact trace_eq_of_conj U (hU x)


end Main
end QOU.Mass.KohnoWeighted
