/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedFusionRoot
import MathlibExt.RibbonModularRelations
import MathlibExt.StablyFreeRankOne

set_option autoImplicit false

/-!
# Fusion rules of the Temperley–Lieb modular category

With the hypotheses and the objects `V_0, …, V_k` of `isModularFamily`, over any commutative ring:

* `isSumOf_obj_tensor`: `V_i ⊗ V_j = ⊕_l N_{ij}^l V_l`, where `N_{ij}^l = fusionN k i j l` is `1`
  when `|i - j| ≤ l ≤ min (i + j) (2 k - i - j)` and `i + j + l` is even, and `0` otherwise;
* `isModularData`: with the twists `θ_i = ι^{i²} A^{i(i+2)}`, the numerical data of the category;
  it gives the relations of `SL₂(ℤ)` for `S` and `θ`;
* `sum_fusionN_mul`: the entries of the `S`-matrix, and so the dimensions, multiply by this rule;
* `verlinde_formula`: `-2 (k + 2) N_{ij}^m = (A² - A⁻²)² Σ_l S_{li} S_{lj} S_{lm} / [l + 1]`.

The fusion rules need neither the order of `A` nor a unit `2 (k + 2)`: they are proved in
`TLGluedFusionRoot`.

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, II.4, XII
-- Ref: [verlinde1988] Verlinde, Nucl. Phys. B 300 (1988)
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace

section

variable {K : Type*} [CommRing K] {δ ε : K} {T : MarkovTower δ ε} {hε : δ * ε = 1} {k : ℕ}
  (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
  {A ι : K} (hA : IsUnit A) (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
include hA hδ hι

/-- `Hom (V_l, V_a)` is `K` for `l = a ≤ k` and `0` otherwise. -/
theorem nonempty_hom_obj (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (l a : ℕ) (hl : l ≤ k + 1) (ha : a ≤ k + 1) :
    Nonempty ((obj T hε hU l hl ⟶ obj T hε hU a ha) ≃ₗ[K] (Fin (fusionN k a 0 l) → K)) :=
  free_hom_obj hU h0 l a hl ha

/-- **Morphism modules of the fusion products**: `Hom (V_l, V_i ⊗ V_j)` is free of rank
`N_{ij}^l`. -/
theorem nonempty_hom_obj_tensor (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (i : ℕ) (hi : i ≤ k) :
    ∀ (j : ℕ) (hj : j ≤ k + 1) (l : ℕ) (hl : l ≤ k + 1),
      Nonempty ((obj T hε hU l hl ⟶ obj T hε hU i (by omega) ⊗ obj T hε hU j hj) ≃ₗ[K]
        (Fin (fusionN k i j l) → K)) :=
  free_hom_obj_tensor hU h0 i hi

/-- **Fusion rules of the Temperley–Lieb modular category**: `V_i ⊗ V_j` is the direct sum of the
`V_l` with `|i - j| ≤ l ≤ min (i + j) (2 k - i - j)` and `i + j + l` even, each once. -/
theorem isSumOf_obj_tensor (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (i j : Fin (k + 1)) :
    IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega))
      (obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)) fun l => fusionN k i j l :=
  isSumOf_obj_tensor_root hU h0 i j

/-- The twist of `V_i`. -/
theorem twist_obj (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (i : ℕ) (hi : i ≤ k) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    BalancedCategory.twist (obj T hε hU i (by omega)) =
      (ι ^ (i * i) * A ^ (i * (i + 2))) • 𝟙 (obj T hε hU i (by omega)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  rcases i with _ | m
  · simp only [mul_zero, zero_mul, pow_zero, one_mul, one_smul]
    exact BalancedCategory.twist_unit
  · have := twist_jwM (T := T) (hε := hε) hA hδ hι m fun j hj => hU j (by omega)
    refine this.trans ?_
    congr 2
    rw [θjw, ← pow_mul, ← pow_add]
    congr 1; ring

/-- **The numerical data of the Temperley–Lieb modular category.** With `MathlibExt.IsModularData`
this gives the relations of `SL₂(ℤ)`: `sum_S_mul_S`, `sum_S_twist_S`, `gauss_mul_gauss`. -/
theorem isModularData (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) :
    letI := braidedCategory (T := T) (hε := hε) hA hδ hι
    letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
    IsModularData K (fun i : Fin (k + 1) => obj T hε hU i (by omega))
      (fun i j l => fusionN k i j l) id (fun i => qint δ (i + 1))
      (fun i => ι ^ ((i : ℕ) * i) * A ^ ((i : ℕ) * (i + 2)))
      (fun i j => (-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1))) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  exact {
    family := isModularFamily hU hA hδ hι h0 hz hℓ
    fusion := isSumOf_obj_tensor hU hA hδ hι h0 hz hℓ
    dual := fun i => nonempty_dual hU hA hδ hι (isUnit_sub huw (hδ ▸ h0) hℓ) i (by omega)
    dim := fun i => dimR_obj hU hA hδ hι i (by omega)
    twist := fun i => twist_obj hA hδ hι hU i (by omega)
    hopf := fun i j => sR_obj hU hA hδ hι i j (by omega) (by omega) }

include hU in
/-- **The Verlinde relation for the quantum integers**: the `S`-matrix entries
`S_{ab} = (-1)^{ab} [(a+1)(b+1)]` multiply by the truncated Clebsch–Gordan rule. -/
theorem sum_fusionN_mul (T : MarkovTower δ ε) (hε : δ * ε = 1) (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (i j a : Fin (k + 1)) :
    ((-1) ^ ((a : ℕ) * i) * qint δ ((a + 1) * (i + 1))) *
        ((-1) ^ ((a : ℕ) * j) * qint δ ((a + 1) * (j + 1))) =
      qint δ (a + 1) * ∑ l : Fin (k + 1),
        (fusionN k i j l : K) * ((-1) ^ ((a : ℕ) * l) * qint δ ((a + 1) * (l + 1))) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  exact (isModularFamily (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ).verlinde
    (S := fun i j => (-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1)))
    (fun i j => sR_obj hU hA hδ hι i j (by omega) (by omega)) (d := fun i => qint δ (i + 1))
    (fun i => dimR_obj hU hA hδ hι i (by omega))
    (isSumOf_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ i j) a

include hU in
/-- **The Verlinde formula for the Temperley–Lieb modular category**:
`-2 (k + 2) N_{ij}^m = (A² - A⁻²)² Σ_l S_{li} S_{lj} S_{lm} / [l + 1]`. -/
theorem verlinde_formula (T : MarkovTower δ ε) (hε : δ * ε = 1) (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1)
    (hℓ : IsUnit (2 * ((k : K) + 2))) (i j m : Fin (k + 1)) :
    (fusionN k i j m : K) = Ring.inverse (-(2 * ((k : K) + 2))) *
      (A ^ 2 - Ring.inverse A ^ 2) ^ 2 * ∑ l : Fin (k + 1),
        ((-1) ^ ((l : ℕ) * i) * qint δ ((l + 1) * (i + 1))) *
        ((-1) ^ ((l : ℕ) * j) * qint δ ((l + 1) * (j + 1))) *
        ((-1) ^ ((l : ℕ) * m) * qint δ ((l + 1) * (m + 1))) * Ring.inverse (qint δ (l + 1)) := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  have huw : A ^ 2 * Ring.inverse A ^ 2 = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel A hA, one_pow]
  have h := (isModularFamily (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ).verlinde_formula
    (S := fun i j => (-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1)))
    (W := fun i j => Ring.inverse (-(2 * ((k : K) + 2))) * ((A ^ 2 - Ring.inverse A ^ 2) ^ 2 *
      ((-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1)))))
    (fun i j => sR_obj hU hA hδ hι i j (by omega) (by omega)) (fun i m => ?_)
    (d := fun i => qint δ (i + 1)) (fun i => dimR_obj hU hA hδ hι i (by omega))
    (isSumOf_obj_tensor (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ i j) m
  · rw [h, Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [mul_comm (m : ℕ) l, mul_comm ((m : ℕ) + 1)]
    ring
  · have h := sum_S huw hz (hδ ▸ hU) (hδ ▸ h0) hℓ (i := i) (m := m) (by omega) (by omega)
    rw [← hδ, Finset.sum_range] at h
    simp_rw [mul_assoc, ← Finset.mul_sum, ← mul_assoc ((-1 : K) ^ _)]
    rw [h]
    by_cases him : i = m
    · rw [if_pos him, if_pos (congrArg _ him), Ring.inverse_mul_cancel _ hℓ.neg]
    · rw [if_neg him, if_neg fun e => him (Fin.ext e), mul_zero]

end

end QOU.HeckeTemperleyLieb.TLGluedBraided
