import MathlibExt.FormalIntertwine
import Mathlib.RingTheory.PowerSeries.Inverse

/-!
# Coefficients of operators over power series

`cf n T` is the coefficient of `Xⁿ` of an operator `T` on `k⟦X⟧^ι`.

Base ring: any commutative ring `k`.
-/

set_option autoImplicit false

namespace GenericSolution

open PowerSeries

variable {ι k : Type*} [Fintype ι] [DecidableEq ι] [CommRing k]

/-- The coefficient of `Xⁿ`. -/
noncomputable def cf (n : ℕ) (T : Module.End k⟦X⟧ (ι → k⟦X⟧)) : Module.End k (ι → k) := ofEnt fun a b => coeff n (ent T a b)

theorem ent_cf (n : ℕ) (T : Module.End k⟦X⟧ (ι → k⟦X⟧)) (a b : ι) : ent (cf n T) a b = coeff n (ent T a b) := ent_ofEnt _ a b

theorem cf_zero (T : Module.End k⟦X⟧ (ι → k⟦X⟧)) : cf 0 T = mapEnd (constantCoeff (R := k)) T := ext_ent fun a b => by
  rw [ent_cf, ent_mapEnd, coeff_zero_eq_constantCoeff_apply]

theorem cf_expand (n : ℕ) (c : ℕ → Module.End k (ι → k)) : cf n (expand c) = c n := ext_ent fun a b => by rw [ent_cf, ent_expand, coeff_mk]

omit [Fintype ι] in
theorem ent_add (S T : Module.End k (ι → k)) (a b : ι) : ent (S + T) a b = ent S a b + ent T a b := rfl

theorem cf_one_mul (S T : Module.End k⟦X⟧ (ι → k⟦X⟧)) : cf 1 (S * T) = cf 0 S * cf 1 T + cf 1 S * cf 0 T := ext_ent fun a b => by
  rw [ent_cf, ent_mul, map_sum, ent_add, ent_mul, ent_mul, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun c _ => ?_
  rw [coeff_mul, Finset.Nat.antidiagonal_succ, Finset.sum_cons, Finset.Nat.antidiagonal_zero, ent_cf, ent_cf, ent_cf, ent_cf]
  simp

theorem mapEnd_C_mul (c : Module.End k (ι → k)) (A : ℕ → Module.End k (ι → k)) : mapEnd (algebraMap k k⟦X⟧) c * expand A = expand fun n => c * A n :=
  ext_ent fun a b => PowerSeries.ext fun n => by
    rw [ent_mul, ent_expand, coeff_mk, ent_mul, map_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [ent_mapEnd, ent_expand, PowerSeries.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, coeff_C_mul, coeff_mk]

theorem expand_mul_C (c : Module.End k (ι → k)) (A : ℕ → Module.End k (ι → k)) : expand A * mapEnd (algebraMap k k⟦X⟧) c = expand fun n => A n * c :=
  ext_ent fun a b => PowerSeries.ext fun n => by
    rw [ent_mul, ent_expand, coeff_mk, ent_mul, map_sum]
    refine Finset.sum_congr rfl fun d _ => ?_
    rw [ent_mapEnd, ent_expand, PowerSeries.algebraMap_apply, Algebra.algebraMap_self, RingHom.id_apply, coeff_mul_C, coeff_mk]

/-- An intertwiner of two operators whose fourth powers are `1` modulo `X` intertwines the coefficients of `X` of these powers. -/
theorem cf_one_intertwine {Y A B : Module.End k⟦X⟧ (ι → k⟦X⟧)} (h : Y * A = B * Y) (hA : cf 0 A = 1) (hB : cf 0 B = 1) :
    mapEnd (constantCoeff (R := k)) Y * cf 1 A = cf 1 B * mapEnd (constantCoeff (R := k)) Y := by
  have h1 := congrArg (cf 1) h
  rw [cf_one_mul, cf_one_mul, hA, hB, mul_one, one_mul, add_comm] at h1
  rw [← cf_zero]
  exact add_left_cancel h1

end GenericSolution
