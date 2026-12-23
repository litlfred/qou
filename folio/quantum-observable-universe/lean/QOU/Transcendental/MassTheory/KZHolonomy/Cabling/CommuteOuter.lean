import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolCommute
import MathlibExt.KZHolonomy.BlockStrands

/-!
# The block monodromy commutes with the collision residue

Archimedean step: T3 `commute_outer`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set General QOU.MathlibExt.Braid

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

/-- The KZ monodromy of the block residues commutes with the residue of the collision of the strands in
their blocks. -/
theorem commute_outer [CompleteSpace A] (hΩ : General.PairFourT Ω) (hρ : General.Equivariant ρ Ω) (κ : ℂ)
    (j : Fin m) :
    Commute (General.clusterSum Prod.fst Ω)
      (kzBraidRepOf (General.blockSum_fourT hΩ) κ (General.blockSum_equivariant hρ) (σ j) : A) := by
  rw [kzBraidRepOf_σ]
  refine Commute.mul_right (General.commute_clusterSum_perm hρ (π := General.blockPerm (adjSwap j))
    fun x y => (adjSwap j).injective.eq_iff).symm
    (IsFundSol.commute (continuousOn_genCoeffOf (General.blockSum_fourT hΩ) κ j)
      (genFundOf_spec (General.blockSum_fourT hΩ) κ j) (fun t _ => ?_) 1 ⟨zero_le_one, le_rfl⟩)
  rw [kzFormOf_apply]
  refine (Commute.sum_right _ _ _ fun P _ => Commute.sum_right _ _ _ fun Q _ => ?_).smul_right κ
  by_cases h : P = Q
  · subst h; simp [dlogPair]
  · exact (General.commute_clusterSum_blockSum hΩ h).smul_right _

end KZHolonomy.Cabling
