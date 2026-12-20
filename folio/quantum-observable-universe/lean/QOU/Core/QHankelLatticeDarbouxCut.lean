/-
Copyright (c) 2026 litlfred. Released under CC BY 4.0.
-/
import QOU.Core.QHankelLatticeBoundsCut

/-!
# Lattice boxes and their Darboux relations on cuts (QHankel cut chain, stage 3c)

Stage 3c of the cut-form rewrite of `QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal`
(owner card 2026-12-11, "Cut forms, chain by chain"). Over an ordered commutative ring `K` with
`[Archimedean K]`, positive elements units (`hU`). The lattice step `p` and the order factor `t`
are units, so integer powers live in `Kˣ`. No `tsum`, no real number.

The unnormalised lattice state `G_t(k) = t^k Φ(Q t², Q^{k+1})`, `Q = p²`, is carried by its
square partial sums `latticeBox p t k n = t^k Φ_n(Q t², Q^{k+1})`. (The real
`qBesselLattice` divides by the constant `E(Q)`, which stage 3a bounds away from `0`.)

* `null_phiBox_contiguity_left`: `Φ_n(bQ, z) − Φ_n(b, z) − b Φ_n(bQ, Qz)` is null.
* `null_phiBox_contiguity_right`: `Φ_n(b, zQ) − Φ_n(b, z) − z Φ_n(Qb, zQ)` is null (Hahn's
  symmetry at every stage turns the left contiguity into the right one).
* `null_latticeBox_darboux_lower`: `G_t(k) − t G_t(k−1) − p^k G_{pt}(k)` is null, the cut form
  of `qBesselLattice_darboux_lower`.
* `null_latticeBox_darboux_raise`: `G_t(k) − p^{−k} G_{pt}(k) + p^{1−k} t G_{pt}(k+1)` is null,
  the cut form of `qBesselLattice_darboux_raise`.
* `null_latticeBox_jacobi`: `t (G_t(k+1) + G_t(k−1)) − (1 + t²) G_t(k) + Q^k G_t(k)` is null,
  the cut form of `qBesselLattice_jacobi_eq`.

No `sorry`, no axiom, no empirical input.
-/

noncomputable section

namespace QOU.Core.QHankelLatticeDarbouxCut

open Finset QOU.Transcendental.Nuclear.QHankelReal QOU.Core.QHankelEulerCut
  QOU.Core.QHankelPhiCut QOU.Core.QHankelLatticeBoundsCut

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **First contiguity on cuts, as a null sequence.** -/
theorem null_phiBox_contiguity_left [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : K) :
    Null (fun n => phiBox Q (b * Q) z n - phiBox Q b z n - b * phiBox Q (b * Q) (Q * z) n) :=
  fun _ hε => phiBox_contiguity_agree hU hQ0 hQ1 b z hε

/-- **Second contiguity on cuts:** `Φ_n(b, zQ) − Φ_n(b, z) − z Φ_n(Qb, zQ)` is null. -/
theorem null_phiBox_contiguity_right [Archimedean K] {Q : K} (hU : ∀ x : K, 0 < x → IsUnit x)
    (hQ0 : 0 < Q) (hQ1 : Q < 1) (b z : K) :
    Null (fun n => phiBox Q b (z * Q) n - phiBox Q b z n - z * phiBox Q (Q * b) (z * Q) n) := by
  have h := null_phiBox_contiguity_left hU hQ0 hQ1 z b
  simp only [phiBox_symm Q (z * Q) b, phiBox_symm Q z b, phiBox_symm Q (z * Q) (Q * b)] at h
  exact h

/-- The square partial sums of the unnormalised lattice state
`G_t(k) = t^k Φ(Q t², Q^{k+1})`, `Q = p²`. -/
def latticeBox (p t : Kˣ) (k : ℤ) (n : ℕ) : K :=
  ((t ^ k : Kˣ) : K) * phiBox ((p : K) ^ 2) ((p : K) ^ 2 * (t : K) ^ 2)
    (((p ^ 2) ^ (k + 1) : Kˣ) : K) n

/-- **Darboux lowering on cuts:** `G_t(k) − t G_t(k−1) − p^k G_{pt}(k)` is null. -/
theorem null_latticeBox_darboux_lower [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) (t : Kˣ) (k : ℤ) :
    Null (fun n => latticeBox p t k n - (t : K) * latticeBox p t (k - 1) n -
      ((p ^ k : Kˣ) : K) * latticeBox p (p * t) k n) := by
  set Q : K := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by rw [hQ]; nlinarith
  set z : K := (((p ^ 2) ^ k : Kˣ) : K) with hz
  have hzQ : (((p ^ 2) ^ (k + 1) : Kˣ) : K) = z * Q := by
    rw [zpow_add_one, Units.val_mul, Units.val_pow_eq_pow_val]
  have hkm : (((p ^ 2) ^ (k - 1 + 1) : Kˣ) : K) = z := by rw [sub_add_cancel]
  have htk : ((t ^ k : Kˣ) : K) = (t : K) * ((t ^ (k - 1) : Kˣ) : K) := by
    conv_lhs => rw [show k = k - 1 + 1 by ring, zpow_add_one]
    rw [Units.val_mul, mul_comm]
  have hpt : ((p ^ k : Kˣ) : K) * (((p * t) ^ k : Kˣ) : K) = z * ((t ^ k : Kˣ) : K) := by
    rw [hz, ← Units.val_mul, ← Units.val_mul, mul_zpow, ← mul_assoc, ← mul_zpow, ← sq]
  have hb : Q * (Q * (t : K) ^ 2) = Q * ((p * t : Kˣ) : K) ^ 2 := by
    rw [hQ, Units.val_mul]; ring
  have h := Null.const_mul hU ((t ^ k : Kˣ) : K)
    (null_phiBox_contiguity_right hU hQ0 hQ1 (Q * (t : K) ^ 2) z)
  have heq : (fun n => latticeBox p t k n - (t : K) * latticeBox p t (k - 1) n -
      ((p ^ k : Kˣ) : K) * latticeBox p (p * t) k n) = fun n => ((t ^ k : Kˣ) : K) *
      (phiBox Q (Q * (t : K) ^ 2) (z * Q) n - phiBox Q (Q * (t : K) ^ 2) z n -
        z * phiBox Q (Q * (Q * (t : K) ^ 2)) (z * Q) n) := by
    funext n
    unfold latticeBox
    rw [hkm, hzQ, ← hQ, ← hb]
    linear_combination phiBox Q (Q * (t : K) ^ 2) z n * htk -
      phiBox Q (Q * (Q * (t : K) ^ 2)) (z * Q) n * hpt
  rw [heq]
  exact h

/-- **Darboux raising on cuts:** `G_t(k) − p^{−k} G_{pt}(k) + p^{1−k} t G_{pt}(k+1)` is null. -/
theorem null_latticeBox_darboux_raise [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) (t : Kˣ) (k : ℤ) :
    Null (fun n => latticeBox p t k n - ((p ^ (-k) : Kˣ) : K) * latticeBox p (p * t) k n +
      ((p ^ (1 - k) : Kˣ) : K) * (t : K) * latticeBox p (p * t) (k + 1) n) := by
  set Q : K := (p : K) ^ 2 with hQ
  have hQ0 : 0 < Q := by positivity
  have hQ1 : Q < 1 := by rw [hQ]; nlinarith
  set w : K := (((p ^ 2) ^ (k + 1) : Kˣ) : K) with hw
  have hwQ : (((p ^ 2) ^ (k + 1 + 1) : Kˣ) : K) = Q * w := by
    rw [zpow_add_one, Units.val_mul, Units.val_pow_eq_pow_val, mul_comm]
  have hb2 : Q * (t : K) ^ 2 * Q = Q * ((p * t : Kˣ) : K) ^ 2 := by
    rw [hQ, Units.val_mul]; ring
  have hA : ((p ^ (-k) : Kˣ) : K) * (((p * t) ^ k : Kˣ) : K) = ((t ^ k : Kˣ) : K) := by
    rw [← Units.val_mul, mul_zpow, ← mul_assoc, ← zpow_add, neg_add_cancel, zpow_zero, one_mul]
  have hBu : p ^ (1 - k) * t * (p * t) ^ (k + 1) = t ^ k * (p ^ 2 * t ^ 2) := by
    rw [mul_zpow, mul_mul_mul_comm]
    have e1 : p ^ (1 - k) * p ^ (k + 1) = p ^ 2 := by
      rw [← zpow_add, show 1 - k + (k + 1) = ((2 : ℕ) : ℤ) by push_cast; ring, zpow_natCast]
    have e2 : t * t ^ (k + 1) = t ^ k * t ^ 2 := by
      rw [← zpow_one_add, ← zpow_natCast, ← zpow_add]; congr 1; push_cast; ring
    rw [e1, e2, mul_left_comm]
  have hB : ((p ^ (1 - k) : Kˣ) : K) * (t : K) * (((p * t) ^ (k + 1) : Kˣ) : K) =
      ((t ^ k : Kˣ) : K) * (Q * (t : K) ^ 2) := by
    have := congrArg Units.val hBu
    simpa only [Units.val_mul, Units.val_pow_eq_pow_val, hQ] using this
  have h := Null.const_mul hU (-((t ^ k : Kˣ) : K))
    (null_phiBox_contiguity_left hU hQ0 hQ1 (Q * (t : K) ^ 2) w)
  have heq : (fun n => latticeBox p t k n - ((p ^ (-k) : Kˣ) : K) * latticeBox p (p * t) k n +
      ((p ^ (1 - k) : Kˣ) : K) * (t : K) * latticeBox p (p * t) (k + 1) n) = fun n =>
      -((t ^ k : Kˣ) : K) * (phiBox Q (Q * (t : K) ^ 2 * Q) w n - phiBox Q (Q * (t : K) ^ 2) w n -
        Q * (t : K) ^ 2 * phiBox Q (Q * (t : K) ^ 2 * Q) (Q * w) n) := by
    funext n
    unfold latticeBox
    rw [hwQ, ← hQ, ← hb2]
    linear_combination phiBox Q (Q * (t : K) ^ 2 * Q) w n * hA * (-1) +
      phiBox Q (Q * (t : K) ^ 2 * Q) (Q * w) n * hB
  rw [heq]
  exact h

/-- **The lattice Jacobi equation on cuts:**
`t (G_t(k+1) + G_t(k−1)) − (1 + t²) G_t(k) + Q^k G_t(k)` is null, the cut form of the real
`qBesselLattice_jacobi_eq` (the three-term recurrence the window identity runs on). -/
theorem null_latticeBox_jacobi [Archimedean K] (hU : ∀ x : K, 0 < x → IsUnit x)
    {p : Kˣ} (hp0 : 0 < (p : K)) (hp1 : (p : K) < 1) (t : Kˣ) (k : ℤ) :
    Null (fun n => (t : K) * (latticeBox p t (k + 1) n + latticeBox p t (k - 1) n) -
      (1 + (t : K) ^ 2) * latticeBox p t k n +
      (((p ^ 2) ^ k : Kˣ) : K) * latticeBox p t k n) := by
  have d1 := null_latticeBox_darboux_lower hU hp0 hp1 t k
  have d1n := null_latticeBox_darboux_lower hU hp0 hp1 t (k + 1)
  have d2 := null_latticeBox_darboux_raise hU hp0 hp1 t k
  have e1 : (((p ^ 2) ^ k : Kˣ) : K) * ((p ^ (-k) : Kˣ) : K) = ((p ^ k : Kˣ) : K) := by
    rw [← Units.val_mul]; congr 1; group
  have e2 : (((p ^ 2) ^ k : Kˣ) : K) * ((p ^ (1 - k) : Kˣ) : K) = ((p ^ (k + 1) : Kˣ) : K) := by
    rw [← Units.val_mul]; congr 1; group
  have h := ((d1n.const_mul hU (t : K)).add hU (d1.const_mul hU (-1))).add hU
    (d2.const_mul hU (((p ^ 2) ^ k : Kˣ) : K))
  have heq : (fun n => (t : K) * (latticeBox p t (k + 1) n + latticeBox p t (k - 1) n) -
      (1 + (t : K) ^ 2) * latticeBox p t k n +
      (((p ^ 2) ^ k : Kˣ) : K) * latticeBox p t k n) = fun n =>
      (t : K) * (latticeBox p t (k + 1) n - (t : K) * latticeBox p t (k + 1 - 1) n -
          ((p ^ (k + 1) : Kˣ) : K) * latticeBox p (p * t) (k + 1) n) +
        -1 * (latticeBox p t k n - (t : K) * latticeBox p t (k - 1) n -
          ((p ^ k : Kˣ) : K) * latticeBox p (p * t) k n) +
        (((p ^ 2) ^ k : Kˣ) : K) * (latticeBox p t k n -
          ((p ^ (-k) : Kˣ) : K) * latticeBox p (p * t) k n +
          ((p ^ (1 - k) : Kˣ) : K) * (t : K) * latticeBox p (p * t) (k + 1) n) := by
    funext n
    rw [show k + 1 - 1 = k by ring]
    linear_combination latticeBox p (p * t) k n * e1 -
      (t : K) * latticeBox p (p * t) (k + 1) n * e2
  rw [heq]
  exact h

end QOU.Core.QHankelLatticeDarbouxCut
