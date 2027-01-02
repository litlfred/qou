import QOU.Core.EuclideanSqrt
import QOU.MassTheory.YoungTL6

/-!
# Young's form of `(4,2)` is Hoefsmit's orthogonal form

`QOU.Mass.YoungTL6` models the `H₆(q)` irreducible `(4,2)` in Young's rational normalisation, where
a swap pair `(i, j)` of standard tableaux carries `[[a, 1], [aa′ + 1, a′]]`. The corpus
(`computations/hoefsmit_mpmath.py`) uses Hoefsmit's orthogonal normalisation `[[a, b], [b, a′]]`,
with, literally as there,

  `a = h/(1 − q^{−2ρ})`, `a′ = h/(1 − q^{2ρ})`, `b = √|aa′ + 1|`, `h = q − q⁻¹`,

`ρ` the content difference. `orth42 k q` is that matrix. The two are conjugate by the diagonal
`hoefsmitD q`, whose entries are monomials in the three `b`'s that occur (`ρ = −2, −3, −4`):
`hoefsmitD · young42 k = orth42 k · hoefsmitD` (`orth_intertwine_k`), with inverse
`hoefsmitDInv`.

The matrices come from `computations/probes/hoefsmit_orth42_lean_gen.py`; the proofs are written here. Nothing numerical
enters.
-/

namespace QOU.Mass.HoefsmitOrth42

open QOU.Mass.YoungTL6 QOU.KernelOperator

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- Integer powers of `q` via `Ring.inverse`, coinciding with `q ^ z` over any field. -/
noncomputable def zpowR (q : K) : ℤ → K
  | Int.ofNat n => q ^ n
  | Int.negSucc n => Ring.inverse q ^ (n + 1)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- Hoefsmit's `a = h/(1 − q^{−2ρ})`. -/
noncomputable def hA (ρ : ℤ) (q : K) : K :=
  (q - Ring.inverse q) * Ring.inverse (1 - zpowR q (-2 * ρ))

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
/-- Hoefsmit's `a′ = h/(1 − q^{2ρ})`. -/
noncomputable def hA' (ρ : ℤ) (q : K) : K :=
  (q - Ring.inverse q) * Ring.inverse (1 - zpowR q (2 * ρ))

/-- Hoefsmit's off-diagonal `b = √|aa′ + 1|`. -/
noncomputable def hB (ρ : ℤ) (q : K) : K := QOU.Core.EuclideanSqrt.sqrt |hA ρ q * hA' ρ q + 1|

/-! ### Ring-inverse and cyclotomic-unit helpers -/

section RingHelpers
omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]

theorem isUnit_ring_inverse {a : K} (ha : IsUnit a) : IsUnit (Ring.inverse a) :=
  isUnit_iff_exists_inv.mpr ⟨a, Ring.inverse_mul_cancel a ha⟩

theorem mul_ring_inverse_eq_mul_ring_inverse {a b c d : K} (hb : IsUnit b) (hd : IsUnit d)
    (h : a * d = c * b) : a * Ring.inverse b = c * Ring.inverse d := by
  have h1 : a * Ring.inverse b * (b * d) = c * Ring.inverse d * (b * d) := by
    calc a * Ring.inverse b * (b * d) = a * (Ring.inverse b * b) * d := by ring
      _ = a * 1 * d := by rw [Ring.inverse_mul_cancel b hb]
      _ = a * d := by ring
      _ = c * b := h
      _ = c * 1 * b := by ring
      _ = c * (Ring.inverse d * d) * b := by rw [Ring.inverse_mul_cancel d hd]
      _ = c * Ring.inverse d * (b * d) := by ring
  have hbd : IsUnit (b * d) := hb.mul hd
  have h2 := congrArg (· * Ring.inverse (b * d)) h1
  simpa [mul_assoc, Ring.mul_inverse_cancel _ hbd] using h2

theorem ring_inverse_mul_eq_mul_ring_inverse {a b c d : K} (ha : IsUnit a) (hd : IsUnit d)
    (h : b * d = c * a) : Ring.inverse a * b = c * Ring.inverse d := by
  rw [mul_comm (Ring.inverse a) b]
  exact mul_ring_inverse_eq_mul_ring_inverse ha hd h

theorem ring_inverse_mul_eq_of_eq_mul {a b c : K} (ha : IsUnit a) (h : b = c * a) :
    Ring.inverse a * b = c := by
  rw [h, ← mul_assoc, mul_comm (Ring.inverse a) c, mul_assoc, Ring.inverse_mul_cancel a ha, mul_one]

theorem isUnit_qsq_add_one {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 2 + 1) := by
  have h : IsUnit ((q ^ 2 + 1) * (q ^ 2 - 1)) := by
    have h4 := hpowU 2 (by decide)
    rwa [show q ^ (2 * 2) - 1 = (q ^ 2 + 1) * (q ^ 2 - 1) by ring] at h4
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_q4_add_one {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 4 + 1) := by
  have h : IsUnit ((q ^ 4 + 1) * (q ^ 4 - 1)) := by
    have h8 := hpowU 4 (by decide)
    rwa [show q ^ (2 * 4) - 1 = (q ^ 4 + 1) * (q ^ 4 - 1) by ring] at h8
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_cyclo3_neg {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 2 - q + 1) := by
  have h : IsUnit ((q ^ 2 - q + 1) * ((q ^ 2 - 1) * (q ^ 2 + q + 1))) := by
    have h6 := hpowU 3 (by decide)
    rwa [show q ^ (2 * 3) - 1 = (q ^ 2 - q + 1) * ((q ^ 2 - 1) * (q ^ 2 + q + 1)) by ring] at h6
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_cyclo3_pos {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 2 + q + 1) := by
  have h : IsUnit ((q ^ 2 + q + 1) * ((q ^ 2 - 1) * (q ^ 2 - q + 1))) := by
    have h6 := hpowU 3 (by decide)
    rwa [show q ^ (2 * 3) - 1 = (q ^ 2 + q + 1) * ((q ^ 2 - 1) * (q ^ 2 - q + 1)) by ring] at h6
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_cyclo5_neg {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 4 - q ^ 3 + q ^ 2 - q + 1) := by
  have h : IsUnit ((q ^ 4 - q ^ 3 + q ^ 2 - q + 1) *
      ((q ^ 2 - 1) * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1))) := by
    have h10 := hpowU 5 (by decide)
    rwa [show q ^ (2 * 5) - 1 =
      (q ^ 4 - q ^ 3 + q ^ 2 - q + 1) * ((q ^ 2 - 1) * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1)) by ring]
      at h10
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_cyclo5_pos {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) := by
  have h : IsUnit ((q ^ 4 + q ^ 3 + q ^ 2 + q + 1) *
      ((q ^ 2 - 1) * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1))) := by
    have h10 := hpowU 5 (by decide)
    rwa [show q ^ (2 * 5) - 1 =
      (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) * ((q ^ 2 - 1) * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1)) by ring]
      at h10
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_cyclo6 {q : K} (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    IsUnit (q ^ 4 - q ^ 2 + 1) := by
  have h : IsUnit ((q ^ 4 - q ^ 2 + 1) * ((q ^ 6 - 1) * (q ^ 2 + 1))) := by
    have h12 := hpowU 6 (by decide)
    rwa [show q ^ (2 * 6) - 1 = (q ^ 4 - q ^ 2 + 1) * ((q ^ 6 - 1) * (q ^ 2 + 1)) by ring] at h12
  exact isUnit_of_mul_isUnit_left h

theorem isUnit_dY_42 {q : K} (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : IsUnit (dY q) := by
  rw [dY]
  exact (((hqU.mul ((isUnit_qsq_add_one hpowU).pow 2)).mul ((isUnit_q4_add_one hpowU).pow 2)).mul
    ((isUnit_cyclo3_neg hpowU).pow 2)).mul ((isUnit_cyclo3_pos hpowU).pow 2)

end RingHelpers

omit [QOU.Core.EuclideanSqrt K] in
theorem ring_inverse_pos {a : K} (ha : 0 < a) (hu : IsUnit a) : 0 < Ring.inverse a := by
  rcases lt_trichotomy (Ring.inverse a) 0 with hlt | heq | hgt
  · exfalso
    have h1 : a * Ring.inverse a < 0 := mul_neg_of_pos_of_neg ha hlt
    rw [Ring.mul_inverse_cancel a hu] at h1
    exact not_lt_of_ge zero_le_one h1
  · exfalso
    have h1 := Ring.mul_inverse_cancel a hu
    rw [heq, mul_zero] at h1
    exact zero_ne_one h1
  · exact hgt

/-! ### The coefficients at every axial distance -/

section General
omit [QOU.Core.EuclideanSqrt K]
variable {q : K} (hq : 1 < q)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `a'` at axial distance `ρ` is `a` at `-ρ`. -/
theorem hA'_eq (ρ : ℤ) (q : K) : hA' ρ q = hA (-ρ) q := by simp [hA, hA']

include hq in
/-- The two cyclotomic factors that `positivity` does not see. -/
theorem cyclo_pos : 0 < q ^ 2 - q + 1 ∧ 0 < q ^ 4 - q ^ 3 + q ^ 2 - q + 1 :=
  ⟨by nlinarith, by nlinarith [mul_pos (by positivity : (0:K) < q ^ 3) (by linarith : (0:K) < q - 1)]⟩

include hq in
theorem pow_sub_one_pos {n : ℕ} (hn : n ≠ 0) : 0 < q ^ n - 1 := sub_pos.2 (one_lt_pow₀ hq hn)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `a` at axial distance `-n`, for every `n ≥ 1`. -/
theorem hA_neg (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} (hn : n ≠ 0) :
    hA (-(n : ℤ)) q = -(q ^ 2 - 1) * Ring.inverse (q * (q ^ (2 * n) - 1)) := by
  have hU : IsUnit (q ^ (2 * n) - 1) := hpowU n hn
  have hneg : IsUnit (1 - q ^ (2 * n)) := by
    rw [show 1 - q ^ (2 * n) = -(q ^ (2 * n) - 1) by ring]; exact hU.neg
  have hz : zpowR q (-2 * -(n : ℤ)) = q ^ (2 * n) := by
    rw [show (-2 : ℤ) * -(n : ℤ) = ((2 * n : ℕ) : ℤ) by push_cast; ring]; rfl
  rw [hA, hz]
  refine mul_ring_inverse_eq_mul_ring_inverse hneg (hqU.mul hU) ?_
  linear_combination (q ^ (2 * n) - 1) * (-Ring.mul_inverse_cancel q hqU)

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `a` at axial distance `n`, for every `n ≥ 1`. -/
theorem hA_pos (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} (hn : n ≠ 0) :
    hA (n : ℤ) q = q ^ (2 * n) * (q ^ 2 - 1) * Ring.inverse (q * (q ^ (2 * n) - 1)) := by
  have hU : IsUnit (q ^ (2 * n) - 1) := hpowU n hn
  have hq2n : IsUnit (q ^ (2 * n)) := hqU.pow (2 * n)
  have hz : zpowR q (-2 * (n : ℤ)) = Ring.inverse q ^ (2 * n) := by
    have hm : 2 * n ≠ 0 := mul_ne_zero two_ne_zero hn
    obtain ⟨m, hm'⟩ := Nat.exists_eq_succ_of_ne_zero hm
    rw [show -2 * (n : ℤ) = Int.negSucc m by omega, zpowR, hm']
  have hmul_inv : q ^ (2 * n) * Ring.inverse q ^ (2 * n) = 1 := by
    rw [← mul_pow, Ring.mul_inverse_cancel q hqU, one_pow]
  have h1sub : IsUnit (1 - Ring.inverse q ^ (2 * n)) := by
    have hfac : q ^ (2 * n) * (1 - Ring.inverse q ^ (2 * n)) = q ^ (2 * n) - 1 := by
      linear_combination -hmul_inv
    exact isUnit_of_mul_isUnit_right (hfac.symm ▸ hU)
  rw [hA, hz]
  refine mul_ring_inverse_eq_mul_ring_inverse h1sub (hqU.mul hU) ?_
  linear_combination -(q ^ (2 * n) - 1) * Ring.mul_inverse_cancel q hqU +
    (q ^ 2 - 1) * hmul_inv

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `hA_neg` with the fraction in lowest terms. -/
theorem hA_neg_eq (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} (hn : n ≠ 0) {c d : K} (hd : IsUnit d)
    (h : -(q ^ 2 - 1) * d = c * (q * (q ^ (2 * n) - 1))) :
    hA (-(n : ℤ)) q = c * Ring.inverse d := by
  rw [hA_neg hqU hpowU hn]
  exact mul_ring_inverse_eq_mul_ring_inverse (hqU.mul (hpowU n hn)) hd h

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- `hA_pos` with the fraction in lowest terms. -/
theorem hA_pos_eq (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} (hn : n ≠ 0) {c d : K} (hd : IsUnit d)
    (h : q ^ (2 * n) * (q ^ 2 - 1) * d = c * (q * (q ^ (2 * n) - 1))) :
    hA (n : ℤ) q = c * Ring.inverse d := by
  rw [hA_pos hqU hpowU hn]
  exact mul_ring_inverse_eq_mul_ring_inverse (hqU.mul (hpowU n hn)) hd h

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem hA_mul_hA' (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} : hA (-((n + 1 : ℕ) : ℤ)) q * hA' (-((n + 1 : ℕ) : ℤ)) q + 1 =
    (q ^ (2 * n + 4) - 1) * (q ^ (2 * n) - 1) * Ring.inverse ((q ^ (2 * n + 2) - 1) ^ 2) := by
  have hU : IsUnit (q ^ (2 * (n + 1)) - 1) := hpowU (n + 1) n.succ_ne_zero
  have hqD : IsUnit (q * (q ^ (2 * (n + 1)) - 1)) := hqU.mul hU
  have h2n2 : (2 * (n + 1) : ℕ) = 2 * n + 2 := rfl
  rw [hA'_eq, neg_neg, hA_neg hqU hpowU n.succ_ne_zero, hA_pos hqU hpowU n.succ_ne_zero]
  set D := q * (q ^ (2 * (n + 1)) - 1)
  have hD2 : IsUnit (D ^ 2) := hqD.pow 2
  have hinv_sq : Ring.inverse D * Ring.inverse D = Ring.inverse (D ^ 2) := by
    have h1 : D ^ 2 * (Ring.inverse D * Ring.inverse D) = 1 := by
      calc D ^ 2 * (Ring.inverse D * Ring.inverse D)
          = (D * Ring.inverse D) * (D * Ring.inverse D) := by ring
        _ = 1 * 1 := by rw [Ring.mul_inverse_cancel D hqD]
        _ = 1 := one_mul 1
    have h2 := congrArg (Ring.inverse (D ^ 2) * ·) h1
    simpa [← mul_assoc, Ring.inverse_mul_cancel (D ^ 2) hD2] using h2
  have hlhs : -(q ^ 2 - 1) * Ring.inverse D *
      (q ^ (2 * (n + 1)) * (q ^ 2 - 1) * Ring.inverse D) + 1 =
      (-(q ^ 2 - 1) * (q ^ (2 * (n + 1)) * (q ^ 2 - 1)) + D ^ 2) * Ring.inverse (D ^ 2) := by
    rw [add_mul, Ring.mul_inverse_cancel (D ^ 2) hD2, ← hinv_sq]
    ring
  rw [hlhs]
  have hU2 : IsUnit ((q ^ (2 * n + 2) - 1) ^ 2) := (h2n2 ▸ hU).pow 2
  refine mul_ring_inverse_eq_mul_ring_inverse hD2 hU2 ?_
  dsimp [D]
  rw [h2n2]
  ring

variable [QOU.Core.EuclideanSqrt K]
include hq in
/-- `b² = [n+2][n]/[n+1]²` at axial distance `±(n+1)`, for every `n`. -/
theorem hB_neg_sq (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) (n : ℕ) :
    hB (-((n + 1 : ℕ) : ℤ)) q ^ 2 =
    (q ^ (2 * n + 4) - 1) * (q ^ (2 * n) - 1) * Ring.inverse ((q ^ (2 * n + 2) - 1) ^ 2) := by
  rw [hB, QOU.Core.EuclideanSqrt.sq_sqrt (abs_nonneg _), hA_mul_hA' hqU hpowU, abs_of_nonneg]
  have hU : IsUnit ((q ^ (2 * n + 2) - 1) ^ 2) :=
    (show (2 * n + 2 : ℕ) = 2 * (n + 1) by omega ▸ hpowU (n + 1) n.succ_ne_zero).pow 2
  have hpos_den : 0 < (q ^ (2 * n + 2) - 1) ^ 2 :=
    pow_pos (pow_sub_one_pos hq (by omega)) 2
  exact mul_nonneg
    (mul_nonneg (pow_sub_one_pos hq (by omega)).le (sub_nonneg.2 (one_le_pow₀ hq.le)))
    (ring_inverse_pos hpos_den hU).le

include hq in
theorem hB_neg_pos (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} (hn : n ≠ 0) : 0 < hB (-((n + 1 : ℕ) : ℤ)) q := by
  refine lt_of_le_of_ne (QOU.Core.EuclideanSqrt.sqrt_nonneg _) fun h => ?_
  have hsq := hB_neg_sq hq hqU hpowU n
  rw [← h, zero_pow two_ne_zero] at hsq
  have hU : IsUnit ((q ^ (2 * n + 2) - 1) ^ 2) :=
    (show (2 * n + 2 : ℕ) = 2 * (n + 1) by omega ▸ hpowU (n + 1) n.succ_ne_zero).pow 2
  have hpos : 0 < (q ^ (2 * n + 4) - 1) * (q ^ (2 * n) - 1) *
      Ring.inverse ((q ^ (2 * n + 2) - 1) ^ 2) :=
    mul_pos (mul_pos (pow_sub_one_pos hq (by omega)) (pow_sub_one_pos hq (by omega)))
      (ring_inverse_pos (pow_pos (pow_sub_one_pos hq (by omega)) 2) hU)
  exact hpos.ne hsq

include hq in
theorem isUnit_hB_neg (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1))
    {n : ℕ} (hn : n ≠ 0) : IsUnit (hB (-((n + 1 : ℕ) : ℤ)) q) := by
  have hsq := hB_neg_sq hq hqU hpowU n
  have h1 : IsUnit (q ^ (2 * n + 4) - 1) := by
    simpa [show 2 * (n + 2) = 2 * n + 4 by omega] using hpowU (n + 2) (by omega)
  have h2 : IsUnit (q ^ (2 * n) - 1) := hpowU n hn
  have h3 : IsUnit ((q ^ (2 * n + 2) - 1) ^ 2) := by
    simpa [show 2 * (n + 1) = 2 * n + 2 by omega] using (hpowU (n + 1) n.succ_ne_zero).pow 2
  have hsqU : IsUnit (hB (-((n + 1 : ℕ) : ℤ)) q * hB (-((n + 1 : ℕ) : ℤ)) q) := by
    rw [← sq, hsq]
    exact (h1.mul h2).mul (isUnit_ring_inverse h3)
  exact isUnit_of_mul_isUnit_left hsqU

end General

section Diagonal
variable {A : Type*} [CommRing A] {n : Type*} [Fintype n] [DecidableEq n]

/-- An invertible diagonal operator, over any commutative ring and for every size. -/
theorem kop_diag_inv {d e : n → A} (h : ∀ i, d i * e i = 1) :
    kop (fun i j => if i = j then d i else 0) * kop (fun i j => if i = j then e i else 0) = 1 ∧
      kop (fun i j => if i = j then e i else 0) * kop (fun i j => if i = j then d i else 0) = 1 := by
  simp only [kop_diag_mul, h, mul_comm (e _)]
  exact ⟨kop_diag_one, kop_diag_one⟩

/-- **Diagonal change of basis**, over any commutative ring and for every size: the operator with
kernel `c · Y` becomes the operator with kernel `O` as soon as their entries agree up to the
diagonal scalars. -/
theorem kop_diag_intertwine {d : n → A} {c : A} {Y O : n → n → A}
    (h : ∀ a b, d a * (c * Y a b) = O a b * d b) :
    kop (fun i j => if i = j then d i else 0) * c • kop Y =
      kop O * kop (fun i j => if i = j then d i else 0) := by
  refine ext_ent fun a b => ?_
  have := h a b
  simp [ent_mul, ent_smul, ent_kop]
  linear_combination this

end Diagonal

section Scale
omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]
variable {M : Type*} [Ring M] [Module K M] {q d : K}

theorem inv_smul_scale (hq : IsUnit q) (hd : IsUnit d) (X : M) :
    Ring.inverse d • X = Ring.inverse (q * d) • (q • X) := by
  rw [smul_smul]
  congr 1
  have h : Ring.inverse (q * d) * q = 1 * Ring.inverse d :=
    ring_inverse_mul_eq_mul_ring_inverse (hq.mul hd) hd (by ring)
  simpa using h.symm

theorem inv_smul_sub_scale (hq : IsUnit q) (hd : IsUnit d) (X : M) :
    Ring.inverse (q * d) • X - (q - Ring.inverse q) • (1 : M) =
      Ring.inverse (q * d) • (X - (d * (q ^ 2 - 1)) • (1 : M)) := by
  have h : Ring.inverse (q * d) * (d * (q ^ 2 - 1)) = q - Ring.inverse q := by
    refine ring_inverse_mul_eq_of_eq_mul (hq.mul hd) ?_
    linear_combination d * Ring.mul_inverse_cancel q hq
  rw [smul_sub, smul_smul, h]

end Scale

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_m4 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA (-4) q = (-1) * Ring.inverse ((q) * (q ^ 2 + 1) * (q ^ 4 + 1)) :=
  hA_neg_eq hqU hpowU (n := 4) (by decide)
    ((hqU.mul (isUnit_qsq_add_one hpowU)).mul (isUnit_q4_add_one hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_m4 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' (-4) q = (q ^ 7) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) :=
  (hA'_eq _ q).trans <| hA_pos_eq hqU hpowU (n := 4) (by decide)
    ((isUnit_qsq_add_one hpowU).mul (isUnit_q4_add_one hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_m3 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA (-3) q = (-1) * Ring.inverse ((q) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  hA_neg_eq hqU hpowU (n := 3) (by decide)
    ((hqU.mul (isUnit_cyclo3_neg hpowU)).mul (isUnit_cyclo3_pos hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_m3 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' (-3) q = (q ^ 5) * Ring.inverse ((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  (hA'_eq _ q).trans <| hA_pos_eq hqU hpowU (n := 3) (by decide)
    ((isUnit_cyclo3_neg hpowU).mul (isUnit_cyclo3_pos hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_m2 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA (-2) q = (-1) * Ring.inverse ((q) * (q ^ 2 + 1)) :=
  hA_neg_eq hqU hpowU (n := 2) (by decide) (hqU.mul (isUnit_qsq_add_one hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_m2 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' (-2) q = (q ^ 3) * Ring.inverse ((q ^ 2 + 1)) :=
  (hA'_eq _ q).trans <| hA_pos_eq hqU hpowU (n := 2) (by decide)
    (isUnit_qsq_add_one hpowU) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_m1 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA (-1) q = (-1) * Ring.inverse ((q)) :=
  hA_neg_eq hqU hpowU (n := 1) (by decide) hqU (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_m1 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' (-1) q = q :=
  (hA'_eq _ q).trans <|
    (hA_pos_eq hqU hpowU (n := 1) (d := 1) (by decide) isUnit_one (by ring)).trans
      (by simp)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_p1 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA 1 q = q :=
  (hA_pos_eq hqU hpowU (n := 1) (d := 1) (by decide) isUnit_one (by ring)).trans (by simp)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_p1 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' 1 q = (-1) * Ring.inverse ((q)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hqU hpowU (n := 1) (by decide) hqU (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_p2 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA 2 q = (q ^ 3) * Ring.inverse ((q ^ 2 + 1)) :=
  hA_pos_eq hqU hpowU (n := 2) (by decide) (isUnit_qsq_add_one hpowU) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_p2 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' 2 q = (-1) * Ring.inverse ((q) * (q ^ 2 + 1)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hqU hpowU (n := 2) (by decide)
    (hqU.mul (isUnit_qsq_add_one hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_p3 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA 3 q = (q ^ 5) * Ring.inverse ((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  hA_pos_eq hqU hpowU (n := 3) (by decide)
    ((isUnit_cyclo3_neg hpowU).mul (isUnit_cyclo3_pos hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_p3 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' 3 q = (-1) * Ring.inverse ((q) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hqU hpowU (n := 3) (by decide)
    ((hqU.mul (isUnit_cyclo3_neg hpowU)).mul (isUnit_cyclo3_pos hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA_p4 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA 4 q = (q ^ 7) * Ring.inverse ((q ^ 2 + 1) * (q ^ 4 + 1)) :=
  hA_pos_eq hqU hpowU (n := 4) (by decide)
    ((isUnit_qsq_add_one hpowU).mul (isUnit_q4_add_one hpowU)) (by ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem hA'_p4 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hA' 4 q = (-1) * Ring.inverse ((q) * (q ^ 2 + 1) * (q ^ 4 + 1)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hqU hpowU (n := 4) (by decide)
    ((hqU.mul (isUnit_qsq_add_one hpowU)).mul (isUnit_q4_add_one hpowU)) (by ring)

theorem hB_m4_sq (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hB (-4) q ^ 2 = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1) *
      (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) ^ 2) := by
  exact (hB_neg_sq hq hqU hpowU 3).trans <| mul_ring_inverse_eq_mul_ring_inverse
    ((hpowU 4 (by decide)).pow 2)
    (((isUnit_qsq_add_one hpowU).pow 2).mul ((isUnit_q4_add_one hpowU).pow 2)) (by ring)

theorem hB_m4_pos (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : 0 < hB (-4) q :=
  hB_neg_pos hq hqU hpowU (n := 3) (by decide)

theorem isUnit_hB_m4 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : IsUnit (hB (-4) q) :=
  isUnit_hB_neg hq hqU hpowU (n := 3) (by decide)

theorem hB_m3_sq (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hB (-3) q ^ 2 = (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) *
      Ring.inverse ((q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) := by
  exact (hB_neg_sq hq hqU hpowU 2).trans <| mul_ring_inverse_eq_mul_ring_inverse
    ((hpowU 3 (by decide)).pow 2)
    (((isUnit_cyclo3_neg hpowU).pow 2).mul ((isUnit_cyclo3_pos hpowU).pow 2)) (by ring)

theorem hB_m3_pos (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : 0 < hB (-3) q :=
  hB_neg_pos hq hqU hpowU (n := 2) (by decide)

theorem isUnit_hB_m3 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : IsUnit (hB (-3) q) :=
  isUnit_hB_neg hq hqU hpowU (n := 2) (by decide)

theorem hB_m2_sq (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hB (-2) q ^ 2 = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * Ring.inverse ((q ^ 2 + 1) ^ 2) := by
  exact (hB_neg_sq hq hqU hpowU 1).trans <| mul_ring_inverse_eq_mul_ring_inverse
    ((hpowU 2 (by decide)).pow 2) ((isUnit_qsq_add_one hpowU).pow 2) (by ring)

theorem hB_m2_pos (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : 0 < hB (-2) q :=
  hB_neg_pos hq hqU hpowU (n := 1) (by decide)

theorem isUnit_hB_m2 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) : IsUnit (hB (-2) q) :=
  isUnit_hB_neg hq hqU hpowU (n := 1) (by decide)

/-- The diagonal rescaling from Young's normalisation to Hoefsmit's orthogonal one. -/
noncomputable def hoefsmitD (q : K) : Module.End K (Fin 9 → K) :=
  kop fun i j => if i = j then ![hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2, hB (-3) q ^ 2 * hB (-2) q ^ 2, hB (-3) q * hB (-2) q ^ 2, hB (-3) q * hB (-2) q ^ 2, hB (-2) q ^ 2, hB (-2) q, hB (-3) q * hB (-2) q, hB (-2) q, 1] i else 0

/-- Its inverse. -/
noncomputable def hoefsmitDInv (q : K) : Module.End K (Fin 9 → K) :=
  kop fun i j => if i = j then ![Ring.inverse (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2), Ring.inverse (hB (-3) q ^ 2 * hB (-2) q ^ 2), Ring.inverse (hB (-3) q * hB (-2) q ^ 2), Ring.inverse (hB (-3) q * hB (-2) q ^ 2), Ring.inverse (hB (-2) q ^ 2), Ring.inverse (hB (-2) q), Ring.inverse (hB (-3) q * hB (-2) q), Ring.inverse (hB (-2) q), Ring.inverse (1)] i else 0

theorem hoefsmitD_isInv (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * hoefsmitDInv q = 1 ∧ hoefsmitDInv q * hoefsmitD q = 1 := by
  have h4 := isUnit_hB_m4 q hq hqU hpowU
  have h3 := isUnit_hB_m3 q hq hqU hpowU
  have h2 := isUnit_hB_m2 q hq hqU hpowU
  refine kop_diag_inv fun i => ?_
  fin_cases i
  · exact Ring.mul_inverse_cancel _ ((h4.mul (h3.pow 2)).mul (h2.pow 2))
  · exact Ring.mul_inverse_cancel _ ((h3.pow 2).mul (h2.pow 2))
  · exact Ring.mul_inverse_cancel _ (h3.mul (h2.pow 2))
  · exact Ring.mul_inverse_cancel _ (h3.mul (h2.pow 2))
  · exact Ring.mul_inverse_cancel _ (h2.pow 2)
  · exact Ring.mul_inverse_cancel _ h2
  · exact Ring.mul_inverse_cancel _ (h3.mul h2)
  · exact Ring.mul_inverse_cancel _ h2
  · exact Ring.mul_inverse_cancel _ isUnit_one

theorem hoefsmitD_mul_inv (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * hoefsmitDInv q = 1 :=
  (hoefsmitD_isInv q hq hqU hpowU).1

theorem hoefsmitD_inv_mul (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitDInv q * hoefsmitD q = 1 :=
  (hoefsmitD_isInv q hq hqU hpowU).2

/-- Hoefsmit's orthogonal `σ_{k+1}` on `(4,2)`, exactly as in `hoefsmit_mpmath.py`. -/
noncomputable def orth42 (k : Fin 5) (q : K) : Module.End K (Fin 9 → K) :=
  ![kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA 1 q, 0, 0, 0, 0, 0], ![0, 0, 0, 0, hA 1 q, 0, 0, 0, 0], ![0, 0, 0, 0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA (-1) q, 0, 0], ![0, 0, 0, 0, 0, 0, 0, hA (-1) q, 0], ![0, 0, 0, 0, 0, 0, 0, 0, hA (-1) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA (-2) q, 0, 0, hB (-2) q, 0, 0], ![0, 0, 0, 0, hA (-2) q, 0, 0, hB (-2) q, 0], ![0, 0, 0, 0, 0, hA (-2) q, 0, 0, hB (-2) q], ![0, 0, 0, hB (-2) q, 0, 0, hA' (-2) q, 0, 0], ![0, 0, 0, 0, hB (-2) q, 0, 0, hA' (-2) q, 0], ![0, 0, 0, 0, 0, hB (-2) q, 0, 0, hA' (-2) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA (-3) q, 0, hB (-3) q, 0, 0, 0, 0, 0], ![0, 0, hA (-3) q, 0, hB (-3) q, 0, 0, 0, 0], ![0, hB (-3) q, 0, hA' (-3) q, 0, 0, 0, 0, 0], ![0, 0, hB (-3) q, 0, hA' (-3) q, 0, 0, 0, 0], ![0, 0, 0, 0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA 1 q, 0, 0], ![0, 0, 0, 0, 0, 0, 0, hA 1 q, 0], ![0, 0, 0, 0, 0, 0, 0, 0, hA (-1) q]],
    kop ![![hA (-4) q, hB (-4) q, 0, 0, 0, 0, 0, 0, 0], ![hB (-4) q, hA' (-4) q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA 1 q, 0, 0, 0, 0, 0], ![0, 0, 0, 0, hA (-2) q, hB (-2) q, 0, 0, 0], ![0, 0, 0, 0, hB (-2) q, hA' (-2) q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA 1 q, 0, 0], ![0, 0, 0, 0, 0, 0, 0, hA (-2) q, hB (-2) q], ![0, 0, 0, 0, 0, 0, 0, hB (-2) q, hA' (-2) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA (-3) q, hB (-3) q, 0, 0, 0, 0, 0, 0], ![0, hB (-3) q, hA' (-3) q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA (-3) q, hB (-3) q, 0, 0, 0, 0], ![0, 0, 0, hB (-3) q, hA' (-3) q, 0, 0, 0, 0], ![0, 0, 0, 0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA (-3) q, hB (-3) q, 0], ![0, 0, 0, 0, 0, 0, hB (-3) q, hA' (-3) q, 0], ![0, 0, 0, 0, 0, 0, 0, 0, hA 1 q]]] k

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val0 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA 1 q := by
  rw [hA_p1 q hqU hpowU]
  exact ring_inverse_mul_eq_of_eq_mul (isUnit_dY_42 hqU hpowU) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val1 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-1) q := by
  rw [hA_m1 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU) hqU (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val2 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1)*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-2) q := by
  rw [hA_m2 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    (hqU.mul (isUnit_qsq_add_one hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val3 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 4*(q ^ 2 + 1)*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-2) q := by
  rw [hA'_m2 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    (isUnit_qsq_add_one hpowU) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val4 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 :=
  ring_inverse_mul_eq_of_eq_mul (isUnit_dY_42 hqU hpowU) (by rw [dY]; ring)

theorem val5 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3) = hB (-2) q ^ 2 := by
  rw [hB_m2_sq q hq hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    ((isUnit_qsq_add_one hpowU).pow 2) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val6 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA (-3) q := by
  rw [hA_m3 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    ((hqU.mul (isUnit_cyclo3_neg hpowU)).mul (isUnit_cyclo3_pos hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val7 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 6*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA' (-3) q := by
  rw [hA'_m3 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    ((isUnit_cyclo3_neg hpowU).mul (isUnit_cyclo3_pos hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val8 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 :=
  ring_inverse_mul_eq_of_eq_mul (isUnit_dY_42 hqU hpowU) (by rw [dY]; ring)

theorem val9 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 4*(q ^ 4 + 1) ^ 3) = hB (-3) q ^ 2 := by
  rw [hB_m3_sq q hq hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    (((isUnit_cyclo3_neg hpowU).pow 2).mul ((isUnit_cyclo3_pos hpowU).pow 2)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val10 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (-(q ^ 2 + 1)*(q ^ 4 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-4) q := by
  rw [hA_m4 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    ((hqU.mul (isUnit_qsq_add_one hpowU)).mul (isUnit_q4_add_one hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val11 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q ^ 8*(q ^ 2 + 1)*(q ^ 4 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-4) q := by
  rw [hA'_m4 q hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    ((isUnit_qsq_add_one hpowU).mul (isUnit_q4_add_one hpowU)) (by rw [dY]; ring)

omit [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K] in
theorem val12 (q : K) (hqU : IsUnit q) (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 :=
  ring_inverse_mul_eq_of_eq_mul (isUnit_dY_42 hqU hpowU) (by rw [dY]; ring)

theorem val13 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    Ring.inverse (dY q) * (q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3*(q ^ 4 - q ^ 3 + q ^ 2 - q + 1)*(q ^ 4 + q ^ 3 + q ^ 2 + q + 1)) = hB (-4) q ^ 2 := by
  rw [hB_m4_sq q hq hqU hpowU]
  exact ring_inverse_mul_eq_mul_ring_inverse (isUnit_dY_42 hqU hpowU)
    (((isUnit_qsq_add_one hpowU).pow 2).mul ((isUnit_q4_add_one hpowU).pow 2)) (by rw [dY]; ring)

/-- **Young to Hoefsmit**: `hoefsmitD · σ_1^{Young} = σ_1^{orth} · hoefsmitD`. -/
theorem orth_intertwine_1 (q : K) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young42 0 q = orth42 0 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val1 q hqU hpowU
  · linear_combination (hB (-2) q) * val1 q hqU hpowU
  · linear_combination (1) * val1 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_2^{Young} = σ_2^{orth} · hoefsmitD`. -/
theorem orth_intertwine_2 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young42 1 q = orth42 1 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val2 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val4 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val2 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val4 q hqU hpowU
  · linear_combination (hB (-2) q) * val2 q hqU hpowU
  · linear_combination (hB (-2) q) * val4 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val5 q hq hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val3 q hqU hpowU
  · linear_combination (hB (-2) q) * val5 q hq hqU hpowU
  · linear_combination (hB (-2) q) * val3 q hqU hpowU
  · linear_combination (1) * val5 q hq hqU hpowU
  · linear_combination (1) * val3 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_3^{Young} = σ_3^{orth} · hoefsmitD`. -/
theorem orth_intertwine_3 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young42 2 q = orth42 2 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val6 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val8 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val6 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val8 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val9 q hq hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val7 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val9 q hq hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val7 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (1) * val1 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_4^{Young} = σ_4^{orth} · hoefsmitD`. -/
theorem orth_intertwine_4 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young42 3 q = orth42 3 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val10 q hqU hpowU
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val12 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val13 q hq hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val11 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val2 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val4 q hqU hpowU
  · linear_combination (hB (-2) q) * val5 q hq hqU hpowU
  · linear_combination (hB (-2) q) * val3 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-2) q) * val2 q hqU hpowU
  · linear_combination (hB (-2) q) * val4 q hqU hpowU
  · linear_combination (1) * val5 q hq hqU hpowU
  · linear_combination (1) * val3 q hqU hpowU

/-- **Young to Hoefsmit**: `hoefsmitD · σ_5^{Young} = σ_5^{orth} · hoefsmitD`. -/
theorem orth_intertwine_5 (q : K) (hq : 1 < q) (hqU : IsUnit q)
    (hpowU : ∀ n : ℕ, n ≠ 0 → IsUnit (q ^ (2 * n) - 1)) :
    hoefsmitD q * young42 4 q = orth42 4 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [-mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val6 q hqU hpowU
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val8 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val9 q hq hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val7 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val6 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val8 q hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val9 q hq hqU hpowU
  · linear_combination (hB (-2) q ^ 2) * val7 q hqU hpowU
  · linear_combination (hB (-2) q) * val0 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val6 q hqU hpowU
  · linear_combination (hB (-3) q * hB (-2) q) * val8 q hqU hpowU
  · linear_combination (hB (-2) q) * val9 q hq hqU hpowU
  · linear_combination (hB (-2) q) * val7 q hqU hpowU
  · linear_combination (1) * val0 q hqU hpowU

end QOU.Mass.HoefsmitOrth42
