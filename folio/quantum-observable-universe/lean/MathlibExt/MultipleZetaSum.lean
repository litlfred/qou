import MathlibExt.MultipleZetaEuler

/-!
# Euler's sum theorem in depth two

For every weight `w ≥ 3`,

  `∑_{j=2}^{w-1} ζ(j, w - j) = ζ(w)`,

where `ζ(j, k) = ∑_{n > m ≥ 1} n^{-j} m^{-k}`. In weight `3` this is `ζ(2, 1) = ζ(3)`; in weight
`4` it reads `ζ(2, 2) + ζ(3, 1) = ζ(4)`, which together with `ζ(2, 2) = π⁴/120` gives
`ζ(3, 1) = π⁴/360 = ζ(4)/4`.

## Proof

Write `n = a + b` with `a, b ≥ 1`, so that `ζ(j, k) = ∑_{a, b ≥ 1} (a + b)^{-j} a^{-k}`. Summing the
geometric progression in `j` gives, for each pair `(a, b)`,

  `∑_{j=2}^{w-1} 1 / (n^j a^{w-j}) + 1 / (b n^{w-1}) = 1 / (a^{w-2} b n)`,

and summing over all pairs,

  `∑_{j=2}^{w-1} ζ(j, w - j) + ζ(w - 1, 1) = ∑_{a, b ≥ 1} 1 / (a^{w-2} b (a + b))`.

For fixed `a`, the inner sum over `b` telescopes to `H_a / a`, with `H_a = ∑_{m ≤ a} 1/m`, so the
right-hand side is `∑_a H_a / a^{w-1} = ζ(w - 1, 1) + ζ(w)`. Cancelling the finite value
`ζ(w - 1, 1)` gives the theorem. The double series are handled in `ℝ≥0∞`, where rearranging
nonnegative terms needs no summability hypotheses. For `w = 3` this is the argument of
`MathlibExt.MultipleZetaEuler`.

## Main results

* `mzv_pair_eq_tsum`: `ζ(j, k) = ∑_{a, b ≥ 1} a^{-k} (a + b)^{-j}` as a series in `ℝ≥0∞`.
* `geom_pair_identity`: the pointwise identity above.
* `mzv_depth_two_sum`: `∑_{j=2}^{w-1} ζ(j, w - j) = ζ(w)` for `w ≥ 3`.
* `mzv_three_one`, `mzv_three_one_eq`: `ζ(3, 1) = π⁴/360 = ζ(4)/4`.

## References

* L. Euler, *Meditationes circa singulare serierum genus*, Novi Comm. Acad. Sci. Petropol. 20
  (1775), 140–186.
* A. Granville, *A decomposition of Riemann's zeta-function*, in *Analytic Number Theory*,
  London Math. Soc. Lecture Note Ser. 247, Cambridge Univ. Press, 1997, 95–101.
* D. Zagier, *Values of zeta functions and their applications*, First European Congress of
  Mathematics, Vol. II, Birkhäuser, 1994, 497–512.

This file imports only Mathlib and the `MathlibExt` multiple zeta files.
-/

namespace QOU.MathlibExt.MZV

open Finset Filter Topology Real
open scoped ENNReal

/-- A depth-two multiple zeta value as a double series over pairs `(a, b) = (p.1 + 1, p.2 + 1)`:
`ζ(j, k) = ∑_{a, b ≥ 1} a^{-k} (a + b)^{-j}`. -/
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

/-- The pointwise identity behind the sum theorem: for `a, b > 0` and weight `w = k + 3`,
`∑_{j=2}^{w-1} 1 / ((a+b)^j a^{w-j}) + 1 / (b (a+b)^{w-1}) = 1 / (a^{w-2} b (a+b))`. -/
theorem geom_pair_identity {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (k : ℕ) :
    ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 - j)) + 1 / (b * (a + b) ^ (k + 2)) =
      1 / (a ^ (k + 1) * b * (a + b)) := by
  have hab : 0 < a + b := by linarith
  induction k with
  | zero =>
    simp only [zero_add, show Ico 2 3 = {2} from rfl, sum_singleton]
    norm_num
    field_simp
    ring
  | succ k ih =>
    rw [show k + 1 + 3 = (k + 3) + 1 by ring, sum_Ico_succ_top (by omega),
      show k + 3 + 1 - (k + 3) = 1 by omega]
    have hs : ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 + 1 - j)) =
        (1 / a) * ∑ j ∈ Ico 2 (k + 3), 1 / ((a + b) ^ j * a ^ (k + 3 - j)) := by
      rw [mul_sum]
      apply sum_congr rfl
      intro j hj
      rw [show k + 3 + 1 - j = (k + 3 - j) + 1 by have := (mem_Ico.mp hj).2; omega, pow_succ]
      field_simp
    rw [hs, eq_sub_of_add_eq ih]
    field_simp
    ring

/-- **Euler's sum theorem in depth two.** For `w ≥ 3`, `∑_{j=2}^{w-1} ζ(j, w - j) = ζ(w)`. -/
theorem mzv_depth_two_sum (w : ℕ) (hw : 3 ≤ w) :
    ∑ j ∈ Ico 2 w, mzv [j, w - j] = mzv [w] := by
  obtain ⟨k, rfl⟩ : ∃ k, w = k + 3 := ⟨w - 3, by omega⟩
  -- the three series in `ℝ≥0∞`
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
  -- Step 1: the geometric identity gives `L + ζ(w-1, 1) = ∑ A`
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
  -- Step 2: telescoping gives `∑ A = ζ(w-1, 1) + ζ(w)`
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
