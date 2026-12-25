import HeckeTemperleyLieb.BruhatRankCriterion
import HeckeTemperleyLieb.DemazureCharacter

/-!
# Demazure operators on a product with a fundamental monomial

Let `x^C = ∏_{k ∈ C} x_k`, and let `col τ k = τ({0, …, k-1})`. For every permutation `w` and every `k`,
the set of the `τ ≤ w` (Bruhat order) with `col τ k = C` is empty or has a greatest element `m_C`, and

  `π_w (x^{{0,…,k-1}} · g) = ∑_C x^C · π_{m_C} g`    for every polynomial `g`

(`demPerm_colMon_mul`). The proof is an induction along `w ↦ s_i w`; the Bruhat order enters through
the rank functions `rk`, on which both `max(u, s_i u)` and `min(u, s_i u)` are given by monotone
formulas (`rk_star`, `rk_down`).
-/

set_option autoImplicit false

namespace Demazure

open MvPolynomial Equiv
open QOU.Hecke.SymmetricCoxeter QOU.Hecke.Inversions QOU.Machinery.BruhatRank

variable {n : ℕ}

/-- The adjacent transposition of the values `i`, `i + 1`. -/
def sw (i : Fin n) : Perm (Fin (n + 1)) := swap i.castSucc i.succ

theorem sw_mul_sw_mul (i : Fin n) (u : Perm (Fin (n + 1))) : sw i * (sw i * u) = u := by
  rw [← mul_assoc, sw, swap_mul_self, one_mul]

/-- `i` stands before `i + 1`, that is `s_i u` is longer than `u`. -/
def Asc (i : Fin n) (u : Perm (Fin (n + 1))) : Prop := u⁻¹ i.castSucc < u⁻¹ i.succ

instance (i : Fin n) (u : Perm (Fin (n + 1))) : Decidable (Asc i u) :=
  inferInstanceAs (Decidable (_ < _))

/-- The longer one of `u` and `s_i u`. -/
def star (i : Fin n) (u : Perm (Fin (n + 1))) : Perm (Fin (n + 1)) := if Asc i u then sw i * u else u

/-- The shorter one of `u` and `s_i u`. -/
def down (i : Fin n) (u : Perm (Fin (n + 1))) : Perm (Fin (n + 1)) := if Asc i u then u else sw i * u

theorem asc_sw_mul (i : Fin n) (u : Perm (Fin (n + 1))) : Asc i (sw i * u) ↔ ¬ Asc i u := by
  have hne : u⁻¹ i.castSucc ≠ u⁻¹ i.succ := u⁻¹.injective.ne (Fin.castSucc_lt_succ (i := i)).ne
  simp only [Asc, sw, mul_inv_rev, swap_inv, Perm.mul_apply, swap_apply_left, swap_apply_right,
    not_lt]
  exact ⟨le_of_lt, fun h => lt_of_le_of_ne h hne.symm⟩

/-! ## The Bruhat order by ranks -/

/-- The Bruhat order, by the rank criterion. -/
def Le (u v : Perm (Fin (n + 1))) : Prop := ∀ p m, rk v p m ≤ rk u p m

theorem Le.refl (u : Perm (Fin (n + 1))) : Le u u := fun _ _ => le_rfl

theorem Le.trans {u v w : Perm (Fin (n + 1))} (h : Le u v) (h' : Le v w) : Le u w :=
  fun p m => (h' p m).trans (h p m)

theorem rk_min (u : Perm (Fin (n + 1))) (p m : ℕ) : rk u p m = rk u (min p (n + 1)) (min m (n + 1)) := by
  unfold rk
  refine Finset.sum_congr rfl fun x _ => ?_
  have h1 := x.isLt
  have h2 := (u x).isLt
  congr 1
  simp only [lt_min_iff, h1, h2, and_true]

theorem le_iff_fin {u v : Perm (Fin (n + 1))} :
    Le u v ↔ ∀ p m : Fin (n + 2), rk v p m ≤ rk u p m := by
  refine ⟨fun h p m => h p m, fun h p m => ?_⟩
  rw [rk_min v, rk_min u]
  exact h ⟨min p (n + 1), by omega⟩ ⟨min m (n + 1), by omega⟩

instance (u v : Perm (Fin (n + 1))) : Decidable (Le u v) := decidable_of_iff _ le_iff_fin.symm

/-- The rank function counts positions of small values. -/
theorem rk_eq_inv (u : Perm (Fin (n + 1))) (p m : ℕ) :
    rk u p m = ∑ y : Fin (n + 1), if ((u⁻¹ y : Fin (n + 1)) : ℕ) < p ∧ (y : ℕ) < m then 1 else 0 := by
  rw [← Equiv.sum_comp u fun y => if ((u⁻¹ y : Fin (n + 1)) : ℕ) < p ∧ (y : ℕ) < m then 1 else 0]
  simp [rk]

theorem rk_sw_of_ne (u : Perm (Fin (n + 1))) (i : Fin n) (p m : ℕ) (hm : m ≠ (i : ℕ) + 1) :
    rk (sw i * u) p m = rk u p m := by
  rw [rk_eq_inv, rk_eq_inv, ← Equiv.sum_comp (sw i)]
  refine Finset.sum_congr rfl fun y _ => ?_
  have h1 : (sw i * u)⁻¹ (sw i y) = u⁻¹ y := by simp [sw]
  have h2 : ((sw i y : Fin (n + 1)) : ℕ) < m ↔ (y : ℕ) < m := by
    unfold sw
    rcases eq_or_ne y i.castSucc with rfl | h
    · rw [swap_apply_left, Fin.val_succ, Fin.coe_castSucc]; omega
    · rcases eq_or_ne y i.succ with rfl | h'
      · rw [swap_apply_right, Fin.val_succ, Fin.coe_castSucc]; omega
      · rw [swap_apply_of_ne_of_ne h h']
  rw [h1]
  simp only [h2]

theorem rk_value_succ (u : Perm (Fin (n + 1))) (p : ℕ) (a : Fin (n + 1)) :
    rk u p (a + 1) = rk u p a + if ((u⁻¹ a : Fin (n + 1)) : ℕ) < p then 1 else 0 := by
  rw [rk_eq_inv, rk_eq_inv,
    ← Fintype.sum_ite_eq' a fun y => if ((u⁻¹ y : Fin (n + 1)) : ℕ) < p then 1 else 0,
    ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun y _ => ?_
  rcases eq_or_ne y a with rfl | h
  · simp
  · have h3 : (y : ℕ) < a + 1 ↔ (y : ℕ) < a := by
      have := Fin.val_ne_of_ne h
      omega
    simp [h, h3]

/-- At the one level that changes, `max(u, s_i u)` has the smallest rank allowed by the two
neighbouring levels, and `min(u, s_i u)` the largest. -/
theorem rk_star_down (u : Perm (Fin (n + 1))) (i : Fin n) (p : ℕ) :
    rk (star i u) p (i + 1) = max (rk u p i) (rk u p (i + 2) - 1) ∧
      rk (down i u) p (i + 1) = min (rk u p i + 1) (rk u p (i + 2)) := by
  have key : ∀ v : Perm (Fin (n + 1)), Asc i v →
      rk (sw i * v) p (i + 1) = max (rk v p i) (rk v p (i + 2) - 1) ∧
        rk v p (i + 1) = min (rk v p i + 1) (rk v p (i + 2)) := fun v hv => by
    have h1 := rk_value_succ v p i.castSucc
    have h2 := rk_value_succ v p i.succ
    have h3 := rk_value_succ (sw i * v) p i.castSucc
    have h4 : (sw i * v)⁻¹ i.castSucc = v⁻¹ i.succ := by simp [sw]
    rw [h4, Fin.coe_castSucc, rk_sw_of_ne v i p i (by omega)] at h3
    rw [Fin.coe_castSucc] at h1
    rw [Fin.val_succ, show (i : ℕ) + 1 + 1 = i + 2 from rfl] at h2
    have hv' : ((v⁻¹ i.castSucc : Fin (n + 1)) : ℕ) < (v⁻¹ i.succ : Fin (n + 1)) := hv
    split_ifs at h1 h2 h3 <;> omega
  by_cases h : Asc i u
  · rw [star, if_pos h, down, if_pos h]
    exact key u h
  · have h' := key (sw i * u) ((asc_sw_mul i u).2 h)
    rw [sw_mul_sw_mul, rk_sw_of_ne u i p i (by omega), rk_sw_of_ne u i p (i + 2) (by omega)] at h'
    rw [star, if_neg h, down, if_neg h]
    exact h'

theorem rk_star_of_ne (u : Perm (Fin (n + 1))) (i : Fin n) (p m : ℕ) (hm : m ≠ (i : ℕ) + 1) :
    rk (star i u) p m = rk u p m := by
  unfold star; split_ifs
  · exact rk_sw_of_ne u i p m hm
  · rfl

theorem rk_down_of_ne (u : Perm (Fin (n + 1))) (i : Fin n) (p m : ℕ) (hm : m ≠ (i : ℕ) + 1) :
    rk (down i u) p m = rk u p m := by
  unfold down; split_ifs
  · rfl
  · exact rk_sw_of_ne u i p m hm

theorem Le.star {u v : Perm (Fin (n + 1))} (h : Le u v) (i : Fin n) : Le (star i u) (star i v) :=
  fun p m => by
    by_cases hm : m = (i : ℕ) + 1
    · subst hm
      rw [(rk_star_down u i p).1, (rk_star_down v i p).1]
      have := h p i
      have := h p (i + 2)
      omega
    · rw [rk_star_of_ne u i p m hm, rk_star_of_ne v i p m hm]; exact h p m

theorem Le.down {u v : Perm (Fin (n + 1))} (h : Le u v) (i : Fin n) : Le (down i u) (down i v) :=
  fun p m => by
    by_cases hm : m = (i : ℕ) + 1
    · subst hm
      rw [(rk_star_down u i p).2, (rk_star_down v i p).2]
      have := h p i
      have := h p (i + 2)
      omega
    · rw [rk_down_of_ne u i p m hm, rk_down_of_ne v i p m hm]; exact h p m

theorem down_le_star (i : Fin n) (u : Perm (Fin (n + 1))) : Le (down i u) (star i u) := fun p m => by
  by_cases hm : m = (i : ℕ) + 1
  · subst hm
    rw [(rk_star_down u i p).1, (rk_star_down u i p).2]
    have h1 := rk_value_succ u p i.castSucc
    have h2 := rk_value_succ u p i.succ
    rw [Fin.coe_castSucc] at h1
    rw [Fin.val_succ, show (i : ℕ) + 1 + 1 = i + 2 from rfl] at h2
    split_ifs at h1 h2 <;> omega
  · rw [rk_star_of_ne u i p m hm, rk_down_of_ne u i p m hm]

theorem le_star (i : Fin n) (u : Perm (Fin (n + 1))) : Le u (star i u) := by
  by_cases h : Asc i u
  · simpa [down, h] using down_le_star i u
  · rw [star, if_neg h]; exact Le.refl u

theorem eq_one_of_le_one {u : Perm (Fin (n + 1))} (h : Le u 1) : u = 1 := by
  have key : ∀ x : Fin (n + 1), u x ≤ x := fun x => by
    by_contra hx
    have h1 := h (x + 1) (x + 1)
    rw [rk_succ u x (x + 1) x.isLt, rk_succ 1 x (x + 1) x.isLt] at h1
    have h2 : rk u x (x + 1) ≤ rk (1 : Perm (Fin (n + 1))) x (x + 1) := by
      unfold rk
      refine Finset.sum_le_sum fun y _ => ?_
      by_cases hy : (y : ℕ) < x
      · have : (y : ℕ) < x + 1 := by omega
        simp only [hy, Perm.coe_one, id_eq, this, true_and, if_true]
        split_ifs <;> simp
      · simp [hy]
    have h3 : ¬ ((u x : Fin (n + 1)) : ℕ) < x + 1 := by
      have : x < u x := not_le.1 hx
      have : (x : ℕ) < u x := this
      omega
    simp only [Fin.eta, h3, if_false, Perm.coe_one, id_eq, Nat.lt_succ_self, if_true] at h1
    omega
  have hs : ∑ x : Fin (n + 1), ((u x : Fin (n + 1)) : ℕ) = ∑ x : Fin (n + 1), (x : ℕ) :=
    Equiv.sum_comp u fun x => (x : ℕ)
  have hk : ∀ x ∈ Finset.univ, ((u x : Fin (n + 1)) : ℕ) ≤ (x : ℕ) := fun x _ => key x
  have := (Finset.sum_eq_sum_iff_of_le hk).1 hs
  exact Equiv.ext fun x => Fin.ext (this x (Finset.mem_univ x))

/-! ## The operators along `u ↦ s_i u` -/

theorem length_sw_mul (i : Fin n) (u : Perm (Fin (n + 1))) (h : Asc i u) :
    (permCoxeterSystem n).length (sw i * u) = (permCoxeterSystem n).length u + 1 := by
  have h1 := (length_mul_swap_eq_succ_iff u⁻¹ i).2 h
  have h2 : u⁻¹ * swap i.castSucc i.succ = (sw i * u)⁻¹ := by simp [sw]
  rwa [h2, CoxeterSystem.length_inv, CoxeterSystem.length_inv] at h1

theorem demPerm_sw_mul {i : Fin n} {u : Perm (Fin (n + 1))} (h : Asc i u)
    (f : MvPolynomial (Fin (n + 1)) ℤ) :
    demPerm (sw i * u) f = dem i.castSucc i.succ (demPerm u f) := by
  obtain ⟨l, hl, hu⟩ := (permCoxeterSystem n).exists_reduced_word' u
  have hprod : (permCoxeterSystem n).wordProd (i :: l) = sw i * u := by
    rw [CoxeterSystem.wordProd_cons, ← hu, permCoxeterSystem_simple', sw]
  have hred : (permCoxeterSystem n).IsReduced (i :: l) := by
    rw [CoxeterSystem.IsReduced, hprod, length_sw_mul i u h, hu,
      show (permCoxeterSystem n).length _ = _ from hl, List.length_cons]
  rw [← hprod, ← demWord_eq_demPerm hred, demWord, demWord_eq_demPerm hl, ← hu]

theorem demPerm_one (f : MvPolynomial (Fin (n + 1)) ℤ) : demPerm 1 f = f := by
  have h : (permCoxeterSystem n).IsReduced ([] : List (Fin n)) := by simp [CoxeterSystem.IsReduced]
  have h1 := demWord_eq_demPerm h f
  rw [CoxeterSystem.wordProd_nil] at h1
  rw [← h1, demWord]

/-- `π_i π_u = π_{max(u, s_i u)}`. -/
theorem dem_demPerm (i : Fin n) (u : Perm (Fin (n + 1))) (f : MvPolynomial (Fin (n + 1)) ℤ) :
    dem i.castSucc i.succ (demPerm u f) = demPerm (star i u) f := by
  by_cases h : Asc i u
  · rw [star, if_pos h, demPerm_sw_mul h]
  · have h1 := demPerm_sw_mul ((asc_sw_mul i u).2 h) f
    rw [sw_mul_sw_mul] at h1
    rw [star, if_neg h, h1, dem_dem (castSucc_ne_succ' i)]

/-- Every property that holds at `1` and passes from `u` to a longer `s_i u` holds everywhere. -/
theorem perm_induction {P : Perm (Fin (n + 1)) → Prop} (h1 : P 1)
    (hs : ∀ i u, Asc i u → P u → P (sw i * u)) (u : Perm (Fin (n + 1))) : P u := by
  obtain ⟨l, hl, hu⟩ := (permCoxeterSystem n).exists_reduced_word' u
  induction l generalizing u with
  | nil => rw [CoxeterSystem.wordProd_nil] at hu; exact hu ▸ h1
  | cons i l ih =>
    have hl' : (permCoxeterSystem n).IsReduced l := by simpa using hl.drop 1
    rw [CoxeterSystem.wordProd_cons, permCoxeterSystem_simple'] at hu
    have h2 := ih _ hl' rfl
    set v := (permCoxeterSystem n).wordProd l
    change u = sw i * v at hu
    by_cases h : Asc i v
    · exact hu ▸ hs i v h h2
    · exfalso
      have h3 := length_sw_mul i (sw i * v) ((asc_sw_mul i v).2 h)
      have h4 : (permCoxeterSystem n).length (sw i * v) = l.length + 1 := by
        have : (permCoxeterSystem n).wordProd (i :: l) = sw i * v := by
          rw [CoxeterSystem.wordProd_cons, permCoxeterSystem_simple']; rfl
        rw [← this]; exact hl
      have h5 : (permCoxeterSystem n).length v = l.length := hl'
      rw [sw_mul_sw_mul] at h3
      omega

/-! ## Columns -/

/-- The set `u({0, …, k-1})`. -/
def col (u : Perm (Fin (n + 1))) (k : ℕ) : Finset (Fin (n + 1)) :=
  Finset.univ.filter fun y => ((u⁻¹ y : Fin (n + 1)) : ℕ) < k

/-- The monomial `x^C`. -/
noncomputable def colMon (C : Finset (Fin (n + 1))) : MvPolynomial (Fin (n + 1)) ℤ := ∏ y ∈ C, X y

/-- Exchange `i` and `i + 1` in a set. -/
def swSet (i : Fin n) (C : Finset (Fin (n + 1))) : Finset (Fin (n + 1)) := C.map (sw i).toEmbedding

theorem mem_swSet {i : Fin n} {C : Finset (Fin (n + 1))} {y : Fin (n + 1)} :
    y ∈ swSet i C ↔ sw i y ∈ C := by
  rw [swSet, Finset.mem_map_equiv]; simp [sw]

theorem swSet_swSet (i : Fin n) (C : Finset (Fin (n + 1))) : swSet i (swSet i C) = C := by
  ext y; simp [mem_swSet, sw]

theorem col_sw_mul (i : Fin n) (u : Perm (Fin (n + 1))) (k : ℕ) :
    col (sw i * u) k = swSet i (col u k) := by
  ext y; simp [mem_swSet, col, sw]

theorem act_colMon (i : Fin n) (C : Finset (Fin (n + 1))) :
    act (swap i.castSucc i.succ) (colMon C) = colMon (swSet i C) := by
  rw [colMon, map_prod, colMon, swSet, Finset.prod_map]
  exact Finset.prod_congr rfl fun y _ => act_X _ _

theorem mem_col {u : Perm (Fin (n + 1))} {k : ℕ} {y : Fin (n + 1)} :
    y ∈ col u k ↔ ((u⁻¹ y : Fin (n + 1)) : ℕ) < k := by simp [col]

/-- `i ∈ C` and `i + 1 ∉ C` forces `i` before `i + 1`. -/
theorem asc_of_col {i : Fin n} {u : Perm (Fin (n + 1))} {k : ℕ} (h : i.castSucc ∈ col u k)
    (h' : i.succ ∉ col u k) : Asc i u := by
  rw [mem_col] at h h'
  exact Fin.lt_def.2 (by omega)

theorem not_asc_of_col {i : Fin n} {u : Perm (Fin (n + 1))} {k : ℕ} (h : i.castSucc ∉ col u k)
    (h' : i.succ ∈ col u k) : ¬ Asc i u := by
  rw [mem_col] at h h'
  exact fun h2 => by have := Fin.lt_def.1 h2; omega

theorem swSet_eq_self {i : Fin n} {C : Finset (Fin (n + 1))} (h : i.castSucc ∈ C ↔ i.succ ∈ C) :
    swSet i C = C := by
  ext y
  rw [mem_swSet, sw]
  rcases eq_or_ne y i.castSucc with rfl | h1
  · rw [swap_apply_left]; exact h.symm
  · rcases eq_or_ne y i.succ with rfl | h2
    · rw [swap_apply_right]; exact h
    · rw [swap_apply_of_ne_of_ne h1 h2]

/-- `x_{i+1} x^C = x_i x^{s_i C}` when `i ∈ C` and `i + 1 ∉ C`. -/
theorem X_mul_colMon {i : Fin n} {C : Finset (Fin (n + 1))} (h : i.castSucc ∈ C) (h' : i.succ ∉ C) :
    (X i.succ : MvPolynomial (Fin (n + 1)) ℤ) * colMon C = X i.castSucc * colMon (swSet i C) := by
  have h1 : i.succ ∉ C.erase i.castSucc := fun hc => h' (Finset.mem_of_mem_erase hc)
  have h2 : swSet i C = insert i.succ (C.erase i.castSucc) := by
    ext y
    rw [mem_swSet, sw, Finset.mem_insert, Finset.mem_erase]
    have hne := castSucc_ne_succ' i
    rcases eq_or_ne y i.castSucc with rfl | h3
    · simp [swap_apply_left, h', hne]
    · rcases eq_or_ne y i.succ with rfl | h4
      · simp [swap_apply_right, h]
      · simp [swap_apply_of_ne_of_ne h3 h4, h3, h4]
  rw [h2, colMon, colMon, Finset.prod_insert h1, ← Finset.mul_prod_erase C _ h]
  ring

theorem dem_colMon_sym {i : Fin n} {C : Finset (Fin (n + 1))} (h : i.castSucc ∈ C ↔ i.succ ∈ C)
    (G : MvPolynomial (Fin (n + 1)) ℤ) :
    dem i.castSucc i.succ (colMon C * G) = colMon C * dem i.castSucc i.succ G := by
  refine dem_unique (castSucc_ne_succ' i) ?_
  rw [map_mul, act_colMon, swSet_eq_self h]
  linear_combination colMon C * dem_spec i.castSucc i.succ G

theorem dem_colMon_low {i : Fin n} {C : Finset (Fin (n + 1))} (h : i.castSucc ∈ C) (h' : i.succ ∉ C)
    (G : MvPolynomial (Fin (n + 1)) ℤ) :
    dem i.castSucc i.succ (colMon C * G) =
      colMon C * G + colMon (swSet i C) * dem i.castSucc i.succ G := by
  refine dem_unique (castSucc_ne_succ' i) ?_
  rw [map_mul, act_colMon]
  linear_combination colMon (swSet i C) * dem_spec i.castSucc i.succ G - G * X_mul_colMon h h'

theorem dem_colMon_high {i : Fin n} {C : Finset (Fin (n + 1))} (h : i.castSucc ∉ C) (h' : i.succ ∈ C)
    {G : MvPolynomial (Fin (n + 1)) ℤ} (hG : dem i.castSucc i.succ G = G) :
    dem i.castSucc i.succ (colMon C * G) = 0 := by
  refine dem_unique (castSucc_ne_succ' i) ?_
  have h1 : act (swap i.castSucc i.succ) G = G := by
    have := swap_dem (castSucc_ne_succ' i) G
    rwa [hG] at this
  have h2 := X_mul_colMon (i := i) (C := swSet i C) (by simpa [mem_swSet, sw] using h')
    (by simpa [mem_swSet, sw] using h)
  rw [swSet_swSet] at h2
  rw [map_mul, act_colMon, h1]
  linear_combination G * h2

/-! ## The expansion -/

theorem star_down (i : Fin n) (u : Perm (Fin (n + 1))) : star i (down i u) = star i u := by
  by_cases h : Asc i u
  · rw [down, if_pos h]
  · rw [down, if_neg h, star, if_pos ((asc_sw_mul i u).2 h), sw_mul_sw_mul, star, if_neg h]

/-- **A Demazure operator on `x₀ ⋯ x_{k-1} · g`.** `S` is the set of the `C = τ({0,…,k-1})` with `τ ≤ w`,
and `m C` is the greatest such `τ`. -/
theorem demPerm_colMon_mul (k : ℕ) (w : Perm (Fin (n + 1))) :
    ∃ (S : Finset (Finset (Fin (n + 1)))) (m : Finset (Fin (n + 1)) → Perm (Fin (n + 1))),
      (∀ C, C ∈ S ↔ ∃ τ, Le τ w ∧ col τ k = C) ∧
      (∀ C ∈ S, Le (m C) w ∧ col (m C) k = C ∧ ∀ τ, Le τ w → col τ k = C → Le τ (m C)) ∧
      ∀ g, demPerm w (colMon (col 1 k) * g) = ∑ C ∈ S, colMon C * demPerm (m C) g := by
  induction w using perm_induction with
  | h1 =>
    refine ⟨{col 1 k}, fun _ => 1, fun C => ?_, fun C hC => ?_, fun g => ?_⟩
    · rw [Finset.mem_singleton]
      constructor
      · rintro rfl; exact ⟨1, Le.refl 1, rfl⟩
      · rintro ⟨τ, hτ, rfl⟩; rw [eq_one_of_le_one hτ]
    · exact ⟨Le.refl 1, (Finset.mem_singleton.1 hC).symm, fun τ hτ _ => hτ⟩
    · rw [Finset.sum_singleton, demPerm_one, demPerm_one]
  | hs i w hw ih =>
    obtain ⟨S, m, hS, hm, hg⟩ := ih
    have hW : star i w = sw i * w := if_pos hw
    have hD : down i (sw i * w) = w := by
      rw [down, if_neg fun h => (asc_sw_mul i w).1 h hw, sw_mul_sw_mul]
    have hwW : Le w (sw i * w) := hW ▸ le_star i w
    have hdown : ∀ {τ}, Le τ (sw i * w) → Le (down i τ) w := fun h => hD ▸ h.down i
    let a := i.castSucc
    let b := i.succ
    let S0 := S.filter fun C => a ∈ C ↔ b ∈ C
    let Sa := S.filter fun C => a ∈ C ∧ b ∉ C
    let Sb := S.filter fun C => a ∉ C ∧ b ∈ C
    have hsa : ∀ C : Finset (Fin (n + 1)), a ∈ swSet i C ↔ b ∈ C := fun C => by simp [a, b, mem_swSet, sw]
    have hsb : ∀ C : Finset (Fin (n + 1)), b ∈ swSet i C ↔ a ∈ C := fun C => by simp [a, b, mem_swSet, sw]
    -- the three kinds of `τ ≤ s_i w`
    have h0 : ∀ {τ C}, Le τ (sw i * w) → col τ k = C → (a ∈ C ↔ b ∈ C) →
        C ∈ S ∧ Le τ (star i (m C)) := fun {τ C} hτ hC h => by
      have hc : col (down i τ) k = C := by
        unfold down; split_ifs
        · exact hC
        · rw [col_sw_mul, hC, swSet_eq_self h]
      have hmem : C ∈ S := (hS C).2 ⟨_, hdown hτ, hc⟩
      refine ⟨hmem, (le_star i τ).trans ?_⟩
      rw [← star_down]
      exact ((hm C hmem).2.2 _ (hdown hτ) hc).star i
    have ha : ∀ {τ C}, Le τ (sw i * w) → col τ k = C → a ∈ C → b ∉ C → C ∈ S ∧ Le τ (m C) :=
      fun {τ C} hτ hC h h' => by
      have hd : down i τ = τ := if_pos (asc_of_col (hC.symm ▸ h) (hC.symm ▸ h'))
      have hle : Le τ w := hd ▸ hdown hτ
      have hmem : C ∈ S := (hS C).2 ⟨_, hle, hC⟩
      exact ⟨hmem, (hm C hmem).2.2 _ hle hC⟩
    have hb : ∀ {τ C}, Le τ (sw i * w) → col τ k = C → a ∉ C → b ∈ C →
        swSet i C ∈ S ∧ Le τ (star i (m (swSet i C))) := fun {τ C} hτ hC h h' => by
      have hd : down i τ = sw i * τ := if_neg (not_asc_of_col (hC.symm ▸ h) (hC.symm ▸ h'))
      have hc : col (down i τ) k = swSet i C := by rw [hd, col_sw_mul, hC]
      have hmem : swSet i C ∈ S := (hS _).2 ⟨_, hdown hτ, hc⟩
      refine ⟨hmem, (le_star i τ).trans ?_⟩
      rw [← star_down]
      exact ((hm _ hmem).2.2 _ (hdown hτ) hc).star i
    have hstar : ∀ {C}, C ∈ S → a ∈ C → b ∉ C → col (star i (m C)) k = swSet i C := fun {C} hC h h' => by
      have hc := (hm C hC).2.1
      rw [star, if_pos (asc_of_col (hc.symm ▸ h) (hc.symm ▸ h')), col_sw_mul, hc]
    have hstar0 : ∀ {C}, C ∈ S → (a ∈ C ↔ b ∈ C) → col (star i (m C)) k = C := fun {C} hC h => by
      have hc := (hm C hC).2.1
      unfold star; split_ifs
      · rw [col_sw_mul, hc, swSet_eq_self h]
      · exact hc
    have hleW : ∀ {C}, C ∈ S → Le (star i (m C)) (sw i * w) := fun {C} hC =>
      hW ▸ (hm C hC).1.star i
    let m' : Finset (Fin (n + 1)) → Perm (Fin (n + 1)) := fun C =>
      if a ∈ C then (if b ∈ C then star i (m C) else m C)
      else (if b ∈ C then star i (m (swSet i C)) else star i (m C))
    have hchar : ∀ C, C ∈ S0 ∪ (Sa ∪ Sa.image (swSet i)) ↔
        (C ∈ S ∧ (a ∈ C ↔ b ∈ C)) ∨ (C ∈ S ∧ a ∈ C ∧ b ∉ C) ∨ (swSet i C ∈ S ∧ a ∉ C ∧ b ∈ C) := fun C => by
      simp only [Finset.mem_union, Finset.mem_image, S0, Sa, Finset.mem_filter]
      refine or_congr Iff.rfl (or_congr Iff.rfl ⟨?_, fun h => ⟨swSet i C, ?_, swSet_swSet i C⟩⟩)
      · rintro ⟨D, hD', rfl⟩
        rw [swSet_swSet, hsa, hsb]; exact ⟨hD'.1, hD'.2.2, hD'.2.1⟩
      · rw [hsa, hsb]; exact ⟨h.1, h.2.2, h.2.1⟩
    refine ⟨S0 ∪ (Sa ∪ Sa.image (swSet i)), m', fun C => ?_, fun C hC => ?_, fun g => ?_⟩
    · rw [hchar]
      constructor
      · rintro (⟨h, -⟩ | ⟨h, -⟩ | ⟨h, h1, h2⟩)
        · exact ⟨m C, (hm C h).1.trans hwW, (hm C h).2.1⟩
        · exact ⟨m C, (hm C h).1.trans hwW, (hm C h).2.1⟩
        · refine ⟨star i (m (swSet i C)), hleW h, ?_⟩
          rw [hstar h ((hsa C).2 h2) (fun h3 => h1 ((hsb C).1 h3)), swSet_swSet]
      · rintro ⟨τ, hτ, hC⟩
        by_cases h1 : a ∈ C <;> by_cases h2 : b ∈ C
        · exact Or.inl ⟨(h0 hτ hC (iff_of_true h1 h2)).1, iff_of_true h1 h2⟩
        · exact Or.inr (Or.inl ⟨(ha hτ hC h1 h2).1, h1, h2⟩)
        · exact Or.inr (Or.inr ⟨(hb hτ hC h1 h2).1, h1, h2⟩)
        · exact Or.inl ⟨(h0 hτ hC (iff_of_false h1 h2)).1, iff_of_false h1 h2⟩
    · rw [hchar] at hC
      by_cases h1 : a ∈ C <;> by_cases h2 : b ∈ C
      · have h3 : a ∈ C ↔ b ∈ C := iff_of_true h1 h2
        have hS' : C ∈ S := by tauto
        rw [show m' C = star i (m C) by simp [m', h1, h2]]
        exact ⟨hleW hS', hstar0 hS' h3, fun τ hτ hc => (h0 hτ hc h3).2⟩
      · have hS' : C ∈ S := by tauto
        rw [show m' C = m C by simp [m', h1, h2]]
        exact ⟨(hm C hS').1.trans hwW, (hm C hS').2.1, fun τ hτ hc => (ha hτ hc h1 h2).2⟩
      · have hS' : swSet i C ∈ S := by tauto
        rw [show m' C = star i (m (swSet i C)) by simp [m', h1, h2]]
        refine ⟨hleW hS', ?_, fun τ hτ hc => (hb hτ hc h1 h2).2⟩
        rw [hstar hS' ((hsa C).2 h2) (fun h3 => h1 ((hsb C).1 h3)), swSet_swSet]
      · have h3 : a ∈ C ↔ b ∈ C := iff_of_false h1 h2
        have hS' : C ∈ S := by tauto
        rw [show m' C = star i (m C) by simp [m', h1, h2]]
        exact ⟨hleW hS', hstar0 hS' h3, fun τ hτ hc => (h0 hτ hc h3).2⟩
    · have hd1 : Disjoint S0 (Sa ∪ Sa.image (swSet i)) := by
        refine Finset.disjoint_left.2 fun C h h' => ?_
        rw [Finset.mem_filter] at h
        rcases Finset.mem_union.1 h' with h' | h'
        · have := (Finset.mem_filter.1 h').2; tauto
        · obtain ⟨D, hD', rfl⟩ := Finset.mem_image.1 h'
          have := (Finset.mem_filter.1 hD').2
          rw [hsa, hsb] at h; tauto
      have hd2 : Disjoint Sa (Sa.image (swSet i)) := by
        refine Finset.disjoint_left.2 fun C h h' => ?_
        obtain ⟨D, hD', rfl⟩ := Finset.mem_image.1 h'
        have h3 := (Finset.mem_filter.1 hD').2
        have h4 := (Finset.mem_filter.1 h).2
        rw [hsa, hsb] at h4; tauto
      have hinj : Set.InjOn (swSet i) (Sa : Set (Finset (Fin (n + 1)))) := fun C _ D _ h => by
        rw [← swSet_swSet i C, h, swSet_swSet]
      have hsplit : S = S0 ∪ (Sa ∪ Sb) := by
        ext C; simp only [S0, Sa, Sb, Finset.mem_union, Finset.mem_filter]; tauto
      have hd3 : Disjoint S0 (Sa ∪ Sb) := by
        refine Finset.disjoint_left.2 fun C h h' => ?_
        simp only [S0, Sa, Sb, Finset.mem_union, Finset.mem_filter] at h h'; tauto
      have hd4 : Disjoint Sa Sb := by
        refine Finset.disjoint_left.2 fun C h h' => ?_
        simp only [Sa, Sb, Finset.mem_filter] at h h'; tauto
      have hadd : ∀ (T : Finset (Finset (Fin (n + 1)))) (f : Finset (Fin (n + 1)) →
          MvPolynomial (Fin (n + 1)) ℤ), dem i.castSucc i.succ (∑ C ∈ T, f C) =
            ∑ C ∈ T, dem i.castSucc i.succ (f C) := fun T f => by
        refine dem_unique (castSucc_ne_succ' i) ?_
        rw [Finset.mul_sum, map_sum, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
        exact Finset.sum_congr rfl fun C _ => dem_spec _ _ _
      rw [demPerm_sw_mul hw, hg, hadd, Finset.sum_union hd1, Finset.sum_union hd2,
        Finset.sum_image hinj]
      conv_lhs => rw [hsplit]
      rw [Finset.sum_union hd3, Finset.sum_union hd4, Finset.sum_eq_zero (s := Sb), add_zero,
        ← Finset.sum_add_distrib]
      · congr 1
        · refine Finset.sum_congr rfl fun C hC => ?_
          have h := (Finset.mem_filter.1 hC).2
          have h3 : m' C = star i (m C) := by
            by_cases h1 : a ∈ C
            · simp [m', h1, h.1 h1]
            · have h2 : b ∉ C := fun h2 => h1 (h.2 h2)
              simp [m', h1, h2]
          rw [dem_colMon_sym h, dem_demPerm, h3]
        · refine Finset.sum_congr rfl fun C hC => ?_
          have h := (Finset.mem_filter.1 hC).2
          have h3 : m' C = m C := by simp [m', h.1, h.2]
          have h4 : m' (swSet i C) = star i (m C) := by
            simp only [m', hsa, hsb, h.1, h.2, if_false, if_true, swSet_swSet]
          rw [dem_colMon_low h.1 h.2, dem_demPerm, h3, h4]
      · intro C hC
        have h := (Finset.mem_filter.1 hC)
        refine dem_colMon_high h.2.1 h.2.2 ?_
        have hc := (hm C h.1).2.1
        rw [dem_demPerm, star, if_neg (not_asc_of_col (hc.symm ▸ h.2.1) (hc.symm ▸ h.2.2))]

end Demazure
