import QOU.Transcendental.MassTheory.BlochRigidity.Instance.BlochSymmetricBlochD

/-!
# The rigidity instance for the Bloch–Wigner function

`FiveTermProof.blochD` is continuous on `ℂ ∖ {0,1}`, has the two Bloch–Wigner symmetries, satisfies
the five-term relation and is positive at `i`. By `eq_mul_of_fiveTerm` it therefore spans the
solution space, which is the content of `BlochSuslinRigidity`.

The earlier steps of this file are a chain of modules under `Instance/`, one
archimedean step each (issue #12834).

Archimedean step: T3 blochD_I_pos
-/

open Complex
namespace QOU.Archimedean.FiveTermProof
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

theorem blochD_I_pos : 0 < blochD I := by
  rw [blochD_eq_lob (by simp)]
  exact QOU.Archimedean.BlochWignerPositive.blochWigner_lob_pos (by simp)

end QOU.Archimedean.FiveTermProof

namespace QOU.Archimedean
open _root_.DilogReflection _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint _root_.ClausenFunctionMathlibFiller

/-- **Bloch–Suslin rigidity for `D`, proved.** -/
instance blochSuslinRigidity_blochD : BlochSuslinRigidity FiveTermProof.blochD :=
  ⟨fun _ hφc hφs hφ5 => BlochRigidity.eq_mul_of_fiveTerm FiveTermProof.continuousOn_blochD
    FiveTermProof.blochSymmetric_blochD blochWignerFiveTerm_blochD.five_term I_ne_zero
    (by intro h; have := congrArg Complex.im h; simp at this)
    FiveTermProof.blochD_I_pos.ne' hφc hφs hφ5⟩

end QOU.Archimedean
