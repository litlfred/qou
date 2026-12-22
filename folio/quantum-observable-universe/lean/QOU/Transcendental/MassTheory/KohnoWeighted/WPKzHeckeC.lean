import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# `KohnoWeighted`, step 2 of 7: `WP_kzHeckeC`

Split from `QOU.Transcendental.MassTheory.KohnoWeighted` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 WP_kzHeckeC
-/


namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section Main

variable {m : ℕ}


theorem WP_kzHeckeC (c κ : ℂ) (x : Hecke ℂ (qC κ) (qC κ)⁻¹ m) : WP (kzEnd m c κ x) :=
  hecke_mem (kzEnd m c κ) (wpSub (m + 1)) (fun j => by
    simp only [kzEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    rw [kzHeckeC_σ, map_smul]
    exact (wpSub (m + 1)).smul_mem (WP_kzBraidRep κ c (σ j)) _) x


end Main
end QOU.Mass.KohnoWeighted
