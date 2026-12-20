/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelLatticeBoundsCut

/-!
# The negative-side lattice bound on cuts (QHankel cut chain, stage 3b-ii)

Stage 3b-ii of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`), `1/x` read as `Ring.inverse x`. No `tsum`,
no real number.

On the negative half of the Jackson lattice the second argument of `Φ` is `Q^{−r}`, far outside
the unit ball. The real proof (`qBesselLattice_uniform_bounds`, second part) swaps the arguments
by Hahn's symmetry, kills the first `r + 1` rows with Euler's zeros `E(Q^{−s}) = 0`, and sums
the Gaussian tail. On cuts the same three steps read:

* `phiBox_symm` gives `Φ_n(a, Q^{−r}) = Σ_{j<n} e_j(a) E_n(Q^{j−r})`;
* the rows `j ≤ r` form a null sequence (`null_qExpEulerSum_inv_pow`);
* the rows `j = r + 1 + i` are at most `A · 2 Q^{r(r+1)/2} |a|^{r+1} Qⁱ / c`, where `A` bounds the
  partial sums on the unit ball and `c ≤ 2 (Q; Q)_j` (`qPoch_uniform_lower`).

* `qPoch_mul_qExpEulerTerm`: `(Q; Q)_j e_j(a) = (−1)ʲ Q^{j(j−1)/2} aʲ`.
* `mul_abs_qExpEulerTerm_le`: `c |e_j(a)| ≤ 2 Q^{j(j−1)/2} |a|ʲ`.
* `phiBox_neg_side_bound`: for `|a| ≤ Q`, eventually
  `c (1 − Q) |Φ_n(a, Q^{−r})| ≤ 2 A Q^{r(r+1)/2} |a|^{r+1} + ε`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelLatticeNegCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeCut QOU.Core.QHankelLatticeBoundsCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `(Q; Q)_j e_j(a) = (−1)ʲ Q^{j(j−1)/2} aʲ`. -/
theorem qPoch_mul_qExpEulerTerm {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (a : K) (j : ℕ) :
    qPoch Q Q j * qExpEulerTerm Q a j = (-1) ^ j * Q ^ (j * (j - 1) / 2) * a ^ j := by
  have e := Ring.mul_inverse_cancel _ (hU _ (qPoch_pos hQ0 hQ1 j))
  unfold qExpEulerTerm
  linear_combination (-1) ^ j * Q ^ (j * (j - 1) / 2) * a ^ j * e

/-- `c ≤ 2 (Q; Q)_j` gives `c |e_j(a)| ≤ 2 Q^{j(j−1)/2} |a|ʲ`. -/
theorem mul_abs_qExpEulerTerm_le {Q c : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (hc : ∀ n, c ≤ 2 * qPoch Q Q n) (a : K) (j : ℕ) :
    c * |qExpEulerTerm Q a j| ≤ 2 * (Q ^ (j * (j - 1) / 2) * |a| ^ j) := by
  have hP := qPoch_pos hQ0 hQ1 j
  have h := congrArg abs (qPoch_mul_qExpEulerTerm hU hQ0 hQ1 a j)
  rw [abs_mul, abs_of_pos hP, abs_mul, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul,
    abs_of_pos (pow_pos hQ0 _), abs_pow] at h
  calc c * |qExpEulerTerm Q a j| ≤ (2 * qPoch Q Q j) * |qExpEulerTerm Q a j| :=
        mul_le_mul_of_nonneg_right (hc j) (abs_nonneg _)
    _ = 2 * (Q ^ (j * (j - 1) / 2) * |a| ^ j) := by rw [mul_assoc, h]

/-- `(1 − Q) Σ_{i<d} Qⁱ ≤ 1`. -/
theorem one_sub_mul_geom_sum_le {Q : K} (hQ0 : 0 < Q) (d : ℕ) :
    (1 - Q) * ∑ i ∈ range d, Q ^ i ≤ 1 := by
  have hg := geom_sum_mul Q d
  have : (1 - Q) * ∑ i ∈ range d, Q ^ i = 1 - Q ^ d := by linear_combination -hg
  rw [this]
  linarith [pow_nonneg hQ0.le d]

/-- **The negative-side lattice bound on cuts:** for `|a| ≤ Q`, the square partial sums at
`(a, Q^{−r})` are eventually within `ε` of the Gaussian bound
`c (1 − Q) |Φ_n(a, Q^{−r})| ≤ 2 A Q^{r(r+1)/2} |a|^{r+1}`. -/
theorem phiBox_neg_side_bound [Archimedean K] {Q a c A : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (ha : |a| ≤ Q) (hc0 : 0 ≤ c) (hc : ∀ n, c ≤ 2 * qPoch Q Q n)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A) (r : ℕ) {ε : K}
    (hε : 0 < ε) : ∃ M, ∀ n, M ≤ n →
      c * (1 - Q) * |phiBox Q a (Ring.inverse Q ^ r) n| ≤
        2 * A * (Q ^ ((r + 1) * r / 2) * |a| ^ (r + 1)) + ε := by
  set v := Ring.inverse Q ^ r with hv
  have eQ := Ring.mul_inverse_cancel Q (hU Q hQ0)
  -- the head rows `j ≤ r` are null
  have hrow : ∀ t, t < r + 1 → v * Q ^ t = Ring.inverse Q ^ (r - t) := by
    intro t ht
    have : v = Ring.inverse Q ^ (r - t) * Ring.inverse Q ^ t := by
      rw [hv, ← pow_add]; congr 1; omega
    rw [this, mul_assoc, ← mul_pow, mul_comm (Ring.inverse Q), eQ, one_pow, mul_one]
  have hhead : Null (fun n => c * (1 - Q) *
      ∑ t ∈ range (r + 1), qExpEulerTerm Q a t * qExpEulerSum Q (v * Q ^ t) n) := by
    refine Null.const_mul hU _ (null_sum hU (r + 1) (fun t ht => ?_))
    have h := null_qExpEulerSum_inv_pow hU hQ0 hQ1 (r - t)
    rw [← hrow t ht] at h
    exact Null.const_mul hU _ h
  obtain ⟨M, hM⟩ := hhead ε hε
  refine ⟨max M (r + 1), fun n hn => ?_⟩
  have hMn := hM n (le_of_max_le_left hn)
  have hrn : r + 1 ≤ n := le_of_max_le_right hn
  -- split the rows of the swapped box
  have hsplit : phiBox Q a v n =
      ∑ t ∈ range (r + 1), qExpEulerTerm Q a t * qExpEulerSum Q (v * Q ^ t) n +
        ∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n := by
    rw [phiBox_symm]
    unfold phiBox
    exact (Finset.sum_range_add_sum_Ico _ hrn).symm
  -- each tail row is Gaussian-small
  set G := Q ^ ((r + 1) * r / 2) * |a| ^ (r + 1) with hG
  have hA0 : 0 ≤ A := by
    have := hA 0 (by simp) 1
    rw [Finset.sum_range_one] at this
    exact (eAbs_nonneg Q 0 0).trans this
  have htail : ∀ j ∈ Ico (r + 1) n,
      c * |qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n| ≤
        2 * A * G * Q ^ (j - (r + 1)) := by
    intro j hj
    have hj' := Finset.mem_Ico.mp hj
    obtain ⟨i, rfl⟩ : ∃ i, j = r + 1 + i := ⟨j - (r + 1), by omega⟩
    have hvQ : v * Q ^ (r + 1 + i) = Q ^ (i + 1) := by
      have := hrow r (by omega)
      rw [Nat.sub_self, pow_zero] at this
      rw [show r + 1 + i = r + (i + 1) by ring, pow_add, ← mul_assoc, this, one_mul]
    have hw : |Q ^ (i + 1)| ≤ 1 := by
      rw [abs_of_pos (pow_pos hQ0 _)]; exact pow_le_one₀ hQ0.le hQ1.le
    have hE := abs_qExpEulerSum_le hA hw n
    have he := mul_abs_qExpEulerTerm_le hU hQ0 hQ1 hc a (r + 1 + i)
    have htri : (r + 1) * r / 2 ≤ (r + 1 + i) * (r + 1 + i - 1) / 2 :=
      Nat.div_le_div_right (Nat.mul_le_mul (by omega) (by omega))
    have hQt : Q ^ ((r + 1 + i) * (r + 1 + i - 1) / 2) ≤ Q ^ ((r + 1) * r / 2) :=
      pow_le_pow_of_le_one hQ0.le hQ1.le htri
    have hai : |a| ^ (r + 1 + i) ≤ |a| ^ (r + 1) * Q ^ i := by
      rw [pow_add]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg a) ha i)
        (pow_nonneg (abs_nonneg a) _)
    have hgauss : Q ^ ((r + 1 + i) * (r + 1 + i - 1) / 2) * |a| ^ (r + 1 + i) ≤ G * Q ^ i := by
      rw [hG, mul_assoc]
      exact mul_le_mul hQt hai (by positivity) (pow_nonneg hQ0.le _)
    rw [hvQ, abs_mul, show r + 1 + i - (r + 1) = i by omega]
    calc c * (|qExpEulerTerm Q a (r + 1 + i)| * |qExpEulerSum Q (Q ^ (i + 1)) n|)
        = (c * |qExpEulerTerm Q a (r + 1 + i)|) * |qExpEulerSum Q (Q ^ (i + 1)) n| := by ring
      _ ≤ (2 * (G * Q ^ i)) * A :=
          mul_le_mul (he.trans (by linarith)) hE (abs_nonneg _) (by positivity)
      _ = 2 * A * G * Q ^ i := by ring
  have hG0 : 0 ≤ G := by positivity
  have h1Q : (0 : K) ≤ 1 - Q := by linarith
  have htailsum : c * (1 - Q) *
      |∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n| ≤ 2 * A * G := by
    have hsum : ∑ j ∈ Ico (r + 1) n, c * |qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n| ≤
        2 * A * G * ∑ j ∈ Ico (r + 1) n, Q ^ (j - (r + 1)) := by
      rw [Finset.mul_sum]; exact Finset.sum_le_sum htail
    have hgeo : ∑ j ∈ Ico (r + 1) n, Q ^ (j - (r + 1)) = ∑ i ∈ range (n - (r + 1)), Q ^ i := by
      rw [Finset.sum_Ico_eq_sum_range]
      exact Finset.sum_congr rfl (fun i _ => by congr 1; omega)
    have hgs := one_sub_mul_geom_sum_le hQ0 (n - (r + 1))
    rw [← hgeo] at hgs
    have habs : c * |∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n| ≤
        ∑ j ∈ Ico (r + 1) n, c * |qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n| := by
      rw [← Finset.mul_sum]
      exact mul_le_mul_of_nonneg_left (Finset.abs_sum_le_sum_abs _ _) hc0
    have hS0 : 0 ≤ ∑ j ∈ Ico (r + 1) n, Q ^ (j - (r + 1)) :=
      Finset.sum_nonneg (fun j _ => pow_nonneg hQ0.le _)
    calc c * (1 - Q) * |∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n|
        = (1 - Q) * (c * |∑ j ∈ Ico (r + 1) n,
            qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n|) := by ring
      _ ≤ (1 - Q) * (2 * A * G * ∑ j ∈ Ico (r + 1) n, Q ^ (j - (r + 1))) :=
          mul_le_mul_of_nonneg_left (habs.trans hsum) h1Q
      _ = 2 * A * G * ((1 - Q) * ∑ j ∈ Ico (r + 1) n, Q ^ (j - (r + 1))) := by ring
      _ ≤ 2 * A * G * 1 := mul_le_mul_of_nonneg_left hgs (by positivity)
      _ = 2 * A * G := mul_one _
  rw [hsplit]
  have hc1Q : 0 ≤ c * (1 - Q) := mul_nonneg hc0 h1Q
  calc c * (1 - Q) * |∑ t ∈ range (r + 1), qExpEulerTerm Q a t * qExpEulerSum Q (v * Q ^ t) n +
          ∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n|
      ≤ c * (1 - Q) * (|∑ t ∈ range (r + 1), qExpEulerTerm Q a t * qExpEulerSum Q (v * Q ^ t) n| +
          |∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j * qExpEulerSum Q (v * Q ^ j) n|) :=
        mul_le_mul_of_nonneg_left (abs_add_le _ _) hc1Q
    _ = |c * (1 - Q) * ∑ t ∈ range (r + 1), qExpEulerTerm Q a t * qExpEulerSum Q (v * Q ^ t) n| +
          c * (1 - Q) * |∑ j ∈ Ico (r + 1) n, qExpEulerTerm Q a j *
            qExpEulerSum Q (v * Q ^ j) n| := by
        rw [abs_mul (c * (1 - Q)), abs_of_nonneg hc1Q]; ring
    _ ≤ ε + 2 * A * G := add_le_add hMn htailsum
    _ = 2 * A * G + ε := add_comm _ _

end QOU.Core.QHankelLatticeNegCut
