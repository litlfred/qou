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

set_option maxHeartbeats 1600000 in
/-- **`prop:uqsl3-colour-ribbon-twist`, on the concrete colour triple.** Over a commutative ring
`R` with `t * ti = 1`, `q = t³`, `qi = ti³`, on `W = R³` (`Module.End R (Fin 3 → R)`), `W ⊗ W` and
`W ⊗ W ⊗ W` with their elementary units:
1. the generators satisfy `K_i K_i⁻¹ = 1`, `K_i E_j = q^{a_ij} E_j K_i`,
   `K_i F_j = q^{-a_ij} F_j K_i`, `K₁K₂ = K₂K₁`,
   `(q - qi)[E_i, F_j] = δ_ij (K_i - K_i⁻¹)` and the four quantum Serre relations;
2. `Ř₀` commutes with the coproducts of `K₁, K₂, E₁, E₂, F₁, F₂`;
3. `(Ř - t²)(Ř + ti⁴) = 0` (Hecke relation), and `Ř₁Ř₂Ř₁ = Ř₂Ř₁Ř₂` on `W ⊗ W ⊗ W`;
4. `K₁²K₂² = K_{2ρ}` and `(q - qi)(q² + 1 + qi²) = q³ - qi³` (`dim_q W = [3]_q`);
5. `(id ⊗ tr_q)(Ř) = t⁸ · 1` for the concrete quantum partial trace `ptr2`. -/
theorem colour_ribbon_twist (t ti : R) (ht : t * ti = 1) :
    -- 1. generator relations on `W`
    (K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * K1 (endUnits R (Fin 3)) (ti ^ 3) (t ^ 3) = 1 ∧
      K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * K2 (endUnits R (Fin 3)) (ti ^ 3) (t ^ 3) = 1) ∧
    (K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * E1 (endUnits R (Fin 3)) =
        ((t ^ 3) ^ 2) • (E1 (endUnits R (Fin 3)) * K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * E2 (endUnits R (Fin 3)) =
        (ti ^ 3) • (E2 (endUnits R (Fin 3)) * K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * E1 (endUnits R (Fin 3)) =
        (ti ^ 3) • (E1 (endUnits R (Fin 3)) * K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * E2 (endUnits R (Fin 3)) =
        ((t ^ 3) ^ 2) • (E2 (endUnits R (Fin 3)) * K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3))) ∧
    (K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * F1 (endUnits R (Fin 3)) =
        ((ti ^ 3) ^ 2) • (F1 (endUnits R (Fin 3)) * K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * F2 (endUnits R (Fin 3)) =
        (t ^ 3) • (F2 (endUnits R (Fin 3)) * K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * F1 (endUnits R (Fin 3)) =
        (t ^ 3) • (F1 (endUnits R (Fin 3)) * K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * F2 (endUnits R (Fin 3)) =
        ((ti ^ 3) ^ 2) • (F2 (endUnits R (Fin 3)) * K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
      K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) =
        K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) ∧
    ((t ^ 3 - ti ^ 3) • (E1 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) -
          F1 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3))) =
        K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) - K1 (endUnits R (Fin 3)) (ti ^ 3) (t ^ 3) ∧
      (t ^ 3 - ti ^ 3) • (E2 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) -
          F2 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3))) =
        K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) - K2 (endUnits R (Fin 3)) (ti ^ 3) (t ^ 3) ∧
      E1 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) =
        F2 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3)) ∧
      E2 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) =
        F1 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3))) ∧
    (E1 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3)) -
          (t ^ 3 + ti ^ 3) • (E1 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3)) *
            E1 (endUnits R (Fin 3))) +
          E2 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3)) = 0 ∧
      E2 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3)) -
          (t ^ 3 + ti ^ 3) • (E2 (endUnits R (Fin 3)) * E1 (endUnits R (Fin 3)) *
            E2 (endUnits R (Fin 3))) +
          E1 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3)) * E2 (endUnits R (Fin 3)) = 0 ∧
      F1 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) -
          (t ^ 3 + ti ^ 3) • (F1 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) *
            F1 (endUnits R (Fin 3))) +
          F2 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) = 0 ∧
      F2 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) -
          (t ^ 3 + ti ^ 3) • (F2 (endUnits R (Fin 3)) * F1 (endUnits R (Fin 3)) *
            F2 (endUnits R (Fin 3))) +
          F1 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) * F2 (endUnits R (Fin 3)) = 0) ∧
    -- 2. `Ř₀` commutes with the coproducts on `W ⊗ W`
    (braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * dK1 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        dK1 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) ∧
      braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * dK2 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        dK2 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) ∧
      braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * dE1 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        dE1 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) ∧
      braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * dE2 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        dE2 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) ∧
      braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * dF1 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        dF1 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) ∧
      braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * dF2 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        dF2 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) * braid0 (endUnits R (Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3)) ∧
    -- 3. Hecke and braid relations
    (braid (endUnits R (Fin 3 × Fin 3)) t ti - (t ^ 2) • (1 : Module.End R (Fin 3 × Fin 3 → R))) *
        (braid (endUnits R (Fin 3 × Fin 3)) t ti + (ti ^ 4) • (1 : Module.End R (Fin 3 × Fin 3 → R))) = 0 ∧
    braid1 (endUnits R (Fin 3 × Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) *
          braid2 (endUnits R (Fin 3 × Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) *
          braid1 (endUnits R (Fin 3 × Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) =
        braid2 (endUnits R (Fin 3 × Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) *
          braid1 (endUnits R (Fin 3 × Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) *
          braid2 (endUnits R (Fin 3 × Fin 3 × Fin 3)) (t ^ 3) (ti ^ 3) ∧
    -- 4. `K_{2ρ}` and the quantum dimension
    K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * K1 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) *
        (K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) * K2 (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3)) =
      K2rho (endUnits R (Fin 3)) (t ^ 3) (ti ^ 3) ∧
    (t ^ 3 - ti ^ 3) * qdim (t ^ 3) (ti ^ 3) = (t ^ 3) ^ 3 - (ti ^ 3) ^ 3 ∧
    -- 5. the ribbon twist
    (ptr2 R (rhoWeights (t ^ 3) (ti ^ 3))).toFun (braid (endUnits R (Fin 3 × Fin 3)) t ti)
      = (t ^ 8) • (1 : Module.End R (Fin 3 → R)) := by
  have hq := cube_root_pair t ti ht
  exact ⟨⟨K1_mul_K1inv _ _ _ hq, K2_mul_K2inv _ _ _ hq⟩,
    ⟨K1_E1 _ _ _ hq, K1_E2 _ _ _, K2_E1 _ _ _ hq, K2_E2 _ _ _ hq⟩,
    ⟨K1_F1 _ _ _ hq, K1_F2 _ _ _ hq, K2_F1 _ _ _, K2_F2 _ _ _ hq, K1_K2 _ _ _⟩,
    ⟨E1F1_comm _ _ _, E2F2_comm _ _ _, E1F2_comm _, E2F1_comm _⟩,
    ⟨serre_E _ _ _, serre_E21 _ _ _, serre_F _ _ _, serre_F21 _ _ _⟩,
    ⟨braid0_comm_dK1 _ _ _, braid0_comm_dK2 _ _ _, braid0_comm_dE1 _ _ _ hq,
      braid0_comm_dE2 _ _ _ hq, braid0_comm_dF1 _ _ _ hq, braid0_comm_dF2 _ _ _ hq⟩,
    braid_hecke_eigen _ t ti ht, braid0_braid_relation _ _ _ hq,
    K2rho_eq _ _ _ hq, qdim_is_q3 _ _ hq, concrete_ribbon_twist R t ti ht⟩

end concrete

end QOU.EightfoldWay.UqSl3

