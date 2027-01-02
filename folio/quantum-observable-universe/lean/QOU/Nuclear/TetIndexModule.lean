import MathlibExt.TetrahedronIndex.Module
import QOU.Nuclear.TetIndexTriality

/-!
# The tetrahedron index `I_Δ` is a `q`-positive tetrahedron index

`tetIndex R` is the tetrahedron index `I_Δ` with coefficients in a commutative ring `R`, as a
function `ℤ → ℤ → R((q^{1/2}))`. Its coefficients are the integers `TetIndexDegree.tetCoeff`.

* `tetIndex_mem`: `I_Δ` is a `q`-positive tetrahedron index.
* `isUnit_tetIndex`: `I_Δ(0,0)` is a unit of `R[[q]]`.

`BraidKnotOctonion/TetrahedronIndexModule.lean` uses both for Garoufalidis's Theorem 3.2.

*Proof.* The two recursions for `I_Δ` are `Fc_rec1` and `Fc_rec2`, read coefficient by coefficient.
Its degree is never negative (`tet_degree_bound_proved`) and `I_Δ(0,0)` has constant term `1`, so it
is a unit of `R[[q]]`. The rest is the general theory in `MathlibExt/TetrahedronIndex`. ∎

-- Ref: [garoufalidis2012] Garoufalidis, arXiv 1208.1663, Theorem 3.2.
-/

namespace QOU.QBeta.TetIndexModule

open HahnSeries TetrahedronIndex QOU.QBeta.TetIndexDegree QOU.QBeta.TetIndexTriality

variable (R : Type*) [CommRing R]

/-- The tetrahedron index `I_Δ(m,e)`, with coefficients in `R`. -/
noncomputable def tetIndex (m e : ℤ) : HahnSeries ℤ R :=
  ofSuppBddBelow (fun k => (tetCoeff m e k : R)) ⟨0, fun k hk => by
    by_contra h
    refine hk ?_
    simp only
    rw [tet_degree_bound_proved m e k (lt_of_lt_of_le (not_le.1 h) (deg2_nonneg m e)),
      Int.cast_zero]⟩

theorem coeff_tetIndex (m e k : ℤ) : (tetIndex R m e).coeff k = (tetCoeff m e k : R) := rfl

theorem tetCoeff_rec1 (m e k : ℤ) :
    tetCoeff (m + 1) e (k - e) + tetCoeff m (e + 1) (k + m) = tetCoeff m e k := by
  rw [tetCoeff_eq, tetCoeff_eq, tetCoeff_eq,
    show k - e + e * (m + 1) = k + e * m by ring,
    show k + m + (e + 1) * m = k + e * m + 2 * m by ring]
  by_cases h : Even (k + e * m)
  · rw [if_pos h, if_pos h, if_pos (h.add (even_two_mul m)), Fc_rec1 m e,
      Int.add_mul_ediv_left _ _ (by norm_num)]
  · rw [if_neg h, if_neg h, if_neg fun h' => h ((Int.even_add.1 h').2 (even_two_mul m)), add_zero]

theorem tetCoeff_rec2 (m e k : ℤ) :
    tetCoeff (m - 1) e (k - e) + tetCoeff m (e - 1) (k + m) = tetCoeff m e k := by
  rw [tetCoeff_eq, tetCoeff_eq, tetCoeff_eq,
    show k - e + e * (m - 1) = k + e * m + 2 * -e by ring,
    show k + m + (e - 1) * m = k + e * m by ring]
  by_cases h : Even (k + e * m)
  · rw [if_pos h, if_pos h, if_pos (h.add (even_two_mul _)), Fc_rec2 m e,
      Int.add_mul_ediv_left _ _ (by norm_num), sub_eq_add_neg _ e]
  · rw [if_neg h, if_neg h, if_neg fun h' => h ((Int.even_add.1 h').2 (even_two_mul _)), add_zero]

/-- **`I_Δ` is a `q`-positive tetrahedron index.** -/
theorem tetIndex_mem : tetIndex R ∈ positiveIndices R := by
  refine ⟨⟨⟨fun m e => ?_, fun m e => ?_⟩, fun m e => mem_qLaurent.2 fun k hk => ?_⟩,
    fun m e k hk => ?_⟩
  · ext k
    rw [coeff_sub, coeff_add, coeff_pw_mul, coeff_pw_mul, sub_neg_eq_add, coeff_tetIndex,
      coeff_tetIndex, coeff_tetIndex, ← tetCoeff_rec1 m e k, Int.cast_add, sub_self, coeff_zero]
  · ext k
    rw [coeff_sub, coeff_add, coeff_pw_mul, coeff_pw_mul, sub_neg_eq_add, coeff_tetIndex,
      coeff_tetIndex, coeff_tetIndex, ← tetCoeff_rec2 m e k, Int.cast_add, sub_self, coeff_zero]
  · rw [coeff_pw_mul, sub_neg_eq_add, coeff_tetIndex, tetCoeff_eq, if_neg, Int.cast_zero]
    rw [show k + e * m + e * m = k + 2 * (e * m) by ring]
    exact fun h => hk ((Int.even_add.1 h).2 (even_two_mul _))
  · rw [coeff_tetIndex, tet_degree_bound_proved m e k (lt_of_lt_of_le hk (deg2_nonneg m e)),
      Int.cast_zero]

/-- `I_Δ(0,0)` is a unit of `R[[q]]`. -/
theorem isUnit_tetIndex :
    IsUnit (⟨tetIndex R 0 0, positive_zero_zero (tetIndex_mem R)⟩ : qPower R) :=
  isUnit_qPower (by
    have := tet_cone_lead 0 0 le_rfl le_rfl
    simp only [mul_zero, neg_zero] at this
    rw [coeff_tetIndex, this, Int.cast_one])

/-- The coefficient of `t^k` in `I_Δ(m,e)` is that of the defining sum, cut at any `N` past `cut m e k`: the terms beyond start
above `t^k`. Here `1/(q)_n` is the power series `iqp n`, and `q = t²`. -/
theorem tetCoeff_eq_sum (m e k : ℤ) {N : ℕ} (hN : cut m e k ≤ N) :
    tetCoeff m e k = ∑ n ∈ Finset.range N,
      if 0 ≤ (n : ℤ) + e ∧ start m e n ≤ k ∧ Even (k - start m e n) then
        (-1) ^ n * PowerSeries.coeff ((k - start m e n) / 2).toNat (iqp n * iqp ((n : ℤ) + e).toNat) else 0 := by
  have h : tetCoeff m e k = ∑ n ∈ Finset.range N, summand m e k n := by
    refine Finset.sum_subset (Finset.range_mono hN) fun n _ hn => ?_
    rw [Finset.mem_range, not_lt] at hn
    rw [summand, if_neg fun h => absurd h.2.1 (not_le.2 (summand_start_gt m e k n hn))]
  rw [h]
  exact Finset.sum_congr rfl fun n _ => by rw [summand, conv_eq]

/-- **Triality of the tetrahedron index**, every item of `prop:tetrahedron-index-triality`: the definition of the
coefficients, (a) the two recursions, (b) a solution of the recursions in `q` that vanishes at `(0,0)` and `(0,1)` is zero,
(c) `I(m,e) = (-t)^{-e} I(e,-e-m)`. -/
theorem tetrahedron_index_triality :
    (∀ (m e k : ℤ) (N : ℕ), cut m e k ≤ N → tetCoeff m e k = ∑ n ∈ Finset.range N,
      if 0 ≤ (n : ℤ) + e ∧ start m e n ≤ k ∧ Even (k - start m e n) then
        (-1) ^ n * PowerSeries.coeff ((k - start m e n) / 2).toNat (iqp n * iqp ((n : ℤ) + e).toNat) else 0) ∧
    (∀ m e k : ℤ, tetCoeff m e k = tetCoeff (m + 1) e (k - e) + tetCoeff m (e + 1) (k + m) ∧
      tetCoeff m e k = tetCoeff (m - 1) e (k - e) + tetCoeff m (e - 1) (k + m)) ∧
    (∀ f : ℤ → ℤ → ℤ → ℤ, (∀ m e j, f m e j = f (m + 1) e j + f m (e + 1) (j + m)) →
      (∀ m e j, f m e j = f (m - 1) e (j - e) + f m (e - 1) j) →
      (∀ j, f 0 0 j = 0) → (∀ j, f 0 1 j = 0) → ∀ m e j, f m e j = 0) ∧
    ∀ m e k : ℤ, tetCoeff m e k = (-1) ^ e.natAbs * tetCoeff e (-e - m) (k + e) :=
  ⟨fun m e k _ hN => tetCoeff_eq_sum m e k hN, fun m e k => ⟨(tetCoeff_rec1 m e k).symm, (tetCoeff_rec2 m e k).symm⟩,
    fun _ h1 h2 h00 h01 => unique_of_rec h1 h2 h00 h01, triality_holds⟩

/-- **The degree of the tetrahedron index**, every item of `prop:tetrahedron-index-degree`: (a) `d ≥ 0` and the coefficients
below `d(m,e)` vanish, so that no negative power occurs, (b) the leading coefficient on the cone `m ≤ 0 ≤ e`, (c) the parity,
and the formula for `d` on the three cones. -/
theorem tetrahedron_index_degree :
    let d := fun m e : ℤ => max m 0 * max (m + e) 0 + max (-m) 0 * max e 0 + max (-e) 0 * max (-e - m) 0 + max 0 (max m (-e))
    (∀ m e : ℤ, 0 ≤ d m e ∧ (∀ k < d m e, tetCoeff m e k = 0) ∧ ∀ k < 0, tetCoeff m e k = 0) ∧
    (∀ m e : ℤ, m ≤ 0 → 0 ≤ e → d m e = -(m * e) ∧ tetCoeff m e (-(m * e)) = 1) ∧
    (∀ m e k : ℤ, Odd (k + e * m) → tetCoeff m e k = 0) ∧
    ∀ m e : ℤ, (m ≤ 0 ∧ 0 ≤ e ∧ d m e = -(m * e)) ∨ (e ≤ 0 ∧ e + m ≤ 0 ∧ d m e = e * (e + m) - e) ∨
      (0 ≤ m ∧ 0 ≤ e + m ∧ d m e = m * (m + e) + m) := by
  refine ⟨fun m e => ⟨deg2_nonneg m e, tet_degree_bound_proved m e, fun k hk =>
    tet_degree_bound_proved m e k (lt_of_lt_of_le hk (deg2_nonneg m e))⟩, fun m e hm he => ⟨deg2_C0 hm he, tet_cone_lead m e hm he⟩,
    fun m e k hk => ?_, deg2_cases⟩
  rw [tetCoeff_eq, if_neg (Int.not_even_iff_odd.2 hk)]

end QOU.QBeta.TetIndexModule
