import BraidKnotOctonion.MixedTensor.Contraction

/-!
# Moving a letter of `V` past the letters of `W`

* `cr : W ⊗ V → V ⊗ W` is the crossing; `cr qi q : V ⊗ W → W ⊗ V` is a left inverse, and both commute with `U_q(gl_d)`
  (`isHom_cr`, `isHom_cr'`, `cr_cr`).

The base ring is any commutative ring with `q · qi = 1`.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.QuantumGL
open HeckeTemperleyLieb.GeneralNOcneanuMarkovTraceTower

variable {R : Type*} [CommRing R] {d : ℕ} {q qi : R}

/-! ## The crossing of two letters -/

/-- The crossing `W ⊗ V → V ⊗ W`. -/
def cr (d : ℕ) (q qi : R) : (Fin d × Fin d → R) →ₗ[R] (Fin d × Fin d → R) where
  toFun u p := if p.1 = p.2 then cf q p.1 * ∑ x, cf qi x * jimboDiag qi q p.1 x * u (x, x) else u (p.2, p.1)
  map_add' u v := funext fun p => by
    simp only [Pi.add_apply, mul_add, sum_add_distrib]
    split_ifs <;> rfl
  map_smul' c u := funext fun p => by
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs
    · rw [mul_left_comm, mul_sum (s := univ) (a := c)]
      exact congrArg _ (sum_congr rfl fun x _ => by ring)
    · rfl

theorem cr_apply (u : Fin d × Fin d → R) (z y : Fin d) :
    cr d q qi u (z, y) = if z = y then cf q z * ∑ x, cf qi x * jimboDiag qi q z x * u (x, x) else u (y, z) := rfl

theorem cf_mul_cf (hqi : q * qi = 1) (x : Fin d) : cf q x * cf qi x = 1 := by
  rw [cf, cf, ← mul_pow, neg_mul_neg, hqi, one_pow]

theorem cr_cr (hqi : q * qi = 1) (u : Fin d × Fin d → R) : cr d qi q (cr d q qi u) = u := by
  funext ⟨y, z⟩
  rw [cr_apply]
  by_cases h : y = z
  · subst h
    rw [if_pos rfl]
    simp only [cr_apply, if_true]
    have h1 : ∀ x, cf q x * jimboDiag q qi y x * (cf q x * ∑ z, cf qi z * jimboDiag qi q x z * u (z, z)) =
        ∑ z, cf qi z * u (z, z) * (cf q x * cf q x * (jimboDiag q qi y x * (jimboDiag q qi z x - (q - qi)))) := fun x => by
      rw [mul_sum, mul_sum]
      exact sum_congr rfl fun z _ => by rw [jimboDiag_swap q qi x z]; ring
    rw [sum_congr rfl fun x _ => h1 x, sum_comm]
    simp only [← mul_sum, sum_between hqi, mul_ite, mul_zero, sum_ite_eq', mem_univ, if_true]
    linear_combination (cf qi y * cf q y + 1) * u (y, y) * cf_mul_cf hqi y
  · rw [if_neg h, cr_apply, if_neg (Ne.symm h)]

theorem jd_row {i j : Fin d} (hij : (j : ℕ) = i + 1) (a b : R) (x : Fin d) :
    jimboDiag a b i x - jimboDiag a b j x = (if x = i then b * 0 + a else 0) - if x = j then b else 0 := by
  have hne := ne_of_succ hij
  simp only [jimboDiag, Fin.ext_iff, Fin.lt_def]
  split_ifs <;> first | omega | ring

theorem jd_col {i j : Fin d} (hij : (j : ℕ) = i + 1) (a b : R) (z : Fin d) :
    jimboDiag a b z i - jimboDiag a b z j = (if z = i then b else 0) - if z = j then a else 0 := by
  simp only [jimboDiag, Fin.ext_iff, Fin.lt_def]
  split_ifs <;> first | omega | ring

theorem cf_succ' (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) : q * cf qi j = -cf qi i := by
  rw [cf_succ hij]; linear_combination -cf qi i * hqi

/-- The crossing and the raising operators. -/
theorem cr_up (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) (u : Fin d × Fin d → R) (z y : Fin d) :
    cr d q qi (fun p => kap q qi i j p.2 * (if p.1 = i then u (j, p.2) else 0) + if p.2 = j then u (p.1, i) else 0) (z, y) =
      kap qi q i j y * (if z = j then cr d q qi u (i, y) else 0) + if y = i then cr d q qi u (z, j) else 0 := by
  have hne := ne_of_succ hij
  have hc := cf_mul_cf hqi i
  have hj := cf_succ (q := q) hij
  have hj' := cf_succ (q := qi) hij
  rw [cr_apply]
  by_cases h : z = y
  · subst h
    rw [if_pos rfl]
    have h1 : ∑ x, cf qi x * jimboDiag qi q z x * (kap q qi i j x * (if x = i then u (j, x) else 0) +
        if x = j then u (x, i) else 0) = cf qi i * qi * u (j, i) * (jimboDiag qi q z i - jimboDiag qi q z j) := by
      simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
      rw [kap_i hij, hj']; ring
    simp only
    rw [h1, jd_col hij, cr_apply, cr_apply]
    by_cases hz : z = i
    · subst hz
      rw [if_pos rfl, if_neg hne, if_neg hne, if_pos rfl, if_neg hne]
      linear_combination (q * qi * u (j, z)) * hc + u (j, z) * hqi
    · by_cases hz' : z = j
      · subst hz'
        rw [if_neg hz, if_pos rfl, if_pos rfl, if_neg hne, if_neg hz, kap_right, hj]
        linear_combination (q * qi * qi * u (z, i)) * hc + qi * u (z, i) * hqi
      · simp [hz, hz']
  · rw [if_neg h]
    simp only
    by_cases hz : z = j
    · subst hz
      by_cases hy : y = i
      · subst hy
        rw [if_pos rfl, if_pos rfl, if_pos rfl, if_pos rfl, kap_right, kap_i hij, cr_apply, cr_apply, if_pos rfl, if_pos rfl, hj]
        have h2 : q * (cf q y * ∑ x, cf qi x * jimboDiag qi q y x * u (x, x)) +
            -q * cf q y * ∑ x, cf qi x * jimboDiag qi q z x * u (x, x) =
            q * cf q y * ∑ x, cf qi x * (jimboDiag qi q y x - jimboDiag qi q z x) * u (x, x) := by
          simp only [mul_sub, sub_mul, sum_sub_distrib]; ring
        rw [h2]
        simp only [jd_row hij, mul_sub, sub_mul, mul_ite, ite_mul, mul_zero, zero_mul, zero_add, sum_sub_distrib,
          sum_ite_eq', mem_univ, if_true]
        rw [hj']
        linear_combination (-(q * qi) * u (y, y) - q * q * qi * u (z, z)) * hc - (u (y, y) + q * u (z, z)) * hqi
      · rw [if_neg hy, if_pos rfl, if_pos rfl, if_neg hy, cr_apply, if_neg (Ne.symm hy), kap_other _ _ hy (Ne.symm h)]
        ring
    · by_cases hy : y = i
      · subst hy
        rw [if_pos rfl, if_neg hz, if_neg hz, if_pos rfl, cr_apply, if_neg hz, kap_other _ _ h hz]
        ring
      · rw [if_neg hy, if_neg hz, if_neg hz, if_neg hy]
        ring

/-- The crossing and the lowering operators. -/
theorem cr_dn (hqi : q * qi = 1) {i j : Fin d} (hij : (j : ℕ) = i + 1) (u : Fin d × Fin d → R) (z y : Fin d) :
    cr d q qi (fun p => kap q qi i j p.2 * (if p.1 = j then u (i, p.2) else 0) + if p.2 = i then u (p.1, j) else 0) (z, y) =
      kap qi q i j y * (if z = i then cr d q qi u (j, y) else 0) + if y = j then cr d q qi u (z, i) else 0 := by
  have hne := ne_of_succ hij
  have hc := cf_mul_cf hqi i
  have hj := cf_succ (q := q) hij
  have hj' := cf_succ (q := qi) hij
  rw [cr_apply]
  by_cases h : z = y
  · subst h
    rw [if_pos rfl]
    have h1 : ∑ x, cf qi x * jimboDiag qi q z x * (kap q qi i j x * (if x = j then u (i, x) else 0) +
        if x = i then u (x, j) else 0) = cf qi i * u (i, j) * (jimboDiag qi q z i - jimboDiag qi q z j) := by
      simp only [mul_add, mul_ite, mul_zero, sum_add_distrib, sum_ite_eq', mem_univ, if_true]
      rw [kap_right, hj']
      linear_combination -cf qi i * jimboDiag qi q z j * u (i, j) * hqi
    simp only
    rw [h1, jd_col hij, cr_apply, cr_apply]
    by_cases hz : z = i
    · subst hz
      rw [if_pos rfl, if_neg hne, if_pos rfl, if_neg (Ne.symm hne), if_neg hne, kap_i hij]
      linear_combination (q * u (z, j)) * hc
    · by_cases hz' : z = j
      · subst hz'
        rw [if_neg hz, if_pos rfl, if_neg hz, if_pos rfl, if_neg hz, hj]
        linear_combination (q * qi * u (i, z)) * hc + u (i, z) * hqi
      · simp [hz, hz']
  · rw [if_neg h]
    simp only
    by_cases hz : z = i
    · subst hz
      by_cases hy : y = j
      · subst hy
        rw [if_pos rfl, if_pos rfl, if_pos rfl, if_pos rfl, kap_right, kap_i hij, cr_apply, cr_apply, if_pos rfl, if_pos rfl, hj]
        have h2 : qi * (-q * cf q z * ∑ x, cf qi x * jimboDiag qi q y x * u (x, x)) +
            cf q z * ∑ x, cf qi x * jimboDiag qi q z x * u (x, x) =
            cf q z * ∑ x, cf qi x * (jimboDiag qi q z x - jimboDiag qi q y x) * u (x, x) := by
          simp only [mul_sub, sub_mul, sum_sub_distrib]
          linear_combination -(cf q z * ∑ x, cf qi x * jimboDiag qi q y x * u (x, x)) * hqi
        rw [h2]
        simp only [jd_row hij, mul_sub, sub_mul, mul_ite, ite_mul, mul_zero, zero_mul, zero_add, sum_sub_distrib,
          sum_ite_eq', mem_univ, if_true]
        rw [hj']
        linear_combination (-(qi * u (z, z)) - q * qi * u (y, y)) * hc - u (y, y) * hqi
      · rw [if_neg hy, if_pos rfl, if_pos rfl, if_neg hy, cr_apply, if_neg (Ne.symm hy), kap_other _ _ (Ne.symm h) hy]
        ring
    · by_cases hy : y = j
      · subst hy
        rw [if_pos rfl, if_neg hz, if_neg hz, if_pos rfl, cr_apply, if_neg hz, kap_other _ _ hz h]
        ring
      · rw [if_neg hy, if_neg hz, if_neg hz, if_neg hy]
        ring

theorem cr_wt (q qi : R) (h : Fin d → R) (u : Fin d × Fin d → R) :
    cr d q qi (fun p => cowt h p.1 * h p.2 * u p) = fun p => h p.1 * cowt h p.2 * cr d q qi u p := by
  funext ⟨z, y⟩
  rw [cr_apply, cr_apply]
  by_cases hz : z = y
  · subst hz
    rw [if_pos rfl, if_pos rfl, mul_cowt, mul_sum, mul_sum, mul_sum]
    refine sum_congr rfl fun x _ => ?_
    simp only
    rw [mul_comm (cowt h x), mul_cowt]; ring
  · rw [if_neg hz, if_neg hz]; simp only; ring

theorem isHom_cr (hqi : q * qi = 1) :
    IsHom (tens q qi (dletter (R := R) (d := d)) letter) (tens q qi letter dletter) (cr d q qi) where
  up i j hij u := funext fun ⟨z, y⟩ => by
    change cr d q qi (fun p => kap q qi i j p.2 * (if p.1 = i then u (j, p.2) else 0) + if p.2 = j then u (p.1, i) else 0)
      (z, y) = cowt (kap q qi i j) y * (if z = j then cr d q qi u (i, y) else 0) + if y = i then cr d q qi u (z, j) else 0
    rw [cr_up hqi hij, cowt_kap hqi (ne_of_succ hij)]
  dn i j hij u := funext fun ⟨z, y⟩ => by
    change cr d q qi (fun p => kap q qi i j p.2 * (if p.1 = j then u (i, p.2) else 0) + if p.2 = i then u (p.1, j) else 0)
      (z, y) = cowt (kap q qi i j) y * (if z = i then cr d q qi u (j, y) else 0) + if y = j then cr d q qi u (z, i) else 0
    rw [cr_dn hqi hij, cowt_kap hqi (ne_of_succ hij)]
  wt h u := cr_wt q qi h u

theorem isHom_cr' (hqi : q * qi = 1) :
    IsHom (tens q qi (letter (R := R) (d := d)) dletter) (tens q qi dletter letter) (cr d qi q) where
  up i j hij u := funext fun ⟨z, y⟩ => by
    have h := cr_dn (d := d) (show qi * q = 1 by rw [mul_comm, hqi]) hij u z y
    simp only [← cowt_kap hqi (ne_of_succ hij)] at h
    exact h
  dn i j hij u := funext fun ⟨z, y⟩ => by
    have h := cr_up (d := d) (show qi * q = 1 by rw [mul_comm, hqi]) hij u z y
    simp only [← cowt_kap hqi (ne_of_succ hij)] at h
    exact h
  wt h u := by
    have h1 := cr_wt (d := d) qi q h (fun p => u p)
    funext ⟨z, y⟩
    change cr d qi q (fun p => h p.1 * cowt h p.2 * u p) (z, y) = cowt h z * h y * cr d qi q u (z, y)
    rw [cr_apply, cr_apply]
    by_cases hz : z = y
    · subst hz
      rw [if_pos rfl, if_pos rfl, mul_comm (cowt h z), mul_cowt, mul_sum, mul_sum, mul_sum]
      refine sum_congr rfl fun x _ => ?_
      simp only
      rw [mul_cowt]; ring
    · rw [if_neg hz, if_neg hz]; simp only; ring

end QOU.SchurWeyl.MixedTensor
