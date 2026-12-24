import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.KzCommute
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirCoeff
import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.KzMapFin
import BraidKnotOctonion.StrandResidues

/-!
# The monodromy of the strands as a monodromy of braided residues

`strand_monodromy`: on `V^{⊗(n+1)}` the monodromy of the KZ equation is the monodromy of the braided residues `strandResidues`.

*Proof.* Both are the transport along the half-turn, followed by the exchange of two neighbouring factors. ∎

Archimedean step: T3 `strand_monodromy`
-/

set_option autoImplicit false

namespace KZHolonomy

open QOU.MathlibExt.Braid QOU.SchurWeyl QOU.SchurWeyl.QuantumGLRing QOU.Mass.KohnoAssemblyGL QOU.SchurWeyl.GhostStrands
open QOU.BraidsAndKnots.CasimirFlatness QOU.KZ.AssociatorLaws

attribute [local instance] matNNormedRing matNNormedAlgebra
attribute [local instance 50] finNormedRing finNormedAlgebra finCompleteSpace

variable {d n : ℕ}

theorem strand_monodromy (κ : ℂ) (j : Fin n) : ((strandResidues ℂ d n).monodromyRep κ (σ j) : Module.End ℂ (Tensor ℂ d (n + 1))) =
    endOf ℂ d (n + 1) (kzBraidRep permRepN κ 0 (σ j) : (MatN d n)ˣ) := by
  exact monodromyRep_map (endOf ℂ d (n + 1)).toAlgHom (Ω := kzResidue permRepN (0 : ℂ)) (P := permRepN) (kzResidue_fourT _ 0) (General.permResid_equivariant _ 0)
    (strandResidues ℂ d n) (fun a b => by
      change endOf ℂ d (n + 1) (permRepN _) - algebraMap ℂ _ 0 = endOf ℂ d (n + 1) (permRepN _ - algebraMap ℂ _ 0)
      rw [map_sub, map_zero, map_zero, map_zero]) (fun _ => rfl) κ j

end KZHolonomy
