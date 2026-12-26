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

end QOU.QBeta.TetIndexModule
