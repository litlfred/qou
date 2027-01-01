import HeckeTemperleyLieb.MarkovMoveInvariance
import QOU.BraidsAndKnots.LinkCarrierLibraryBridge

/-!
# The Markov moves do not depend on the presentation of the braid group

`libraryEquiv m : Braid m ≃* BraidGroup m`, `σᵢ ↦ σᵢ`, commutes with adding a strand
(`libraryEquiv_stab`). Hence the bijection `anyBraidEquiv` between braids on all numbers of strands
carries the Markov moves of `LinkCarrier` onto those of `MarkovMoveInvariance`
(`markovStep_iff`); the two files read the moves in opposite directions.
-/

set_option autoImplicit false

namespace QOU.LinkCarrier

open QOU.MathlibExt.Braid (BraidGroup)
open QOU.MathlibExt

/-- Adding a strand commutes with `libraryEquiv`. -/
theorem libraryEquiv_stab (m : ℕ) (b : Braid m) :
    libraryEquiv (m + 1) (stab m b) = MarkovMoveInvariance.incl m (libraryEquiv m b) :=
  DFunLike.congr_fun (f := (libraryEquiv (m + 1)).toMonoidHom.comp (stab m))
    (g := (MarkovMoveInvariance.incl m).comp (libraryEquiv m).toMonoidHom) (hom_ext fun i => by
      change libraryEquiv (m + 1) (stab m (σ i)) =
        MarkovMoveInvariance.incl m (libraryEquiv m (σ i))
      rw [stab_σ, libraryEquiv_σ, libraryEquiv_σ, MarkovMoveInvariance.incl_σ]) b

/-- Braids on all numbers of strands: the two presentations correspond. -/
def anyBraidEquiv : AnyBraid ≃ Σ n, BraidGroup n :=
  Equiv.sigmaCongrRight fun m => (libraryEquiv m).toEquiv

theorem anyBraidEquiv_symm (m : ℕ) (b : Braid m) :
    anyBraidEquiv.symm ⟨m, libraryEquiv m b⟩ = ⟨m, b⟩ :=
  anyBraidEquiv.symm_apply_apply ⟨m, b⟩

/-- `libraryEquiv` carries the Markov moves of one presentation onto those of the other. -/
theorem markovStep_iff (a b : AnyBraid) :
    MarkovStep a b ↔ MarkovMoveInvariance.MarkovStep (anyBraidEquiv b) (anyBraidEquiv a) := by
  constructor
  · rintro (⟨m, g, b⟩ | ⟨m, b⟩ | ⟨m, b⟩)
    · have := MarkovMoveInvariance.MarkovStep.conj m (libraryEquiv m b) (libraryEquiv m g)
      rwa [← map_inv, ← map_mul, ← map_mul] at this
    · have := MarkovMoveInvariance.MarkovStep.stab m (libraryEquiv m b)
      rwa [← libraryEquiv_stab, ← libraryEquiv_σ, ← map_mul] at this
    · have := MarkovMoveInvariance.MarkovStep.stabInv m (libraryEquiv m b)
      rwa [← libraryEquiv_stab, ← libraryEquiv_σ, ← map_inv, ← map_mul] at this
  · generalize hx : anyBraidEquiv a = x
    generalize hy : anyBraidEquiv b = y
    obtain rfl := (Equiv.eq_symm_apply _).2 hx
    obtain rfl := (Equiv.eq_symm_apply _).2 hy
    rintro (⟨m, β, γ⟩ | ⟨m, β⟩ | ⟨m, β⟩) <;> clear hx hy <;>
      obtain ⟨b, rfl⟩ := (libraryEquiv m).surjective β
    · obtain ⟨g, rfl⟩ := (libraryEquiv m).surjective γ
      rw [← map_inv, ← map_mul, ← map_mul, anyBraidEquiv_symm, anyBraidEquiv_symm]
      exact MarkovStep.conj m g b
    · rw [← libraryEquiv_stab, ← libraryEquiv_σ, ← map_mul, anyBraidEquiv_symm, anyBraidEquiv_symm]
      exact MarkovStep.stabPos m b
    · rw [← libraryEquiv_stab, ← libraryEquiv_σ, ← map_inv, ← map_mul, anyBraidEquiv_symm, anyBraidEquiv_symm]
      exact MarkovStep.stabNeg m b

end QOU.LinkCarrier
