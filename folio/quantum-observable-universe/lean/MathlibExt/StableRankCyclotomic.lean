import Mathlib.LinearAlgebra.Dimension.Localization
import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.AdjoinRoot
import Mathlib.FieldTheory.Minpoly.Field
import Mathlib.RingTheory.Localization.BaseChange

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The rank of a lattice with a fixed-point-free automorphism of prime order

Let `p` be a prime and `V` a finite-dimensional rational vector space with an endomorphism `c`
such that `1 + c + ⋯ + c ^ (p - 1) = 0`. Then `p - 1` divides `dim V`
(`Module.End.sub_one_dvd_finrank_of_geom_sum_eq_zero`), because `V` is a vector space over the
field of `p`-th roots of unity, of degree `p - 1`. The same holds for the rank of a lattice in
place of the dimension (`Module.End.sub_one_dvd_finrank_int_of_geom_sum_eq_zero`).
-/

open Polynomial

namespace Module.End

/-- If the `p`-th cyclotomic polynomial kills `c`, then `p - 1` divides the dimension. -/
theorem sub_one_dvd_finrank_of_geom_sum_eq_zero {p : ℕ} [hp : Fact p.Prime] {V : Type*}
    [AddCommGroup V] [Module ℚ V] (c : Module.End ℚ V)
    (hc : ∑ i ∈ Finset.range p, c ^ i = 0) : p - 1 ∣ finrank ℚ V := by
  haveI : Fact (Irreducible (cyclotomic p ℚ)) := ⟨cyclotomic.irreducible_rat hp.1.pos⟩
  have h0 : aeval c (cyclotomic p ℚ) = 0 := by
    rw [cyclotomic_prime, map_sum]; simpa using hc
  let f : AdjoinRoot (cyclotomic p ℚ) →ₐ[ℚ] Module.End ℚ V := 
    Ideal.Quotient.liftₐ _ (aeval c) fun a ha => by
      obtain ⟨b, rfl⟩ := Ideal.mem_span_singleton.1 ha
      rw [map_mul, h0, zero_mul]
  letI : Module (AdjoinRoot (cyclotomic p ℚ)) V := Module.compHom V f.toRingHom
  haveI : IsScalarTower ℚ (AdjoinRoot (cyclotomic p ℚ)) V := ⟨fun a b x => by
    change f (a • b) x = a • f b x
    rw [map_smul]; rfl⟩
  have h := finrank_mul_finrank ℚ (AdjoinRoot (cyclotomic p ℚ)) V
  have hd : finrank ℚ (AdjoinRoot (cyclotomic p ℚ)) = p - 1 := by
    rw [(AdjoinRoot.powerBasis (cyclotomic_ne_zero p ℚ)).finrank, AdjoinRoot.powerBasis_dim,
      natDegree_cyclotomic, Nat.totient_prime hp.1]
  exact ⟨_, by rw [← hd, h]⟩

/-- The rank of a finitely generated abelian group with an endomorphism killed by the `p`-th
cyclotomic polynomial is divisible by `p - 1`. -/
theorem sub_one_dvd_finrank_int_of_geom_sum_eq_zero {p : ℕ} [Fact p.Prime] {L : Type*}
    [AddCommGroup L] (c : Module.End ℤ L)
    (hc : ∑ i ∈ Finset.range p, c ^ i = 0) : p - 1 ∣ finrank ℤ L := by
  have h := sub_one_dvd_finrank_of_geom_sum_eq_zero (p := p)
    (Module.End.baseChangeHom ℤ ℚ L c) (by
      rw [← map_zero (Module.End.baseChangeHom ℤ ℚ L), ← hc, map_sum]; simp only [map_pow])
  have hr : finrank ℚ (TensorProduct ℤ ℚ L) = finrank ℤ (TensorProduct ℤ ℚ L) :=
    congrArg Cardinal.toNat (IsLocalization.rank_eq ℚ (nonZeroDivisors ℤ) le_rfl)
  rwa [hr, IsLocalizedModule.finrank_eq (nonZeroDivisors ℤ) (TensorProduct.mk ℤ ℚ L 1) le_rfl] at h

end Module.End
