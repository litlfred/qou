import QOU.Transcendental.MassTheory.KohnoWeighted.WPKzHeckeC
import QOU.Transcendental.MassTheory.KohnoWeighted
import QOU.Transcendental.MassTheory.KohnoAssembly
import QOU.Transcendental.MassTheory.KohnoAssembly.KzConjJimboComplexSigma
import QOU.Core.KohnoWeighted
import BraidKnotOctonion.BraidGroup
import BraidKnotOctonion.QuantumTrace

/-!
# `KohnoWeighted`, step 3 of 7: `WP_jimboRep`

Split from `QOU.Transcendental.MassTheory.KohnoWeighted` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 WP_jimboRep
-/


namespace QOU.Mass.KohnoWeighted

open QOU.Mass.KohnoAssembly QOU.IwahoriHecke.TensorEmbed
open QOU.SchurWeyl _root_.KZHolonomy QOU.Mass.BraidHeckeFactor QOU.MathlibExt.Braid
open Complex Set

section Main

variable {m : ℕ}


theorem WP_jimboRep (q : ℂ) (hq : q ≠ 0) (x : Hecke ℂ q q⁻¹ m) : WP (jimboEnd q hq m x) :=
  hecke_mem (jimboEnd q hq m) (wpSub (m + 1)) (fun j => by
    simp only [jimboEnd, AlgHom.comp_apply, AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe]
    rw [jimboRep_σ]; exact WP_strandBraid q q⁻¹ j) x


end Main
end QOU.Mass.KohnoWeighted
