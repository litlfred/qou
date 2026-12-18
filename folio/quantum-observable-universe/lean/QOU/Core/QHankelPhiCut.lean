/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelEulerCut

/-!
# The Hahn–Exton double sum `Φ` on cuts, over an ordered commutative ring (QHankel cut chain, stage 2b)

Stage 2b of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"), built on stage 1
(`QOU.Core.QHankelEulerCut`). Over an ordered commutative ring `K` in which every positive
element is a unit (`hU`), with `1/x` read as `Ring.inverse x`, and `[Archimedean K]` where an
index must be found. No `tsum`, no real number.

The two-variable function `Φ(b, z) = Σ_j e_j(z) E(b Qʲ)` is carried by its square partial sums
`Φ_n(b, z) = Σ_{j<n} e_j(z) E_n(b Qʲ) = Σ_{i,j<n} Q^{ij} e_i(b) e_j(z)`.

* `phiBox_eq_double`: the row form equals the symmetric double form.
* `phiBox_symm`: `Φ_n(b, z) = Φ_n(z, b)` exactly, at every finite stage (Hahn's symmetry).
* `exists_sum_eAbs_bound`: the absolute partial sums of Euler's series are bounded.
* `phiBox_cauchy`: the square partial sums are Cauchy.
* `phiBox_stage_contiguity`: at every finite stage,
  `Φ_{n+1}(bQ, z) − Φ_{n+1}(b, z) − b Φ_{n+1}(bQ, Qz) = −Σ_{j≤n} e_j(z) b Qʲ e_n(b Q^{j+1})`.
* `phiBox_contiguity_agree`: that defect gets below every positive tolerance, which is the
  first Darboux contiguity `Φ(bQ, z) − Φ(b, z) = b Φ(bQ, Qz)` on cuts.

The real file reads these at `K = ℝ`. No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelPhiCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut

variable {K : Type*} [CommRing K]

/-- Scaling the argument: `e_k(c w) = cᵏ e_k(w)`. -/
theorem qExpEulerTerm_mul_left (Q c w : K) (k : ℕ) :
    qExpEulerTerm Q (c * w) k = c ^ k * qExpEulerTerm Q w k := by
  unfold qExpEulerTerm; rw [mul_pow]; ring

/-- The square partial sums `Φ_n(b, z) = Σ_{j<n} e_j(z) E_n(b Qʲ)`. -/
def phiBox (Q b z : K) (n : ℕ) : K :=
  ∑ j ∈ range n, qExpEulerTerm Q z j * qExpEulerSum Q (b * Q ^ j) n

/-- The double-sum terms `Q^{ij} e_i(b) e_j(z)` (`phiKernel_eq`). -/
def phiTerm (Q b z : K) (i j : ℕ) : K := Q ^ (i * j) * (qExpEulerTerm Q b i * qExpEulerTerm Q z j)

theorem phiTerm_eq_phiKernel (Q b z : K) (i j : ℕ) :
    phiTerm Q b z i j = phiKernel Q b z (i, j) := (phiKernel_eq Q b z (i, j)).symm

/-- **Row form equals the double form.** -/
theorem phiBox_eq_double (Q b z : K) (n : ℕ) :
    phiBox Q b z n = ∑ j ∈ range n, ∑ i ∈ range n, phiTerm Q b z i j := by
  unfold phiBox qExpEulerSum
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl (fun i _ => ?_)
  unfold phiTerm
  rw [mul_comm b, qExpEulerTerm_mul_left, ← pow_mul]
  ring

/-- **Hahn's symmetry at every finite stage:** `Φ_n(b, z) = Φ_n(z, b)`. -/
theorem phiBox_symm (Q b z : K) (n : ℕ) : phiBox Q b z n = phiBox Q z b n := by
  rw [phiBox_eq_double, phiBox_eq_double, Finset.sum_comm]
  refine Finset.sum_congr rfl (fun j _ => Finset.sum_congr rfl (fun i _ => ?_))
  unfold phiTerm
  rw [mul_comm i j]
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem eAbs_mul_le {Q c : K} (hc : |c| ≤ 1) (w : K) (k : ℕ) :
    eAbs Q (c * w) k ≤ eAbs Q w k := by
  unfold eAbs
  rw [qExpEulerTerm_mul_left, abs_mul, abs_pow]
  exact mul_le_of_le_one_left (abs_nonneg _) (pow_le_one₀ (abs_nonneg c) hc)

theorem abs_phiTerm_le {Q : K} (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : K) (i j : ℕ) :
    |phiTerm Q b z i j| ≤ eAbs Q b i * eAbs Q z j := by
  unfold phiTerm eAbs
  rw [abs_mul, abs_mul, abs_of_nonneg (pow_nonneg hQ0.le _)]
  exact mul_le_of_le_one_left (by positivity) (pow_le_one₀ hQ0.le hQ1.le)

/-- **The absolute partial sums of Euler's series are bounded.** -/
theorem exists_sum_eAbs_bound [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (w : K) :
    ∃ A, 0 ≤ A ∧ ∀ m, ∑ k ∈ range m, eAbs Q w k ≤ A := by
  obtain ⟨N, hN⟩ := exists_halving_index hQ0 hQ1 w
  refine ⟨∑ k ∈ range N, eAbs Q w k + 2 * eAbs Q w N,
    add_nonneg (Finset.sum_nonneg (fun k _ => eAbs_nonneg Q w k))
      (mul_nonneg zero_le_two (eAbs_nonneg Q w N)), fun m => ?_⟩
  have h2 := eAbs_nonneg Q w N
  rcases le_total m N with hm | hm
  · have := Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono hm)
      (fun k _ _ => eAbs_nonneg Q w k)
    linarith
  · rw [← Finset.sum_range_add_sum_Ico _ hm]
    have := sum_Ico_abs_le hU hQ0 hQ1 hN le_rfl m
    linarith

/-- **The square partial sums of `Φ` are Cauchy.** -/
theorem phiBox_cauchy [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : K) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n m, M ≤ n → n ≤ m → |phiBox Q b z m - phiBox Q b z n| ≤ ε := by
  obtain ⟨Ab, hAb0, hAb⟩ := exists_sum_eAbs_bound hU hQ0 hQ1 b
  obtain ⟨Az, hAz0, hAz⟩ := exists_sum_eAbs_bound hU hQ0 hQ1 z
  obtain ⟨Nb, hNb⟩ := exists_halving_index hQ0 hQ1 b
  obtain ⟨Nz, hNz⟩ := exists_halving_index hQ0 hQ1 z
  -- tolerance `δ = ε / (4 (Ab + Az + 1))` on single terms
  have hC : 0 < 4 * (Ab + Az + 1) := by positivity
  have hCu := hU _ hC
  have eC := Ring.mul_inverse_cancel _ hCu
  have hδ : 0 < ε * Ring.inverse (4 * (Ab + Az + 1)) :=
    mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos hC hCu)
  set δ := ε * Ring.inverse (4 * (Ab + Az + 1)) with hδdef
  obtain ⟨Mb, hNMb, hMb⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hNb hδ
  obtain ⟨Mz, hNMz, hMz⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hNz hδ
  refine ⟨max Mb Mz, fun n m hn hnm => ?_⟩
  have hbn := hMb n (le_of_max_le_left hn)
  have hzn := hMz n (le_of_max_le_right hn)
  have tb := sum_Ico_abs_le hU hQ0 hQ1 hNb (hNMb.trans (le_of_max_le_left hn)) m
  have tz := sum_Ico_abs_le hU hQ0 hQ1 hNz (hNMz.trans (le_of_max_le_right hn)) m
  set t := phiTerm Q b z
  have hsplit : phiBox Q b z m - phiBox Q b z n =
      ∑ j ∈ range m, ∑ i ∈ Ico n m, t i j + ∑ j ∈ Ico n m, ∑ i ∈ range n, t i j := by
    rw [phiBox_eq_double, phiBox_eq_double]
    have h1 : ∑ j ∈ range m, ∑ i ∈ range m, t i j =
        ∑ j ∈ range m, ∑ i ∈ range n, t i j + ∑ j ∈ range m, ∑ i ∈ Ico n m, t i j := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl (fun j _ => (Finset.sum_range_add_sum_Ico _ hnm).symm)
    rw [h1, ← Finset.sum_range_add_sum_Ico (fun j => ∑ i ∈ range n, t i j) hnm]
    ring
  have hrow : ∀ (I J : Finset ℕ), |∑ j ∈ J, ∑ i ∈ I, t i j| ≤
      (∑ i ∈ I, eAbs Q b i) * ∑ j ∈ J, eAbs Q z j := by
    intro I J
    calc |∑ j ∈ J, ∑ i ∈ I, t i j| ≤ ∑ j ∈ J, ∑ i ∈ I, |t i j| :=
          (Finset.abs_sum_le_sum_abs _ _).trans
            (Finset.sum_le_sum (fun j _ => Finset.abs_sum_le_sum_abs _ _))
      _ ≤ ∑ j ∈ J, ∑ i ∈ I, eAbs Q b i * eAbs Q z j :=
          Finset.sum_le_sum (fun j _ => Finset.sum_le_sum
            (fun i _ => abs_phiTerm_le hQ0 hQ1 b z i j))
      _ = (∑ i ∈ I, eAbs Q b i) * ∑ j ∈ J, eAbs Q z j := by
          rw [Finset.sum_mul_sum, Finset.sum_comm]
  have hsb : 0 ≤ ∑ i ∈ Ico n m, eAbs Q b i := Finset.sum_nonneg (fun i _ => eAbs_nonneg Q b i)
  have hsz : 0 ≤ ∑ j ∈ Ico n m, eAbs Q z j := Finset.sum_nonneg (fun j _ => eAbs_nonneg Q z j)
  have hb1 := hrow (Ico n m) (range m)
  have hb2 := hrow (range n) (Ico n m)
  have hAzm := hAz m
  have hAbn := hAb n
  have hAzm0 : 0 ≤ ∑ j ∈ range m, eAbs Q z j := Finset.sum_nonneg (fun j _ => eAbs_nonneg Q z j)
  have hAbn0 : 0 ≤ ∑ i ∈ range n, eAbs Q b i := Finset.sum_nonneg (fun i _ => eAbs_nonneg Q b i)
  have e1 : (∑ i ∈ Ico n m, eAbs Q b i) * ∑ j ∈ range m, eAbs Q z j ≤ (2 * δ) * Az :=
    mul_le_mul (by linarith) hAzm hAzm0 (by positivity)
  have e2 : (∑ i ∈ range n, eAbs Q b i) * ∑ j ∈ Ico n m, eAbs Q z j ≤ Ab * (2 * δ) :=
    mul_le_mul hAbn (by linarith) hsz hAb0
  rw [hsplit]
  calc |∑ j ∈ range m, ∑ i ∈ Ico n m, t i j + ∑ j ∈ Ico n m, ∑ i ∈ range n, t i j|
      ≤ |∑ j ∈ range m, ∑ i ∈ Ico n m, t i j| + |∑ j ∈ Ico n m, ∑ i ∈ range n, t i j| :=
        abs_add_le _ _
    _ ≤ (2 * δ) * Az + Ab * (2 * δ) := by linarith
    _ ≤ (4 * (Ab + Az + 1)) * δ := by nlinarith
    _ = ε := by rw [hδdef]; linear_combination ε * eC

/-- **The finite-stage first contiguity:**
`Φ_{n+1}(bQ, z) − Φ_{n+1}(b, z) − b Φ_{n+1}(bQ, Qz) = −Σ_{j≤n} e_j(z) · b Qʲ · e_n(b Q^{j+1})`. -/
theorem phiBox_stage_contiguity {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x) (hQ0 : 0 < Q)
    (hQ1 : Q < 1) (b z : K) (n : ℕ) :
    phiBox Q (b * Q) z (n + 1) - phiBox Q b z (n + 1) - b * phiBox Q (b * Q) (Q * z) (n + 1) =
      -∑ j ∈ range (n + 1),
        qExpEulerTerm Q z j * (b * Q ^ j) * qExpEulerTerm Q (Q * (b * Q ^ j)) n := by
  unfold phiBox
  rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  have hfe := qExpEulerSum_stage_fe hU hQ0 hQ1 (b * Q ^ j) n
  have hw : b * Q * Q ^ j = Q * (b * Q ^ j) := by ring
  rw [hw, qExpEulerTerm_mul_left Q Q z j]
  linear_combination (-qExpEulerTerm Q z j) * hfe

/-- **The first Darboux contiguity of `Φ` on cuts:** the finite-stage defect
`Φ_n(bQ, z) − Φ_n(b, z) − b Φ_n(bQ, Qz)` gets below every positive tolerance. -/
theorem phiBox_contiguity_agree [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : K) {ε : K} (hε : 0 < ε) :
    ∃ M, ∀ n, M ≤ n →
      |phiBox Q (b * Q) z n - phiBox Q b z n - b * phiBox Q (b * Q) (Q * z) n| ≤ ε := by
  obtain ⟨Az, hAz0, hAz⟩ := exists_sum_eAbs_bound hU hQ0 hQ1 z
  obtain ⟨Nb, hNb⟩ := exists_halving_index hQ0 hQ1 b
  have hC : 0 < Az * |b| + 1 := by positivity
  have hCu := hU _ hC
  have eC := Ring.mul_inverse_cancel _ hCu
  have hδ := mul_pos hε (QOU.Core.RingInverse.inverse_pos_of_pos hC hCu)
  obtain ⟨M, -, hM⟩ := abs_qExpEulerTerm_small hU hQ0 hQ1 hNb hδ
  refine ⟨M + 1, fun n hn => ?_⟩
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [phiBox_stage_contiguity hU hQ0 hQ1 b z m, abs_neg]
  have hsmall := hM m (by omega)
  have hbm := eAbs_nonneg Q b m
  have hterm : ∀ j ∈ range (m + 1),
      |qExpEulerTerm Q z j * (b * Q ^ j) * qExpEulerTerm Q (Q * (b * Q ^ j)) m| ≤
        eAbs Q z j * (|b| * eAbs Q b m) := by
    intro j _
    have hQj : |Q * Q ^ j| ≤ 1 := by
      rw [abs_of_nonneg (by positivity)]
      exact mul_le_one₀ hQ1.le (pow_nonneg hQ0.le j) (pow_le_one₀ hQ0.le hQ1.le)
    have h1 : eAbs Q (Q * (b * Q ^ j)) m ≤ eAbs Q b m := by
      rw [show Q * (b * Q ^ j) = (Q * Q ^ j) * b by ring]
      exact eAbs_mul_le hQj b m
    have h2 : |b * Q ^ j| ≤ |b| := by
      rw [abs_mul, abs_of_nonneg (pow_nonneg hQ0.le j)]
      exact mul_le_of_le_one_right (abs_nonneg b) (pow_le_one₀ hQ0.le hQ1.le)
    rw [abs_mul, abs_mul]
    change eAbs Q z j * |b * Q ^ j| * eAbs Q (Q * (b * Q ^ j)) m ≤ _
    have := eAbs_nonneg Q z j
    calc eAbs Q z j * |b * Q ^ j| * eAbs Q (Q * (b * Q ^ j)) m
        ≤ eAbs Q z j * |b| * eAbs Q b m :=
          mul_le_mul (mul_le_mul_of_nonneg_left h2 this) h1 (eAbs_nonneg _ _ _)
            (by positivity)
      _ = eAbs Q z j * (|b| * eAbs Q b m) := by ring
  have hsumz := hAz (m + 1)
  calc |∑ j ∈ range (m + 1),
          qExpEulerTerm Q z j * (b * Q ^ j) * qExpEulerTerm Q (Q * (b * Q ^ j)) m|
      ≤ ∑ j ∈ range (m + 1), eAbs Q z j * (|b| * eAbs Q b m) :=
        (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum hterm)
    _ = (∑ j ∈ range (m + 1), eAbs Q z j) * (|b| * eAbs Q b m) := by rw [Finset.sum_mul]
    _ ≤ Az * (|b| * eAbs Q b m) := mul_le_mul_of_nonneg_right hsumz (by positivity)
    _ ≤ (Az * |b| + 1) * (ε * Ring.inverse (Az * |b| + 1)) := by
        have hb0 := abs_nonneg b
        nlinarith [mul_nonneg hAz0 hb0]
    _ = ε := by linear_combination ε * eC

end QOU.Core.QHankelPhiCut
