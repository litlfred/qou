import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.IsFundSolCommute
import MathlibExt.KZHolonomy.BlockStrands

/-!
# The monodromy of one block commutes with the collision residue

Archimedean step: T3 `commute_inner`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set General QOU.MathlibExt.Braid

variable {m k : ℕ} {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]
  {ρ : Equiv.Perm (Fin (m + 1) × Fin (k + 1)) →* A}
  {Ω : Fin (m + 1) × Fin (k + 1) → Fin (m + 1) × Fin (k + 1) → A}

/-- The KZ monodromy of the strands of one block commutes with the residue of the collision of the
strands in their blocks. -/
theorem commute_inner [CompleteSpace A] (hΩ : General.PairFourT Ω) (hρ : General.Equivariant ρ Ω) (κ : ℂ)
    (a : Fin (m + 1)) (i : Fin k) :
    Commute (General.clusterSum Prod.fst Ω)
      (kzBraidRepOf (innerRes_fourT hΩ a) κ (innerRes_equivariant hρ a) (σ i) : A) := by
  rw [kzBraidRepOf_σ]
  refine Commute.mul_right (General.commute_clusterSum_perm hρ (π := innerHom a (adjSwap i))
    fun x y => by simp only [innerHom_apply]).symm
    (IsFundSol.commute (continuousOn_genCoeffOf (innerRes_fourT hΩ a) κ i)
      (genFundOf_spec (innerRes_fourT hΩ a) κ i) (fun t _ => ?_) 1 ⟨zero_le_one, le_rfl⟩)
  rw [kzFormOf_apply]
  refine (Commute.sum_right _ _ _ fun s _ => Commute.sum_right _ _ _ fun u _ => ?_).smul_right κ
  by_cases h : s = u
  · subst h; simp [dlogPair]
  · exact (General.commute_clusterSum_of_same (b := Prod.fst) (s := (a, s)) (t := (a, u)) hΩ rfl
      (by simp [h])).symm.smul_right _

end KZHolonomy.Cabling
