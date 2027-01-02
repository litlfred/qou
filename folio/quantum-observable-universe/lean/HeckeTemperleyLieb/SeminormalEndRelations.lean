import HeckeTemperleyLieb.SeminormalEnd

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `QOU.SchurWeyl.SeminormalEndRelations` — the Hecke relations for `genEnd`

`SeminormalEnd.genEnd q k` is Hoefsmit's seminormal generator `σ_k` as an endomorphism of
`SYT μ → K`. This file proves that these endomorphisms satisfy the defining relations of the
Iwahori–Hecke algebra:

* **quadratic** `σ_k² = (q − q⁻¹)·σ_k + 1` (`genEnd_quadratic_of_isUnit`);
* **far commutation** `σ_k σ_l = σ_l σ_k` for `|k − l| ≥ 2` (`genEnd_far_comm`);
* **braid** `σ_k σ_{k+1} σ_k = σ_{k+1} σ_k σ_{k+1}` (`genEnd_braid_of_isUnit`).

The relations are statements about composites of endomorphisms. Their entries are the entries of
the products of the coordinate tables `SeminormalRep.genMat`, where the relations are proved
(`genMat_quadratic_of_isUnit`, `genMat_far_comm`, `genMat_braid_of_isUnit`); `act_act` is the one
computation that links the two: applying `A` after `B` is applying the table `j ↦ Σ A·B`.

Ring: any commutative ring, with `q` a unit and `GenericUnits q` (over a field: `q ≠ 0` and `q`
not a root of unity, by `isUnit_iff_ne_zero` and `notRootOfUnity_iff_genericUnits`).

Ref: [hoefsmit1974].
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open TableauCells Seminormal SeminormalRep

namespace SeminormalEnd

variable {μ : YoungDiagram} {K : Type*} [CommRing K] (q : K)

section Act

variable {ι : Type*} [Fintype ι]

/-- A table `A` acting on coordinate vectors. -/
def act (A : ι → ι → K) (v : ι → K) : ι → K := fun i => ∑ j, A i j * v j

/-- **Composition is the product of tables.** -/
theorem act_act (A B : ι → ι → K) (v : ι → K) :
    act A (act B v) = act (fun i k => ∑ j, A i j * B j k) v := by
  funext i
  simp only [act, Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

theorem genEnd_eq_act (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card)
    (v : StandardYoungTableau μ → K) :
    genEnd q k hk hkn v = act (genMat q k hk hkn) v := rfl

end Act

/-- **The quadratic relation** `σ_k² = (q − q⁻¹)·σ_k + 1` on `SYT μ → K`. -/
theorem genEnd_quadratic_of_isUnit (hq0 : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) :
    genEnd q k hk hkn * genEnd q k hk hkn
      = (q - Ring.inverse q) • genEnd q k hk hkn + 1 := by
  have h := genMat_quadratic_of_isUnit q hq0 hq2 k hk hkn
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [Module.End.mul_apply, genEnd_eq_act, genEnd_eq_act, act_act]
  have hrow : ∀ j, (∑ l, genMat q k hk hkn i l * genMat q k hk hkn l j)
      = (q - Ring.inverse q) * genMat q k hk hkn i j + (if i = j then 1 else 0) := by
    intro j
    exact congrFun (congrFun h i) j
  simp only [act, hrow, add_mul, Finset.sum_add_distrib, LinearMap.add_apply,
    LinearMap.smul_apply, Module.End.one_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    genEnd_apply, mul_assoc, ← Finset.mul_sum, ite_mul, one_mul, zero_mul,
    Finset.sum_ite_eq, Finset.mem_univ, if_true]
  rfl

/-- **Far commutation** `σ_k σ_l = σ_l σ_k` for `|k − l| ≥ 2`. -/
theorem genEnd_far_comm {k l : ℕ} (hk : 1 ≤ k) (hl : 1 ≤ l)
    (hkn : k + 1 ≤ μ.cells.card) (hln : l + 1 ≤ μ.cells.card)
    (hfar : k + 1 < l ∨ l + 1 < k) :
    genEnd q k hk hkn * genEnd q l hl hln = genEnd q l hl hln * genEnd q k hk hkn := by
  have h := genMat_far_comm q hk hl hkn hln hfar
  refine LinearMap.ext fun v => ?_
  rw [Module.End.mul_apply, Module.End.mul_apply, genEnd_eq_act, genEnd_eq_act, act_act,
    genEnd_eq_act, genEnd_eq_act, act_act]
  exact congrArg (fun M => act M v) h

/-- **The braid relation** `σ_k σ_{k+1} σ_k = σ_{k+1} σ_k σ_{k+1}`. -/
theorem genEnd_braid_of_isUnit (hq0 : IsUnit q) (hq2 : GenericParameter.GenericUnits q)
    (k : ℕ) (hk : 1 ≤ k) (hkn : k + 1 ≤ μ.cells.card) (hl : 1 ≤ k + 1)
    (hln : k + 1 + 1 ≤ μ.cells.card) :
    genEnd q k hk hkn * genEnd q (k + 1) hl hln * genEnd q k hk hkn
      = genEnd q (k + 1) hl hln * genEnd q k hk hkn * genEnd q (k + 1) hl hln := by
  have h := genMat_braid_of_isUnit q hq0 hq2 k hk hkn hl hln
  rw [mul_assoc, mul_assoc] at h
  refine LinearMap.ext fun v => ?_
  simp only [Module.End.mul_apply, genEnd_eq_act, act_act]
  exact congrArg (fun M => act M v) h

end SeminormalEnd

end QOU.SchurWeyl
