import QOU.EightfoldWay.UqSl3DrinfeldU
import Mathlib.LinearAlgebra.StdBasis

/-!
# Concrete instance of the `U_q(sl₃)` ribbon-twist hypotheses (candidate, scope (a), nothing wired)

Over any commutative ring `R`, the endomorphism ring `Module.End R (ι → R)` of the free module on a
finite index type carries the elementary units `e (i, j) = single i ∘ proj j` (`endUnits`), which is a
`RingUnits ι`.  Taking `ι = Fin 3`, `Fin 3 × Fin 3`, `Fin 3 × Fin 3 × Fin 3` gives the weight space
`W`, `W ⊗ W` and `W ⊗ W ⊗ W`.  The quantum partial trace over the second tensor factor with the
`K_{2ρ}` weights is built by summing weighted diagonal entries (`ptr2`); it is additive and
`R`-homogeneous and has the prescribed value on the pair units.  `concrete_ribbon_twist` and
`concrete_ribbon_twist_inv` are `ribbon_twist` and `ribbon_twist_inv` with no remaining hypothesis
beyond `t * ti = 1`.  No measured value enters.
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.UqSl3

open QOU.EightfoldWay

section concrete

variable (R : Type*) [CommRing R]

/-- Elementary units of `Module.End R (ι → R)`: `e (i, j) v = single i (v j)`. -/
def endUnits (ι : Type) [Fintype ι] [DecidableEq ι] : RingUnits ι (Module.End R (ι → R)) where
  e p := (LinearMap.single R (fun _ : ι => R) p.1) ∘ₗ (LinearMap.proj p.2)
  mul i j k l := by
    ext v m
    by_cases h : j = k <;> simp [h, Pi.single_apply]
  sum_diag := by
    ext v m
    simp [Pi.single_apply]

/-- `(id ⊗ tr_q)` over the second tensor factor: `X ↦ Σ_{a,a'} (Σ_b w_b X_{(a,b),(a',b)}) e_{aa'}`. -/
def ptr2 (w : Fin 3 → R) :
    PartialTrace (endUnits R (Fin 3 × Fin 3)) (endUnits R (Fin 3)) w where
  toFun X := ∑ a, ∑ a', (∑ b, w b * X (Pi.single (a', b) 1) (a, b)) • (endUnits R (Fin 3)).e (a, a')
  map_add x y := by
    simp [mul_add, Finset.sum_add_distrib, add_smul]
  map_smul c x := by
    simp [Finset.mul_sum, Finset.smul_sum, smul_smul, mul_left_comm]
  on_unit a b c a' := by
    simp only [endUnits, LinearMap.comp_apply, LinearMap.single_apply, LinearMap.proj_apply]
    simp [Pi.single_apply, Prod.ext_iff]
    by_cases h : b = c
    · subst h
      rw [Finset.sum_eq_single a (fun x _ hx => ?_) (by simp),
        Finset.sum_eq_single a' (fun y _ hy => ?_) (by simp),
        Finset.sum_eq_single b (fun z _ hz => ?_) (by simp)]
      · simp
      all_goals first
        | (rw [Finset.sum_eq_zero, zero_smul]
           intro z _
           simp_all [eq_comm])
        | simp_all [eq_comm]
    · simp only [h, if_false]
      refine Finset.sum_eq_zero fun x _ => Finset.sum_eq_zero fun y _ => ?_
      rw [Finset.sum_eq_zero, zero_smul]
      intro z _
      by_cases h1 : x = a ∧ z = b
      · by_cases h2 : a' = y ∧ c = z
        · exact absurd (h1.2.symm.trans h2.2.symm ▸ rfl) h
        · rw [if_pos h1, if_neg h2]
      · rw [if_neg h1]

/-- The two ribbon twists on the concrete instance: no hypothesis beyond `t * ti = 1`. -/
theorem concrete_ribbon_twist (t ti : R) (ht : t * ti = 1) :
    (ptr2 R (rhoWeights (t ^ 3) (ti ^ 3))).toFun (braid (endUnits R (Fin 3 × Fin 3)) t ti)
      = (t ^ 8) • (1 : Module.End R (Fin 3 → R)) :=
  ribbon_twist (endUnits R (Fin 3 × Fin 3)) (endUnits R (Fin 3)) t ti ht _

theorem concrete_ribbon_twist_inv (t ti : R) (ht : t * ti = 1) :
    (ptr2 R (rhoWeights (t ^ 3) (ti ^ 3))).toFun (braidInv (endUnits R (Fin 3 × Fin 3)) t ti)
      = (ti ^ 8) • (1 : Module.End R (Fin 3 → R)) :=
  ribbon_twist_inv (endUnits R (Fin 3 × Fin 3)) (endUnits R (Fin 3)) t ti ht _

end concrete

end QOU.EightfoldWay.UqSl3

