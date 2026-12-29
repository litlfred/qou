import QOU.Confinement.RankGroupLieCompactSU
import Mathlib.NumberTheory.Cyclotomic.Gal
import Mathlib.NumberTheory.Cyclotomic.PrimitiveRoots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The rational compact `SU(3)`

`K = ℚ`, `L = ℚ(i) = CyclotomicField 4 ℚ`, `ω = i` (a primitive fourth root of unity), `σ` complex
conjugation (the automorphism `i ↦ i³ = −i`), `V = L³`. Then `RankGroupLieCompactSU` gives
`rank 𝔰𝔲(3) = 2` (`rank_su3`) and T4 for the compact `SU(3)` over `ℚ`
(`rankGroupEqRankLie_su3`).

Tier: proved.
-/

open Module LieAlgebra Polynomial

namespace QOU.Atomicity.RankGroupLieCompactSU3

open QOU.Atomicity.RankGroupLieCompactSU

/-- `ℚ(i)`. -/
abbrev Qi : Type := CyclotomicField 4 ℚ

/-- `i`, a primitive fourth root of unity. -/
noncomputable abbrev ii : Qi := IsCyclotomicExtension.zeta 4 ℚ Qi

theorem ii_spec : IsPrimitiveRoot ii 4 := IsCyclotomicExtension.zeta_spec 4 ℚ Qi

theorem ii_sq : ii ^ 2 = -1 :=
  IsPrimitiveRoot.eq_neg_one_of_two_right (ii_spec.pow (by norm_num) (by norm_num))

theorem irr : Irreducible (cyclotomic 4 ℚ) := cyclotomic.irreducible_rat (by norm_num)

/-- Complex conjugation on `ℚ(i)`. -/
noncomputable def conj : Qi ≃ₐ[ℚ] Qi := (IsCyclotomicExtension.autEquivPow Qi irr).symm (-1)

theorem conj_ii : conj ii = -ii := by
  have h := ii_spec.autToPow_spec ℚ conj
  have h2 : (ii_spec.autToPow ℚ conj : ZMod 4) = -1 := by
    have := (IsCyclotomicExtension.autEquivPow Qi irr).apply_symm_apply (-1)
    exact congrArg Units.val this
  rw [← h, h2]
  have : ((-1 : ZMod 4)).val = 3 := rfl
  rw [this, pow_succ, ii_sq, neg_one_mul]

theorem conj_conj (z : Qi) : conj (conj z) = z := by
  have : conj * conj = 1 := by
    apply (IsCyclotomicExtension.autEquivPow Qi irr).injective
    rw [map_mul, conj, MulEquiv.apply_symm_apply, map_one]
    rfl
  exact congrArg (fun f : Qi ≃ₐ[ℚ] Qi => f z) this

theorem span (z : Qi) : ∃ p q : ℚ, z = algebraMap ℚ Qi p + algebraMap ℚ Qi q * ii := by
  let pb := ii_spec.powerBasis ℚ
  have hdim : pb.dim = 2 := by
    rw [← pb.finrank, IsCyclotomicExtension.finrank Qi irr]; rfl
  let b2 := pb.basis.reindex (finCongr hdim)
  have hb : ∀ k : Fin 2, b2 k = ii ^ (k : ℕ) := by
    intro k
    simp only [b2, Basis.reindex_apply]
    rw [PowerBasis.basis_eq_pow]
    simp [pb, IsPrimitiveRoot.powerBasis_gen]
  refine ⟨b2.repr z 0, b2.repr z 1, ?_⟩
  conv_lhs => rw [← b2.sum_repr z]
  rw [Fin.sum_univ_two, hb, hb, Algebra.smul_def, Algebra.smul_def]
  simp

theorem ii_ne_zero : ii ≠ 0 := ii_spec.ne_zero (by norm_num)

/-- The standard basis of `ℚ(i)³`. -/
noncomputable abbrev b3 : Basis (Fin 3) Qi (Fin 3 → Qi) := Pi.basisFun Qi (Fin 3)

instance : Module.Free ℚ (su conj b3) := Module.Free.of_divisionRing ℚ _

/-- **`rank 𝔰𝔲(3) = 2`** for the compact form over `ℚ`. -/
theorem rank_su3 : rank ℚ (su conj b3) = 2 := by
  rw [rank_su conj b3 conj_conj ii conj_ii span ii_ne_zero two_ne_zero, Module.finrank_fin_fun]

/-- **T4 for the rational compact `SU(3)`.** -/
theorem rankGroupEqRankLie_su3 :
    @RankGroupEqRankLie ℚ (su conj b3) (SU conj b3 conj_conj) _ _ _ _ _ _
      (suGroupRank conj b3 conj_conj ii) :=
  rankGroupEqRankLie_su conj b3 conj_conj ii conj_ii span ii_ne_zero two_ne_zero

end QOU.Atomicity.RankGroupLieCompactSU3
