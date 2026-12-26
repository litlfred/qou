import BraidKnotOctonion.MajFormula
import BraidKnotOctonion.QPlancherelProcess
import BraidKnotOctonion.RSKWordSum
import MathlibExt.LRSymmetry.BenderKnuth

/-!
# Words of a given insertion shape, and the q-Plancherel measure

Fix `0 < q < 1` in an ordered commutative ring in which the q-integers are units, and give the
letter `i` the weight `(1 - q) qⁱ`. The words of length `n` over the letters `0, …, m-1` whose
insertion tableau has shape `μ` have total weight at most `M_{n,q}(μ)` (`sum_words_shape_le`).

The proof bounds the words by pairs of tableaux (`Schensted.sum_words_le`), turns semistandard
tableaux into reverse semistandard tableaux by the symmetry of their weights
(`ssyt_sum_eq_bsum`), and evaluates the sum by the hook-content formula.

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset QOU.Mathlib LittlewoodRichardson Schensted
open MajStandardization QOU.Mathlib.MajFormula QOU.Mathlib.RSSYTSchur QOU.Mathlib.PrincipalSchur
open QOU.QBeta.WenzlWeight (nPart hook)

namespace QOU.QPlancherelProcess

/-- **Semistandard and reverse semistandard tableaux have the same weights in total.** -/
theorem ssyt_sum_eq_bsum {R : Type*} [CommRing R] (μ : YoungDiagram) (m : ℕ) (x : Fin m → R) :
    ∑ T : Filling m μ ⊥ with IsSSYT T, ∏ c, x (T c) = bsum μ m x := by
  have hwt : ∀ (y : Fin m → R) (T : Filling m μ ⊥), ∏ c, y (T c) = ∏ i, y i ^ wt T i :=
      fun y T => by
    rw [← prod_fiberwise univ T fun c => y (T c)]
    refine prod_congr rfl fun i _ => ?_
    rw [prod_congr rfl fun c hc => by rw [(mem_filter.mp hc).2], prod_const]
    rfl
  have h1 : ∑ T : Filling m μ ⊥ with IsSSYT T, ∏ c, x (T c) =
      ∑ T : Filling m μ ⊥ with IsSSYT T, ∏ c, x (Fin.rev (T c)) := by
    have h := ssytSum_comp_perm μ ⊥ (Fin.revPerm (n := m)) fun w => ∏ i, x i ^ w i
    simp only [ssytSum] at h
    rw [sum_congr rfl fun T _ => hwt x T, ← h]
    refine sum_congr rfl fun T _ => ?_
    rw [hwt fun i => x (Fin.rev i)]
    refine (Equiv.prod_comp (Fin.revPerm (n := m)) _).symm.trans (prod_congr rfl fun i _ => ?_)
    simp
  have hc : ∀ c : ℕ × ℕ, c ∈ μ.cells ↔ c ∈ skewCells μ ⊥ := fun c => by rw [skewCells_bot]
  rw [h1, bsum]
  let e : Cell μ ≃ SkewCell μ ⊥ := Equiv.subtypeEquivRight hc
  refine sum_bij' (fun T _ c => Fin.rev (T (e c))) (fun T _ c => Fin.rev (T (e.symm c)))
    ?_ ?_ ?_ ?_ ?_
  · intro T hT
    obtain ⟨h1, h2⟩ := (mem_filter.mp hT).2
    refine mem_filter.mpr ⟨mem_univ _, fun c d h h' => ?_, fun c d h h' => ?_⟩
    · exact Fin.le_def.mp (Fin.rev_le_rev.mpr (h1 (e c) (e d) h h'.le))
    · exact Fin.lt_def.mp (Fin.rev_lt_rev.mpr (h2 (e c) (e d) h h'))
  · intro T hT
    obtain ⟨h1, h2⟩ := (mem_filter.mp hT).2
    refine mem_filter.mpr ⟨mem_univ _, fun c d h h' => ?_, fun c d h h' => ?_⟩
    · rcases h'.eq_or_lt with h' | h'
      · rw [show c = d from Subtype.ext (Prod.ext h h')]
      · exact Fin.rev_le_rev.mpr (Fin.le_def.mpr (h1 (e.symm c) (e.symm d) h h'))
    · exact Fin.rev_lt_rev.mpr (Fin.lt_def.mpr (h2 (e.symm c) (e.symm d) h h'))
  · intro T _; funext c; simp
  · intro T _; funext c; simp
  · intro T _
    exact (Equiv.prod_comp e fun c => x (Fin.rev (T c))).symm

/-- There is no reverse semistandard tableau with fewer letters than rows. -/
theorem bsum_eq_zero {R : Type*} [CommRing R] {μ : YoungDiagram} {m : ℕ} (h : m < μ.colLen 0)
    (x : Fin m → R) : bsum μ m x = 0 := by
  have hm : (m, 0) ∈ μ.cells :=
    (YoungDiagram.mem_cells _).mpr (YoungDiagram.mem_iff_lt_colLen.mpr h)
  rw [bsum, filter_false_of_mem, sum_empty]
  intro T _ hT
  cases m with
  | zero => exact (T ⟨_, hm⟩).elim0
  | succ M => have := val_add_row_le T hT (M + 1) 0 hm; omega

/-- `∏ (1 - q^{h(□)}) = (1 - q)ⁿ ∏ {h(□)}_q`. -/
theorem prod_one_sub_hook {R : Type*} [CommRing R] (q : R) (μ : YoungDiagram) :
    ∏ c ∈ μ.cells, (1 - q ^ hook μ c) = (1 - q) ^ μ.cells.card * hookProd q μ := by
  rw [hookProd, ← prod_const, ← prod_mul_distrib]
  refine prod_congr rfl fun c hc => ?_
  rw [show c = (c.1, c.2) from rfl, QOU.SchurWeyl.hookLength_eq_hook hc, qnum, mul_neg_geom_sum]

section Order

variable {A : Type*} [CommRing A] [LinearOrder A] [IsStrictOrderedRing A] {q : A}

theorem inverse_hookProd_pos (h0 : 0 < q) (hq : ∀ k, 0 < k → IsUnit (qnum q k))
    (μ : YoungDiagram) : 0 < Ring.inverse (hookProd q μ) := by
  have h := Ring.mul_inverse_cancel _ (isUnit_hookProd hq μ)
  exact pos_of_mul_pos_right (h ▸ one_pos) (hookProd_pos h0 μ).le

theorem qPlancherel_nonneg (h0 : 0 < q) (hq : ∀ k, 0 < k → IsUnit (qnum q k))
    (μ : YoungDiagram) : 0 ≤ qPlancherel q μ := by
  rw [qPlancherel_eq hq]
  exact mul_nonneg (mul_pos (pow_pos h0 _) (inverse_hookProd_pos h0 hq μ)).le (Nat.cast_nonneg _)

/-- The tableaux with entries below `m`, weighted by `q` to the sum of the entries. -/
theorem bsum_mul_hookProd_le (h0 : 0 < q) (h1 : q < 1) (μ : YoungDiagram) (m : ℕ) :
    (1 - q) ^ μ.cells.card * bsum μ m (fun i => q ^ (i : ℕ)) * hookProd q μ ≤ q ^ nPart μ := by
  rcases lt_or_ge m (μ.colLen 0) with h | h
  · rw [bsum_eq_zero h, mul_zero, zero_mul]
    exact pow_nonneg h0.le _
  · have key := hook_mul_bsum_principal q h0.ne'
      (fun k hk => (sub_pos.mpr (pow_lt_one₀ h0.le h1 hk.ne')).ne') m μ h
    rw [prod_one_sub_hook, eExp_eq_nPart m μ h] at key
    calc (1 - q) ^ μ.cells.card * bsum μ m (fun i => q ^ (i : ℕ)) * hookProd q μ
        = q ^ nPart μ * ∏ i ∈ range m, ∏ t ∈ range (μ.rowLen i), (1 - q ^ (m - i + t)) := by
          rw [← key]; ring
      _ ≤ q ^ nPart μ * 1 := by
          refine mul_le_mul_of_nonneg_left ?_ (pow_nonneg h0.le _)
          refine prod_le_one (fun i _ => prod_nonneg fun t _ => ?_) fun i _ =>
            prod_le_one (fun t _ => ?_) fun t _ => ?_
          · exact sub_nonneg.mpr (pow_le_one₀ h0.le h1.le)
          · exact sub_nonneg.mpr (pow_le_one₀ h0.le h1.le)
          · exact sub_le_self _ (pow_nonneg h0.le _)
      _ = q ^ nPart μ := mul_one _

/-- **Words of insertion shape `μ` weigh at most `M_{n,q}(μ)`.** -/
-- Ref: [feray-meliot2012] Definition 1
theorem sum_words_shape_le (h0 : 0 < q) (h1 : q < 1) (hq : ∀ k, 0 < k → IsUnit (qnum q k))
    {n : ℕ} (m : ℕ) (μ : Level n) :
    ∑ w : {w : Fin n → Fin m // pShape (letters w) = μ.1}, ∏ i, (1 - q) * q ^ (w.1 i : ℕ) ≤
      qPlancherel q μ.1 := by
  have hx : ∀ i : Fin m, 0 ≤ q ^ (i : ℕ) := fun i => pow_nonneg h0.le _
  have h2 := sum_words_le (n := n) (μ := μ.1) hx
  rw [ssyt_sum_eq_bsum μ.1 m fun i : Fin m => q ^ (i : ℕ)] at h2
  have h3 : (0 : A) ≤ (1 - q) ^ n := pow_nonneg (sub_nonneg.mpr h1.le) _
  simp only [prod_mul_distrib, prod_const, card_univ, Fintype.card_fin]
  rw [← mul_sum, qPlancherel_eq hq]
  refine (mul_le_mul_of_nonneg_left h2 h3).trans ?_
  have hi := inverse_hookProd_pos h0 hq μ.1
  have h4 := mul_le_mul_of_nonneg_right (bsum_mul_hookProd_le h0 h1 μ.1 m) hi.le
  rw [μ.2, mul_assoc, Ring.mul_inverse_cancel _ (isUnit_hookProd hq μ.1), mul_one] at h4
  calc (1 - q) ^ n * (numStandardYoungTableaux μ.1 * bsum μ.1 m fun i => q ^ (i : ℕ))
      = numStandardYoungTableaux μ.1 * ((1 - q) ^ n * bsum μ.1 m fun i => q ^ (i : ℕ)) := by ring
    _ ≤ numStandardYoungTableaux μ.1 * (q ^ nPart μ.1 * Ring.inverse (hookProd q μ.1)) :=
        mul_le_mul_of_nonneg_left h4 (Nat.cast_nonneg _)
    _ = _ := mul_comm _ _

end Order

end QOU.QPlancherelProcess
