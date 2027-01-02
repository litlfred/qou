/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import HeckeTemperleyLieb.TLGluedFusion
import MathlibExt.RibbonGenusDimension

set_option autoImplicit false

/-!
# Verlinde dimensions of the Temperley–Lieb modular category

`genusDim g` is the dimension at level `k` of the space of states of a closed surface of genus `g`,
`⨁_{i : Fin g → Fin (k + 1)} Hom (𝟙, ⨂_t (V_{i t} ⊗ V_{i t}))`. Over any commutative ring of
characteristic zero with the hypotheses of `isModularFamily`:

* `genusDim_formula`: `D² N_g = Σ_l [l + 1]² (D² / [l + 1]²)^g` with `D² = Σ_l [l + 1]²`;
* `fusion_verlinde_sl2`: the fusion rules, the Verlinde formula, the relations of `SL₂(ℤ)` and the
  dimension formula in one statement;
* `genusDim_level_one`: `N_g = 2^g` at level `1`;
* `genusDim_level_two`: `2 N_g = 2^g (2^g + 1)` at level `2`, twice the number of even theta
  characteristics of a surface of genus `g`;
* `genusDim_four_level_three`, `genusDim_four_level_four`: `N_4 = 800` and `N_4 = 3611` at levels
  `3` and `4`.

So in genus `4` the levels `1, 2, 3, 4` give `16, 136, 800, 3611`.

-- Ref: [verlinde1988] Verlinde, Nucl. Phys. B 300 (1988)
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, IV.12
-/

namespace QOU.HeckeTemperleyLieb.TLGluedBraided

open CategoryTheory MonoidalCategory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.TLQuotientModular QOU.HeckeTemperleyLieb.TLNegligible
open QOU.HeckeTemperleyLieb.TLGlued QOU.HeckeTemperleyLieb.TLGluedTensor
open QOU.HeckeTemperleyLieb.TLGluedMonoidal QOU.HeckeTemperleyLieb.TLZigzag
open _root_.MathlibExt _root_.MathlibExt.RibbonTrace

variable {K : Type*} [CommRing K] {δ ε : K}

/-- The dimension of the space of states of a closed surface of genus `g` at level `k`. -/
noncomputable def genusDim (T : MarkovTower δ ε) (hε : δ * ε = 1) {k : ℕ}
    (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1))) (g : ℕ) : ℕ :=
  ∑ i : Fin g → Fin (k + 1), Module.finrank K
    (𝟙_ (TLMonObj T hε) ⟶ genusObj (fun i : Fin (k + 1) => obj T hε hU i (by omega)) id g i)

variable (T : MarkovTower δ ε) (hε : δ * ε = 1) {A ι : K} (hA : IsUnit A)
  (hδ : δ = A ^ 2 + Ring.inverse A ^ 2) (hι : ι ^ 2 = -1)
include hA hδ hι

/-- **The Verlinde dimension formula at level `k`.** -/
theorem genusDim_formula [Nontrivial K] {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
    (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2)))
    (g : ℕ) :
    (∑ l : Fin (k + 1), qint δ (l + 1) ^ 2) * (genusDim T hε hU g : K) =
      ∑ l : Fin (k + 1), qint δ (l + 1) ^ 2 *
        ((∑ l : Fin (k + 1), qint δ (l + 1) ^ 2) * Ring.inverse (qint δ (l + 1)) ^ 2) ^ g := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  exact (isModularData (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ).genus_formula g

/-- Level `1`: `N_g = 2^g`. -/
theorem genusDim_level_one [CharZero K] (hU : ∀ j ≤ 1, IsUnit (qint δ (j + 1)))
    (h0 : qint δ 3 = 0) (hz : (-A ^ 2) ^ 3 = -1) (hℓ : IsUnit (6 : K)) (g : ℕ) :
    genusDim T hε hU g = 2 ^ g := by
  haveI : Nontrivial K := ⟨0, 1, zero_ne_one' K⟩
  have h := genusDim_formula T hε hA hδ hι hU h0 hz (by norm_num; exact hℓ) g
  have h2 : IsUnit (2 : K) := isUnit_of_mul_isUnit_left (y := 3) (by norm_num; exact hℓ)
  have hx : δ ^ 2 = 1 := by simp only [qint] at h0; linear_combination h0
  have hi : Ring.inverse δ ^ 2 = 1 := by
    have := Ring.mul_inverse_cancel δ (IsUnit.of_mul_eq_one (a := δ) ε hε)
    linear_combination (-(Ring.inverse δ) ^ 2) * hx + (δ * Ring.inverse δ + 1) * this
  simp only [Fin.sum_univ_two, Fin.val_zero, Fin.val_one, zero_add, qint_one, qint_two,
    Nat.reduceAdd, Ring.inverse_one, one_pow, hx, hi, mul_one, one_mul] at h
  have h3 : ((genusDim T hε hU g : ℕ) : K) = ((2 ^ g : ℕ) : K) := by
    apply h2.mul_left_cancel
    push_cast
    norm_num at h
    linear_combination h
  exact_mod_cast h3

/-- Level `2`: `2 N_g = 2^g (2^g + 1)`. -/
theorem genusDim_level_two [CharZero K] (hU : ∀ j ≤ 2, IsUnit (qint δ (j + 1)))
    (h0 : qint δ 4 = 0) (hz : (-A ^ 2) ^ 4 = -1) (hℓ : IsUnit (2 : K)) (g : ℕ) :
    2 * genusDim T hε hU g = 2 ^ g * (2 ^ g + 1) := by
  haveI : Nontrivial K := ⟨0, 1, zero_ne_one' K⟩
  have h := genusDim_formula T hε hA hδ hι hU h0 hz
    (by norm_num; rw [show (8 : K) = 2 ^ 3 by norm_num]; exact hℓ.pow 3) g
  have hδu := IsUnit.of_mul_eq_one (a := δ) ε hε
  have hx : δ ^ 2 = 2 := by
    apply hδu.mul_left_cancel
    simp only [qint] at h0; linear_combination h0
  have hi : 2 * Ring.inverse δ ^ 2 = 1 := by
    have := Ring.mul_inverse_cancel δ hδu
    linear_combination (-(Ring.inverse δ) ^ 2) * hx + (δ * Ring.inverse δ + 1) * this
  have h3 : qint δ 3 = 1 := by simp only [qint]; linear_combination hx
  rw [Fin.sum_univ_three, Fin.sum_univ_three] at h
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, zero_add, qint_one, qint_two, h3,
    Nat.reduceAdd, Ring.inverse_one, one_pow, hx, mul_one, one_mul] at h
  rw [show (1 + 2 + 1 : K) * Ring.inverse δ ^ 2 = 2 by linear_combination 2 * hi,
    show (1 + 2 + 1 : K) = 2 * 2 by norm_num, mul_pow] at h
  have h4 : ((2 * genusDim T hε hU g : ℕ) : K) = ((2 ^ g * (2 ^ g + 1) : ℕ) : K) := by
    apply hℓ.mul_left_cancel
    push_cast
    linear_combination h
  exact_mod_cast h4

/-- Level `3`, genus `4`: `800`. -/
theorem genusDim_four_level_three [CharZero K] (hU : ∀ j ≤ 3, IsUnit (qint δ (j + 1)))
    (h0 : qint δ 5 = 0) (hz : (-A ^ 2) ^ 5 = -1) (hℓ : IsUnit (10 : K)) :
    genusDim T hε hU 4 = 800 := by
  haveI : Nontrivial K := ⟨0, 1, zero_ne_one' K⟩
  have h := genusDim_formula T hε hA hδ hι hU h0 hz (by norm_num; exact hℓ) 4
  have hinv : ∀ {a y : K}, IsUnit a → a ^ 2 * y = 1 → Ring.inverse a ^ 2 = y := fun {a y} ha hy => by
    have := Ring.mul_inverse_cancel a ha
    linear_combination (-(Ring.inverse a) ^ 2) * hy + y * (a * Ring.inverse a + 1) * this
  have hx : δ ^ 4 = 3 * δ ^ 2 - 1 := by simp only [qint] at h0; linear_combination h0
  have h3 : qint δ 3 = δ ^ 2 - 1 := by simp only [qint]; ring
  have h4 : qint δ 4 = δ ^ 3 - 2 * δ := by simp only [qint]; ring
  have i2 := hinv (y := 3 - δ ^ 2) (hU 1 (by norm_num))
    (by rw [qint_two]; linear_combination -hx)
  have i3 := hinv (y := 3 - δ ^ 2) (hU 2 (by norm_num))
    (by rw [h3]; linear_combination (4 - δ ^ 2 - 1 - 1) * hx)
  have i4 := hinv (y := 1) (hU 3 (by norm_num))
    (by rw [h4]; linear_combination (δ ^ 2 - 1) * hx)
  have s3 : qint δ 3 ^ 2 = δ ^ 2 := by rw [h3]; linear_combination hx
  have s4 : qint δ 4 ^ 2 = 1 := by rw [h4]; linear_combination (δ ^ 2 - 1) * hx
  rw [Fin.sum_univ_four, Fin.sum_univ_four] at h
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, zero_add, qint_one, Nat.reduceAdd,
    Ring.inverse_one, one_pow, show ((3 : Fin 4) : ℕ) = 3 from rfl, s3, s4, i2, i3, i4,
    mul_one, one_mul] at h
  rw [qint_two] at h
  have h5 : ((genusDim T hε hU 4 : ℕ) : K) = ((800 : ℕ) : K) := by
    apply hℓ.mul_left_cancel
    push_cast
    linear_combination (4 - δ ^ 2) * h - (-2) * (genusDim T hε hU 4 : K) * hx +
      (-32*δ^16 + 288*δ^14 - 512*δ^12 - 1568*δ^10 + 3296*δ^8 + 5792*δ^6 - 4736*δ^4 - 12768*δ^2 - 7872) * hx
  exact_mod_cast h5

/-- Level `4`, genus `4`: `3611`. -/
theorem genusDim_four_level_four [CharZero K] (hU : ∀ j ≤ 4, IsUnit (qint δ (j + 1)))
    (h0 : qint δ 6 = 0) (hz : (-A ^ 2) ^ 6 = -1) (hℓ : IsUnit (12 : K)) :
    genusDim T hε hU 4 = 3611 := by
  haveI : Nontrivial K := ⟨0, 1, zero_ne_one' K⟩
  have h := genusDim_formula T hε hA hδ hι hU h0 hz (by norm_num; exact hℓ) 4
  have hinv : ∀ {a y : K}, IsUnit a → a ^ 2 * y = 1 → Ring.inverse a ^ 2 = y := fun {a y} ha hy => by
    have := Ring.mul_inverse_cancel a ha
    linear_combination (-(Ring.inverse a) ^ 2) * hy + y * (a * Ring.inverse a + 1) * this
  have h3 : qint δ 3 = δ ^ 2 - 1 := by simp only [qint]; ring
  have h4 : qint δ 4 = δ ^ 3 - 2 * δ := by simp only [qint]; ring
  have h5 : qint δ 5 = δ ^ 4 - 3 * δ ^ 2 + 1 := by simp only [qint]; ring
  have hx : δ ^ 2 = 3 := by
    have h2 := hU 1 (by norm_num)
    rw [qint_two] at h2
    apply (h2.mul (hU 2 (by norm_num))).mul_left_cancel
    rw [h3]; simp only [qint] at h0; linear_combination h0
  obtain ⟨a, ha⟩ : ∃ a : K, 12 * a = 1 := hℓ.exists_right_inv
  have s2 : qint δ 2 ^ 2 = 3 := by rw [qint_two, hx]
  have s3 : qint δ 3 ^ 2 = 4 := by rw [h3, hx]; norm_num
  have s4 : qint δ 4 ^ 2 = 3 := by rw [h4]; linear_combination (δ ^ 4 - δ ^ 2 + 1) * hx
  have s5 : qint δ 5 ^ 2 = 1 := by
    have : qint δ 5 = 1 := by rw [h5]; linear_combination δ ^ 2 * hx
    rw [this, one_pow]
  have i2 := hinv (y := 4 * a) (hU 1 (by norm_num)) (by rw [s2]; linear_combination ha)
  have i3 := hinv (y := 3 * a) (hU 2 (by norm_num)) (by rw [s3]; linear_combination ha)
  have i4 := hinv (y := 4 * a) (hU 3 (by norm_num)) (by rw [s4]; linear_combination ha)
  have i5 := hinv (y := 1) (hU 4 (by norm_num)) (by rw [s5, one_mul])
  rw [Fin.sum_univ_five, Fin.sum_univ_five] at h
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, zero_add, qint_one, Nat.reduceAdd,
    Ring.inverse_one, one_pow, show ((3 : Fin 5) : ℕ) = 3 from rfl,
    show ((4 : Fin 5) : ℕ) = 4 from rfl, s2, s3, s4, s5, i2, i3, i4, i5, mul_one, one_mul] at h
  rw [show (1 + 3 + 4 + 3 + 1 : K) = 12 by norm_num,
    show (12 : K) * (4 * a) = 4 by linear_combination 4 * ha,
    show (12 : K) * (3 * a) = 3 by linear_combination 3 * ha] at h
  have h6 : ((genusDim T hε hU 4 : ℕ) : K) = ((3611 : ℕ) : K) := by
    apply hℓ.mul_left_cancel
    push_cast
    linear_combination h
  exact_mod_cast h6

/-- **Fusion, the Verlinde formulas and the relations of `SL₂(ℤ)` at level `k`**, in one statement.
Here `S_{ij} = (-1)^{ij} [(i+1)(j+1)]`, `d_i = [i+1]`, `θ_i = ι^{i²} A^{i(i+2)}` and
`D² = Σ_l d_l²`, with the quantum integers of `δ = A² + A⁻²`. -/
theorem fusion_verlinde_sl2 [Nontrivial K] {k : ℕ} (hU : ∀ j ≤ k, IsUnit (qint δ (j + 1)))
    (h0 : qint δ (k + 2) = 0) (hz : (-A ^ 2) ^ (k + 2) = -1) (hℓ : IsUnit (2 * ((k : K) + 2))) :
    let d : Fin (k + 1) → K := fun i => qint δ (i + 1)
    let S : Fin (k + 1) → Fin (k + 1) → K :=
      fun i j => (-1) ^ ((i : ℕ) * j) * qint δ ((i + 1) * (j + 1))
    let θ : Fin (k + 1) → K := fun i => ι ^ ((i : ℕ) * i) * A ^ ((i : ℕ) * (i + 2))
    let D := ∑ l, d l ^ 2
    let p := ∑ l, θ l * d l ^ 2
    (∀ i j : Fin (k + 1), IsSumOf (fun l : Fin (k + 1) => obj T hε hU l (by omega))
      (obj T hε hU i (by omega) ⊗ obj T hε hU j (by omega)) fun l => fusionN k i j l) ∧
    (∀ i j m : Fin (k + 1), D * (fusionN k i j m : K) =
      ∑ l, S l i * S l j * S l m * Ring.inverse (d l)) ∧
    (IsUnit D ∧ IsUnit p ∧ (∀ i j : Fin (k + 1), ∑ l, S i l * S l j = if j = i then D else 0) ∧
      (∀ i j : Fin (k + 1), θ i * θ j * ∑ l, S i l * θ l * S l j = p * S i j) ∧
      p * ∑ l, Ring.inverse (θ l) * d l ^ 2 = D) ∧
    ∀ g, D * (genusDim T hε hU g : K) = ∑ l, d l ^ 2 * (D * Ring.inverse (d l) ^ 2) ^ g := by
  letI := braidedCategory (T := T) (hε := hε) hA hδ hι
  letI := ribbonCategory (T := T) (hε := hε) hA hδ hι
  intro d S θ D p
  have h : IsModularData K _ (fun i j l : Fin (k + 1) => fusionN k i j l) id d θ S := isModularData (T := T) (hε := hε) hU hA hδ hι h0 hz hℓ
  exact ⟨h.fusion, h.dimSq_mul_N, ⟨h.isUnit_dimSq, h.isUnit_gauss, h.sum_S_mul_S,
    h.sum_S_twist_S, h.gauss_mul_gauss⟩, genusDim_formula T hε hA hδ hι hU h0 hz hℓ⟩

end QOU.HeckeTemperleyLieb.TLGluedBraided
