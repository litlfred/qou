import QOU.Transcendental.MathlibExt.MultipleZetaEuler

/-!
# QOU.Transcendental.MathlibExt.MultipleZetaSum — Euler's Depth-Two Sum Theorem & `ζ(3, 1) = π⁴/360`

Relocated behind `QOU/Transcendental/` (`qou-dk7p`); uses the generic-field geometric pair
identity `geom_pair_identity_field` from `MathlibExt.MultipleZeta`.
-/

namespace QOU.MathlibExt.MZV

open Finset Filter Topology Real
open scoped ENNReal

/-- A depth-two multiple zeta value as a double series over pairs `(a, b) = (p.1 + 1, p.2 + 1)`. -/
theorem mzv_pair_eq_tsum {j k : ℕ} (hj : 2 ≤ j) (hk : 1 ≤ k) :
    ∑' p : ℕ × ℕ, ENNReal.ofReal (1 / (((p.1 : ℝ) + 1) ^ k * ((p.1 : ℝ) + p.2 + 2) ^ j)) =
      ENNReal.ofReal (mzv [j, k]) := by
  have hadm : Admissible [j, k] := ⟨by simp; omega, by simp; omega⟩
  have h := hasSum_mzv_cons hadm
  rw [← h.tsum_eq, ENNReal.ofReal_tsum_of_nonneg
    (fun n => mul_nonneg (by positivity) (zetaTrunc_nonneg _ _)) h.summable]
  rw [tsum_prod_eq_tsum_antidiagonal]
  conv_rhs => rw [tsum_eq_zero_add' ENNReal.summable]
  simp only [zetaTrunc_cons_zero, mul_zero, ENNReal.ofReal_zero, zero_add]
  congr 1
  funext J
  rw [← ENNReal.ofReal_sum_of_nonneg (fun _ _ => by positivity)]
  congr 1
  rw [Nat.sum_antidiagonal_eq_sum_range_succ_mk, zetaTrunc_singleton, mul_sum]
  apply sum_congr rfl
  intro m hm
  have hm' : m ≤ J := Nat.lt_succ_iff.mp (mem_range.mp hm)
  push_cast [Nat.cast_sub hm']
  rw [show (m : ℝ) + ((J : ℝ) - m) + 2 = (J : ℝ) + 1 + 1 by ring]
  field_simp

/-- Real specialisation of `geom_pair_identity_field`. -/
theorem geom_pair_identity {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (k : ℕ) :
    ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 - j)) + 1 / (b * (a + b) ^ (k + 2)) =
      1 / (a ^ (k + 1) * b * (a + b)) :=
  geom_pair_identity_field ha.ne' hb.ne' (by linarith) k

/-- **Euler's sum theorem in depth two.** For `w ≥ 3`, `∑_{j=2}^{w-1} ζ(j, w - j) = ζ(w)`. -/
theorem mzv_depth_two_sum (w : ℕ) (hw : 3 ≤ w) :
    ∑ j ∈ Ico 2 w, mzv [j, w - j] = mzv [w] := by
  obtain ⟨k, rfl⟩ : ∃ k, w = k + 3 := ⟨w - 3, by omega⟩
  set F : ℕ → ℕ × ℕ → ℝ := fun j p =>
    1 / (((p.1 : ℝ) + 1) ^ (k + 3 - j) * ((p.1 : ℝ) + p.2 + 2) ^ j) with hF
  set G : ℕ × ℕ → ℝ := fun p => 1 / (((p.1 : ℝ) + 1) * ((p.1 : ℝ) + p.2 + 2) ^ (k + 2)) with hG
  set A : ℕ × ℕ → ℝ :=
    fun p => 1 / (((p.1 : ℝ) + 1) ^ (k + 1) * ((p.2 : ℝ) + 1) * ((p.1 : ℝ) + p.2 + 2)) with hA
  have hL : ENNReal.ofReal (∑ j ∈ Ico 2 (k + 3), mzv [j, k + 3 - j]) =
      ∑' p, ∑ j ∈ Ico 2 (k + 3), ENNReal.ofReal (F j p) := by
    rw [ENNReal.ofReal_sum_of_nonneg (fun _ _ => mzv_nonneg _),
      Summable.tsum_finsetSum (fun _ _ => ENNReal.summable)]
    apply sum_congr rfl
    intro j hj
    have := mem_Ico.mp hj
    exact (mzv_pair_eq_tsum (j := j) (k := k + 3 - j) this.1 (by omega)).symm
  have hB : ∑' p : ℕ × ℕ, ENNReal.ofReal (G p.swap) = ENNReal.ofReal (mzv [k + 2, 1]) := by
    refine ((Equiv.prodComm ℕ ℕ).tsum_eq (fun p => ENNReal.ofReal (G p))).trans ?_
    rw [← mzv_pair_eq_tsum (by omega) le_rfl]
    simp only [hG, pow_one]
  have S1 : ENNReal.ofReal (∑ j ∈ Ico 2 (k + 3), mzv [j, k + 3 - j]) +
      ENNReal.ofReal (mzv [k + 2, 1]) = ∑' p, ENNReal.ofReal (A p) := by
    rw [hL, ← hB, ← ENNReal.tsum_add]
    congr 1
    funext p
    rw [← ENNReal.ofReal_sum_of_nonneg (fun _ _ => by simp only [hF]; positivity),
      ← ENNReal.ofReal_add (sum_nonneg fun _ _ => by simp only [hF]; positivity)
        (by simp only [hG]; positivity)]
    congr 1
    have ha : (0 : ℝ) < (p.1 : ℝ) + 1 := by positivity
    have hb : (0 : ℝ) < (p.2 : ℝ) + 1 := by positivity
    have e := geom_pair_identity ha hb k
    have e2 : (p.1 : ℝ) + 1 + ((p.2 : ℝ) + 1) = (p.1 : ℝ) + p.2 + 2 := by ring
    rw [e2] at e
    simp only [hF, hG, hA, Prod.fst_swap, Prod.snd_swap]
    rw [← e]
    congr 1
    · apply sum_congr rfl
      intro j _
      ring
    · ring_nf
  have h21 := hasSum_mzv_cons (s := k + 2) (l := [1]) ⟨by simp, by simp⟩
  have h3 := hasSum_mzv_cons (admissible_singleton (s := k + 3) (by omega))
  have S2 : ∑' p, ENNReal.ofReal (A p) =
      ENNReal.ofReal (mzv [k + 2, 1]) + ENNReal.ofReal (mzv [k + 3]) := by
    rw [← h21.tsum_eq, ← h3.tsum_eq,
      ENNReal.ofReal_tsum_of_nonneg (fun n => mul_nonneg (by positivity) (zetaTrunc_nonneg _ _))
        h21.summable,
      ENNReal.ofReal_tsum_of_nonneg (fun n => mul_nonneg (by positivity) (zetaTrunc_nonneg _ _))
        h3.summable,
      ENNReal.tsum_prod', ← ENNReal.tsum_add]
    congr 1
    funext n
    have ht : HasSum (fun m => A (n, m))
        (1 / ((n : ℝ) + 1) ^ k * (zetaTrunc [1] (n + 1) / ((n : ℝ) + 1) ^ 2)) := by
      have := (hasSum_telescope n).mul_left (1 / ((n : ℝ) + 1) ^ k)
      convert this using 1
      funext m
      simp only [hA]
      field_simp
      ring
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun m => by simp only [hA]; positivity) ht.summable,
      ht.tsum_eq, ← ENNReal.ofReal_add (mul_nonneg (by positivity) (zetaTrunc_nonneg _ _))
        (mul_nonneg (by positivity) (zetaTrunc_nonneg _ _))]
    congr 1
    rw [zetaTrunc_cons_succ]
    simp
    field_simp
    ring
  have key := S1.trans S2
  rw [add_comm, ENNReal.add_right_inj ENNReal.ofReal_ne_top,
    ENNReal.ofReal_eq_ofReal_iff (sum_nonneg fun _ _ => mzv_nonneg _) (mzv_nonneg _)] at key
  exact key

/-- `ζ(3, 1) = π⁴/360`, from `ζ(2, 2) + ζ(3, 1) = ζ(4)` and `ζ(2, 2) = π⁴/120`. -/
theorem mzv_three_one : mzv [3, 1] = π ^ 4 / 360 := by
  have h := mzv_depth_two_sum 4 (by norm_num)
  rw [show Ico 2 4 = {2, 3} from rfl, sum_pair (by norm_num)] at h
  norm_num at h
  rw [mzv_two_two, mzv_singleton_four] at h
  linarith

/-- `ζ(3, 1) = ζ(4)/4`. -/
theorem mzv_three_one_eq : mzv [3, 1] = mzv [4] / 4 := by
  rw [mzv_three_one, mzv_singleton_four]
  ring

end QOU.MathlibExt.MZV
