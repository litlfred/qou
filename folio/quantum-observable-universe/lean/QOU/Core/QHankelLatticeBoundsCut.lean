/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelPhiCut
import QOU.Core.QHankelLatticeCut

/-!
# Null sequences, uniform bounds and Euler's zeros on cuts (QHankel cut chain, stage 3b-i)

Stage 3b-i of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`), `1/x` read as `Ring.inverse x`. No `tsum`,
no real number.

**Null sequences.** `Null u` says `|u_n|` gets below every positive tolerance. Null sequences are
closed under sums, constant multiples, finite sums and shifts, and every Euler term sequence
`n ↦ e_n(x)` is null (`null_qExpEulerTerm`).

**Uniform bounds on the unit ball.** For `|w| ≤ 1` every absolute Euler term is at most the one
at `w = 1` (`eAbs_le_eAbs_one`), so one constant `A` bounds every absolute partial sum
(`exists_uniform_sum_bound`), every `|E_n(w)|` (`abs_qExpEulerSum_le`), and every square partial
sum `|Φ_n(b, z)| ≤ A²` with `|b|, |z| ≤ 1` (`abs_phiBox_le`). This is the cut form of the
positive-side bound in `qBesselLattice_uniform_bounds`.

**Euler's zeros.** `E(Q^{−s}) = 0` (the real `qExpEuler_neg_pow_zero`) becomes: the partial sums
`n ↦ E_n(Q^{−s})` are null (`null_qExpEulerSum_inv_pow`), read through the iterated stage
identity, whose Pochhammer factor `(Q^{−s}; Q)_{s+1}` vanishes.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelLatticeBoundsCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-! ## Null sequences -/

/-- `u` is null: `|u_n|` gets below every positive tolerance. -/
def Null (u : ℕ → K) : Prop := ∀ ε : K, 0 < ε → ∃ M, ∀ n, M ≤ n → |u n| ≤ ε

theorem null_zero : Null (fun _ : ℕ => (0 : K)) := fun _ hε => ⟨0, fun _ _ => by simpa using hε.le⟩

theorem Null.add (hU : ∀ x : K, 0 < x → IsUnit x) {u v : ℕ → K} (hu : Null u) (hv : Null v) :
    Null (fun n => u n + v n) := by
  intro ε hε
  have h2 := hU 2 two_pos
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have hδ := mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos two_pos h2)
  obtain ⟨M₁, hM₁⟩ := hu _ hδ
  obtain ⟨M₂, hM₂⟩ := hv _ hδ
  refine ⟨max M₁ M₂, fun n hn => ?_⟩
  have h1 := hM₁ n (le_of_max_le_left hn)
  have h2' := hM₂ n (le_of_max_le_right hn)
  calc |u n + v n| ≤ |u n| + |v n| := abs_add_le _ _
    _ ≤ 2 * (ε * Ring.inverse 2) := by linarith
    _ = ε := by linear_combination ε * e2

theorem Null.const_mul (hU : ∀ x : K, 0 < x → IsUnit x) (c : K) {u : ℕ → K} (hu : Null u) :
    Null (fun n => c * u n) := by
  intro ε hε
  have hC : (0 : K) < |c| + 1 := by positivity
  have hCu := hU _ hC
  have eC := Ring.mul_inverse_cancel _ hCu
  have hδ := mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos hC hCu)
  obtain ⟨M, hM⟩ := hu _ hδ
  refine ⟨M, fun n hn => ?_⟩
  have h := hM n hn
  rw [abs_mul]
  calc |c| * |u n| ≤ (|c| + 1) * (ε * Ring.inverse (|c| + 1)) :=
        mul_le_mul (by linarith) h (abs_nonneg _) hC.le
    _ = ε := by linear_combination ε * eC

theorem null_sum (hU : ∀ x : K, 0 < x → IsUnit x) {f : ℕ → ℕ → K} (R : ℕ)
    (hf : ∀ t, t < R → Null (f t)) : Null (fun n => ∑ t ∈ range R, f t n) := by
  induction R with
  | zero => simpa using (null_zero (K := K))
  | succ R ih =>
    simp only [Finset.sum_range_succ]
    exact (ih (fun t ht => hf t (by omega))).add hU (hf R (by omega))

omit [IsStrictOrderedRing K] in
/-- A sequence is null when its shift is. -/
theorem Null.of_succ {u : ℕ → K} (hu : Null (fun n => u (n + 1))) : Null u := by
  intro ε hε
  obtain ⟨M, hM⟩ := hu ε hε
  refine ⟨M + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  exact hM m (by omega)

/-- **Every Euler term sequence is null.** -/
theorem null_qExpEulerTerm [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (x : K) : Null (fun n => qExpEulerTerm Q x n) := by
  intro ε hε
  obtain ⟨N, hN⟩ := exists_halving_index hQ0 hQ1 x
  obtain ⟨M, -, hM⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hN hε
  exact ⟨M, hM⟩

/-! ## Uniform bounds on the unit ball -/

theorem eAbs_le_eAbs_one {Q w : K} (hw : |w| ≤ 1) (k : ℕ) : eAbs Q w k ≤ eAbs Q 1 k := by
  simpa using eAbs_mul_le (Q := Q) hw 1 k

/-- **One constant bounds every absolute partial sum on the unit ball.** -/
theorem exists_uniform_sum_bound [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) :
    ∃ A, 0 ≤ A ∧ ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A := by
  obtain ⟨A, hA0, hA⟩ := exists_sum_eAbs_bound hU hQ0 hQ1 (1 : K)
  exact ⟨A, hA0, fun w hw m =>
    (Finset.sum_le_sum (fun k _ => eAbs_le_eAbs_one hw k)).trans (hA m)⟩

theorem abs_qExpEulerSum_le {Q A : K}
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A) {w : K} (hw : |w| ≤ 1)
    (m : ℕ) : |qExpEulerSum Q w m| ≤ A :=
  (Finset.abs_sum_le_sum_abs _ _).trans (hA w hw m)

/-- **The square partial sums of `Φ` are bounded on the unit ball:** `|Φ_n(b, z)| ≤ A²`. -/
theorem abs_phiBox_le {Q A : K} (hQ0 : 0 < Q) (hQ1 : Q < 1)
    (hA : ∀ w : K, |w| ≤ 1 → ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A) {b z : K} (hb : |b| ≤ 1)
    (hz : |z| ≤ 1) (n : ℕ) : |phiBox Q b z n| ≤ A * A := by
  rw [phiBox_eq_double]
  have hAb := hA b hb n
  have hAz := hA z hz n
  have hsb : 0 ≤ ∑ i ∈ range n, eAbs Q b i := Finset.sum_nonneg (fun i _ => eAbs_nonneg Q b i)
  have hsz : 0 ≤ ∑ j ∈ range n, eAbs Q z j := Finset.sum_nonneg (fun j _ => eAbs_nonneg Q z j)
  calc |∑ j ∈ range n, ∑ i ∈ range n, phiTerm Q b z i j|
      ≤ ∑ j ∈ range n, ∑ i ∈ range n, |phiTerm Q b z i j| :=
        (Finset.abs_sum_le_sum_abs _ _).trans
          (Finset.sum_le_sum (fun j _ => Finset.abs_sum_le_sum_abs _ _))
    _ ≤ ∑ j ∈ range n, ∑ i ∈ range n, eAbs Q b i * eAbs Q z j :=
        Finset.sum_le_sum (fun j _ => Finset.sum_le_sum
          (fun i _ => abs_phiTerm_le hQ0 hQ1 b z i j))
    _ = (∑ i ∈ range n, eAbs Q b i) * ∑ j ∈ range n, eAbs Q z j := by
        rw [Finset.sum_mul_sum, Finset.sum_comm]
    _ ≤ A * A := mul_le_mul hAb hAz hsz (hsb.trans hAb)

/-! ## Euler's zeros on cuts -/

/-- **`E(Q^{−s}) = 0` on cuts:** the partial sums `n ↦ E_n(Q^{−s})` are null. -/
theorem null_qExpEulerSum_inv_pow [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (s : ℕ) :
    Null (fun n => qExpEulerSum Q (Ring.inverse Q ^ s) n) := by
  set w := Ring.inverse Q ^ s with hw
  have eQ := Ring.mul_inverse_cancel Q (hU Q hQ0)
  have hwQ : w * Q ^ s = 1 := by
    rw [hw, ← mul_pow, mul_comm, eQ, one_pow]
  have hP : qPoch w Q (s + 1) = 0 := by rw [qPoch_succ, hwQ, sub_self, mul_zero]
  refine Null.of_succ ?_
  have hid : ∀ n, qExpEulerSum Q w (n + 1) =
      ∑ t ∈ range (s + 1), qPoch w Q t * (Q ^ t * w) * qExpEulerTerm Q (Q ^ (t + 1) * w) n := by
    intro n
    have := qExpEulerSum_iter_stage hU hQ0 hQ1 w n (s + 1)
    rw [hP, zero_mul, sub_zero] at this
    exact this
  simp only [hid]
  exact null_sum hU (s + 1) (fun t _ =>
    Null.const_mul hU _ (null_qExpEulerTerm hU hQ0 hQ1 _))

end QOU.Core.QHankelLatticeBoundsCut
