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

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [QOU.Core.EuclideanSqrt K]

omit [QOU.Core.EuclideanSqrt K] in
/-- Hoefsmit's `a = h/(1 − q^{−2ρ})`. -/
noncomputable def hA (ρ : ℤ) (q : K) : K := (q - q⁻¹) / (1 - q ^ (-2 * ρ))

omit [QOU.Core.EuclideanSqrt K] in
/-- Hoefsmit's `a′ = h/(1 − q^{2ρ})`. -/
noncomputable def hA' (ρ : ℤ) (q : K) : K := (q - q⁻¹) / (1 - q ^ (2 * ρ))

/-- Hoefsmit's off-diagonal `b = √|aa′ + 1|`. -/
noncomputable def hB (ρ : ℤ) (q : K) : K := QOU.Core.EuclideanSqrt.sqrt |hA ρ q * hA' ρ q + 1|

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

include hq in
/-- `a` at axial distance `-n`, for every `n ≥ 1`. -/
theorem hA_neg {n : ℕ} (hn : n ≠ 0) : hA (-(n : ℤ)) q = -(q ^ 2 - 1) / (q * (q ^ (2 * n) - 1)) := by
  have h := (pow_sub_one_pos hq (mul_ne_zero two_ne_zero hn)).ne'
  have h0 : q ≠ 0 := by positivity
  rw [hA, show -2 * -(n : ℤ) = ((2 * n : ℕ) : ℤ) by push_cast; ring, zpow_natCast,
    div_eq_div_iff (by rw [← neg_sub]; exact neg_ne_zero.2 h) (mul_ne_zero h0 h)]
  linear_combination (q ^ (2 * n) - 1) * (-mul_inv_cancel₀ h0)

include hq in
/-- `a` at axial distance `n`, for every `n ≥ 1`. -/
theorem hA_pos {n : ℕ} (hn : n ≠ 0) :
    hA (n : ℤ) q = q ^ (2 * n) * (q ^ 2 - 1) / (q * (q ^ (2 * n) - 1)) := by
  have h := (pow_sub_one_pos hq (mul_ne_zero two_ne_zero hn)).ne'
  have h0 : q ≠ 0 := by positivity
  have hp := pow_ne_zero (2 * n) h0
  rw [hA, show -2 * (n : ℤ) = -((2 * n : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast]
  generalize q ^ (2 * n) = x at *
  have he := mul_inv_cancel₀ h0
  have hf := mul_inv_cancel₀ hp
  rw [div_eq_div_iff (fun e => h (by linear_combination x * e + hf)) (mul_ne_zero h0 h)]
  linear_combination -(x - 1) * he + (q ^ 2 - 1) * hf

include hq in
/-- `hA_neg` with the fraction in lowest terms. -/
theorem hA_neg_eq {n : ℕ} (hn : n ≠ 0) {c d : K} (hd : d ≠ 0)
    (h : -(q ^ 2 - 1) * d = c * (q * (q ^ (2 * n) - 1))) : hA (-(n : ℤ)) q = c / d := by
  rw [hA_neg hq hn, div_eq_div_iff (mul_ne_zero (by positivity)
    (pow_sub_one_pos hq (mul_ne_zero two_ne_zero hn)).ne') hd, h]

include hq in
/-- `hA_pos` with the fraction in lowest terms. -/
theorem hA_pos_eq {n : ℕ} (hn : n ≠ 0) {c d : K} (hd : d ≠ 0)
    (h : q ^ (2 * n) * (q ^ 2 - 1) * d = c * (q * (q ^ (2 * n) - 1))) : hA (n : ℤ) q = c / d := by
  rw [hA_pos hq hn, div_eq_div_iff (mul_ne_zero (by positivity)
    (pow_sub_one_pos hq (mul_ne_zero two_ne_zero hn)).ne') hd, h]

include hq in
theorem hA_mul_hA' {n : ℕ} : hA (-((n + 1 : ℕ) : ℤ)) q * hA' (-((n + 1 : ℕ) : ℤ)) q + 1 =
    (q ^ (2 * n + 4) - 1) * (q ^ (2 * n) - 1) / (q ^ (2 * n + 2) - 1) ^ 2 := by
  have h := (pow_sub_one_pos hq (n := 2 * n + 2) (by omega)).ne'
  have h0 : q ≠ 0 := by positivity
  rw [hA'_eq, neg_neg, hA_neg hq n.succ_ne_zero, hA_pos hq n.succ_ne_zero, div_mul_div_comm,
    show 2 * (n + 1) = 2 * n + 2 from rfl, div_add_one (by simp [h, h0]),
    div_eq_div_iff (by simp [h, h0]) (pow_ne_zero 2 h)]
  ring

variable [QOU.Core.EuclideanSqrt K]
include hq in
/-- `b² = [n+2][n]/[n+1]²` at axial distance `±(n+1)`, for every `n`. -/
theorem hB_neg_sq (n : ℕ) : hB (-((n + 1 : ℕ) : ℤ)) q ^ 2 =
    (q ^ (2 * n + 4) - 1) * (q ^ (2 * n) - 1) / (q ^ (2 * n + 2) - 1) ^ 2 := by
  rw [hB, QOU.Core.EuclideanSqrt.sq_sqrt (abs_nonneg _), hA_mul_hA' hq, abs_of_nonneg]
  exact div_nonneg (mul_nonneg (pow_sub_one_pos hq (by omega)).le
    (sub_nonneg.2 (one_le_pow₀ hq.le))) (sq_nonneg _)

include hq in
theorem hB_neg_pos {n : ℕ} (hn : n ≠ 0) : 0 < hB (-((n + 1 : ℕ) : ℤ)) q := by
  refine lt_of_le_of_ne (QOU.Core.EuclideanSqrt.sqrt_nonneg _) fun h => ?_
  have := hB_neg_sq hq n
  rw [← h, zero_pow two_ne_zero] at this
  exact (div_pos (mul_pos (pow_sub_one_pos hq (by omega)) (pow_sub_one_pos hq (by omega)))
    (pow_pos (pow_sub_one_pos hq (by omega)) 2)).ne this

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

theorem inv_smul_scale (hq : q ≠ 0) (d : K) (X : M) :
    d⁻¹ • X = (q * d)⁻¹ • (q • X) := by
  rw [smul_smul, mul_inv_rev, inv_mul_cancel_right₀ hq]

theorem inv_smul_sub_scale (hq : q ≠ 0) (hd : d ≠ 0) (X : M) :
    (q * d)⁻¹ • X - (q - q⁻¹) • (1 : M) = (q * d)⁻¹ • (X - (d * (q ^ 2 - 1)) • (1 : M)) := by
  have h : (q * d)⁻¹ * (d * (q ^ 2 - 1)) = q - q⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul₀ (mul_ne_zero hq hd)]
    linear_combination d * mul_inv_cancel₀ hq
  rw [smul_sub, smul_smul, h]

end Scale

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_m4 (q : K) (hq : 1 < q) : hA (-4) q = (-1) / ((q) * (q ^ 2 + 1) * (q ^ 4 + 1)) :=
  hA_neg_eq hq (n := 4) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_m4 (q : K) (hq : 1 < q) : hA' (-4) q = (q ^ 7) / ((q ^ 2 + 1) * (q ^ 4 + 1)) :=
  (hA'_eq _ q).trans <| hA_pos_eq hq (n := 4) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_m3 (q : K) (hq : 1 < q) : hA (-3) q = (-1) / ((q) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  hA_neg_eq hq (n := 3) (by decide) (by obtain ⟨_, _⟩ := cyclo_pos hq; positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_m3 (q : K) (hq : 1 < q) : hA' (-3) q = (q ^ 5) / ((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  (hA'_eq _ q).trans <| hA_pos_eq hq (n := 3) (by decide) (by obtain ⟨_, _⟩ := cyclo_pos hq; positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_m2 (q : K) (hq : 1 < q) : hA (-2) q = (-1) / ((q) * (q ^ 2 + 1)) :=
  hA_neg_eq hq (n := 2) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_m2 (q : K) (hq : 1 < q) : hA' (-2) q = (q ^ 3) / ((q ^ 2 + 1)) :=
  (hA'_eq _ q).trans <| hA_pos_eq hq (n := 2) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_m1 (q : K) (hq : 1 < q) : hA (-1) q = (-1) / ((q)) :=
  hA_neg_eq hq (n := 1) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_m1 (q : K) (hq : 1 < q) : hA' (-1) q = q :=
  (hA'_eq _ q).trans <| (hA_pos_eq hq (n := 1) (d := 1) (by decide) one_ne_zero (by ring)).trans (div_one q)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_p1 (q : K) (hq : 1 < q) : hA 1 q = q :=
  (hA_pos_eq hq (n := 1) (d := 1) (by decide) one_ne_zero (by ring)).trans (div_one q)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_p1 (q : K) (hq : 1 < q) : hA' 1 q = (-1) / ((q)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hq (n := 1) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_p2 (q : K) (hq : 1 < q) : hA 2 q = (q ^ 3) / ((q ^ 2 + 1)) :=
  hA_pos_eq hq (n := 2) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_p2 (q : K) (hq : 1 < q) : hA' 2 q = (-1) / ((q) * (q ^ 2 + 1)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hq (n := 2) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_p3 (q : K) (hq : 1 < q) : hA 3 q = (q ^ 5) / ((q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  hA_pos_eq hq (n := 3) (by decide) (by obtain ⟨_, _⟩ := cyclo_pos hq; positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_p3 (q : K) (hq : 1 < q) : hA' 3 q = (-1) / ((q) * (q ^ 2 - q + 1) * (q ^ 2 + q + 1)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hq (n := 3) (by decide) (by obtain ⟨_, _⟩ := cyclo_pos hq; positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA_p4 (q : K) (hq : 1 < q) : hA 4 q = (q ^ 7) / ((q ^ 2 + 1) * (q ^ 4 + 1)) :=
  hA_pos_eq hq (n := 4) (by decide) (by positivity) (by ring)

omit [QOU.Core.EuclideanSqrt K] in
theorem hA'_p4 (q : K) (hq : 1 < q) : hA' 4 q = (-1) / ((q) * (q ^ 2 + 1) * (q ^ 4 + 1)) :=
  (hA'_eq _ q).trans <| hA_neg_eq hq (n := 4) (by decide) (by positivity) (by ring)

theorem hB_m4_sq (q : K) (hq : 1 < q) : hB (-4) q ^ 2 = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) * (q ^ 4 - q ^ 3 + q ^ 2 - q + 1) * (q ^ 4 + q ^ 3 + q ^ 2 + q + 1) / ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) ^ 2) := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  exact (hB_neg_sq hq 3).trans ((div_eq_div_iff
    (pow_ne_zero 2 (pow_sub_one_pos hq (by decide)).ne') (by positivity)).2 (by ring))

theorem hB_m4_pos (q : K) (hq : 1 < q) : 0 < hB (-4) q :=
  hB_neg_pos hq (n := 3) (by decide)

theorem hB_m3_sq (q : K) (hq : 1 < q) : hB (-3) q ^ 2 = (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) / ((q ^ 2 - q + 1) ^ 2 * (q ^ 2 + q + 1) ^ 2) := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  exact (hB_neg_sq hq 2).trans ((div_eq_div_iff
    (pow_ne_zero 2 (pow_sub_one_pos hq (by decide)).ne') (by positivity)).2 (by ring))

theorem hB_m3_pos (q : K) (hq : 1 < q) : 0 < hB (-3) q :=
  hB_neg_pos hq (n := 2) (by decide)

theorem hB_m2_sq (q : K) (hq : 1 < q) : hB (-2) q ^ 2 = (q ^ 2 - q + 1) * (q ^ 2 + q + 1) / ((q ^ 2 + 1) ^ 2) := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  exact (hB_neg_sq hq 1).trans ((div_eq_div_iff
    (pow_ne_zero 2 (pow_sub_one_pos hq (by decide)).ne') (by positivity)).2 (by ring))

theorem hB_m2_pos (q : K) (hq : 1 < q) : 0 < hB (-2) q :=
  hB_neg_pos hq (n := 1) (by decide)

/-- The diagonal rescaling from Young's normalisation to Hoefsmit's orthogonal one. -/
noncomputable def hoefsmitD (q : K) : Module.End K (Fin 9 → K) :=
  kop fun i j => if i = j then ![hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2, hB (-3) q ^ 2 * hB (-2) q ^ 2, hB (-3) q * hB (-2) q ^ 2, hB (-3) q * hB (-2) q ^ 2, hB (-2) q ^ 2, hB (-2) q, hB (-3) q * hB (-2) q, hB (-2) q, 1] i else 0

/-- Its inverse. -/
noncomputable def hoefsmitDInv (q : K) : Module.End K (Fin 9 → K) :=
  kop fun i j => if i = j then ![(hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2)⁻¹, (hB (-3) q ^ 2 * hB (-2) q ^ 2)⁻¹, (hB (-3) q * hB (-2) q ^ 2)⁻¹, (hB (-3) q * hB (-2) q ^ 2)⁻¹, (hB (-2) q ^ 2)⁻¹, (hB (-2) q)⁻¹, (hB (-3) q * hB (-2) q)⁻¹, (hB (-2) q)⁻¹, (1)⁻¹] i else 0

theorem hoefsmitD_isInv (q : K) (hq : 1 < q) :
    hoefsmitD q * hoefsmitDInv q = 1 ∧ hoefsmitDInv q * hoefsmitD q = 1 := by
  have := hB_m4_pos q hq
  have := hB_m3_pos q hq
  have := hB_m2_pos q hq
  refine kop_diag_inv fun i => ?_
  fin_cases i <;> exact mul_inv_cancel₀ (ne_of_gt (by simp; try positivity))

theorem hoefsmitD_mul_inv (q : K) (hq : 1 < q) : hoefsmitD q * hoefsmitDInv q = 1 :=
  (hoefsmitD_isInv q hq).1

theorem hoefsmitD_inv_mul (q : K) (hq : 1 < q) : hoefsmitDInv q * hoefsmitD q = 1 :=
  (hoefsmitD_isInv q hq).2

/-- Hoefsmit's orthogonal `σ_{k+1}` on `(4,2)`, exactly as in `hoefsmit_mpmath.py`. -/
noncomputable def orth42 (k : Fin 5) (q : K) : Module.End K (Fin 9 → K) :=
  ![kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA 1 q, 0, 0, 0, 0, 0], ![0, 0, 0, 0, hA 1 q, 0, 0, 0, 0], ![0, 0, 0, 0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA (-1) q, 0, 0], ![0, 0, 0, 0, 0, 0, 0, hA (-1) q, 0], ![0, 0, 0, 0, 0, 0, 0, 0, hA (-1) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA 1 q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA (-2) q, 0, 0, hB (-2) q, 0, 0], ![0, 0, 0, 0, hA (-2) q, 0, 0, hB (-2) q, 0], ![0, 0, 0, 0, 0, hA (-2) q, 0, 0, hB (-2) q], ![0, 0, 0, hB (-2) q, 0, 0, hA' (-2) q, 0, 0], ![0, 0, 0, 0, hB (-2) q, 0, 0, hA' (-2) q, 0], ![0, 0, 0, 0, 0, hB (-2) q, 0, 0, hA' (-2) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA (-3) q, 0, hB (-3) q, 0, 0, 0, 0, 0], ![0, 0, hA (-3) q, 0, hB (-3) q, 0, 0, 0, 0], ![0, hB (-3) q, 0, hA' (-3) q, 0, 0, 0, 0, 0], ![0, 0, hB (-3) q, 0, hA' (-3) q, 0, 0, 0, 0], ![0, 0, 0, 0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA 1 q, 0, 0], ![0, 0, 0, 0, 0, 0, 0, hA 1 q, 0], ![0, 0, 0, 0, 0, 0, 0, 0, hA (-1) q]],
    kop ![![hA (-4) q, hB (-4) q, 0, 0, 0, 0, 0, 0, 0], ![hB (-4) q, hA' (-4) q, 0, 0, 0, 0, 0, 0, 0], ![0, 0, hA 1 q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA 1 q, 0, 0, 0, 0, 0], ![0, 0, 0, 0, hA (-2) q, hB (-2) q, 0, 0, 0], ![0, 0, 0, 0, hB (-2) q, hA' (-2) q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA 1 q, 0, 0], ![0, 0, 0, 0, 0, 0, 0, hA (-2) q, hB (-2) q], ![0, 0, 0, 0, 0, 0, 0, hB (-2) q, hA' (-2) q]],
    kop ![![hA 1 q, 0, 0, 0, 0, 0, 0, 0, 0], ![0, hA (-3) q, hB (-3) q, 0, 0, 0, 0, 0, 0], ![0, hB (-3) q, hA' (-3) q, 0, 0, 0, 0, 0, 0], ![0, 0, 0, hA (-3) q, hB (-3) q, 0, 0, 0, 0], ![0, 0, 0, hB (-3) q, hA' (-3) q, 0, 0, 0, 0], ![0, 0, 0, 0, 0, hA 1 q, 0, 0, 0], ![0, 0, 0, 0, 0, 0, hA (-3) q, hB (-3) q, 0], ![0, 0, 0, 0, 0, 0, hB (-3) q, hA' (-3) q, 0], ![0, 0, 0, 0, 0, 0, 0, 0, hA 1 q]]] k

omit [QOU.Core.EuclideanSqrt K] in
theorem val0 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 2*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA 1 q := by
  rw [hA_p1 q hq, inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val1 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-1) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m1 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val2 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1)*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-2) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m2 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val3 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 4*(q ^ 2 + 1)*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-2) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA'_m2 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val4 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 := by
  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

theorem val5 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3) = hB (-2) q ^ 2 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hB_m2_sq q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val6 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA (-3) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m3 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val7 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 6*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1)*(q ^ 2 + q + 1)) = hA' (-3) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA'_m3 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val8 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 := by
  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

theorem val9 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 4*(q ^ 4 + 1) ^ 3) = hB (-3) q ^ 2 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hB_m3_sq q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val10 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (-(q ^ 2 + 1)*(q ^ 4 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA (-4) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA_m4 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val11 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q ^ 8*(q ^ 2 + 1)*(q ^ 4 + 1)*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = hA' (-4) q := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hA'_m4 q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

omit [QOU.Core.EuclideanSqrt K] in
theorem val12 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 + 1) ^ 2*(q ^ 4 + 1) ^ 2*(q ^ 2 - q + 1) ^ 2*(q ^ 2 + q + 1) ^ 2) = 1 := by
  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), dY]; ring

theorem val13 (q : K) (hq : 1 < q) :
    (dY q)⁻¹ * (q*(q ^ 2 - q + 1) ^ 3*(q ^ 2 + q + 1) ^ 3*(q ^ 4 - q ^ 3 + q ^ 2 - q + 1)*(q ^ 4 + q ^ 3 + q ^ 2 + q + 1)) = hB (-4) q ^ 2 := by
  obtain ⟨_, _⟩ := cyclo_pos hq
  rw [hB_m4_sq q hq, inv_mul_eq_div, div_eq_div_iff (dY_ne_zero q hq) (by positivity), dY]; ring

/-- **Young to Hoefsmit**: `hoefsmitD · σ_1^{Young} = σ_1^{orth} · hoefsmitD`. -/
theorem orth_intertwine_1 (q : K) (hq : 1 < q) :
    hoefsmitD q * young42 0 q = orth42 0 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [Ring.inverse_eq_inv, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-2) q) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val1 q hq
  · linear_combination (hB (-2) q) * val1 q hq
  · linear_combination (1) * val1 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_2^{Young} = σ_2^{orth} · hoefsmitD`. -/
theorem orth_intertwine_2 (q : K) (hq : 1 < q) :
    hoefsmitD q * young42 1 q = orth42 1 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [Ring.inverse_eq_inv, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val2 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val4 q hq
  · linear_combination (hB (-2) q ^ 2) * val2 q hq
  · linear_combination (hB (-2) q ^ 2) * val4 q hq
  · linear_combination (hB (-2) q) * val2 q hq
  · linear_combination (hB (-2) q) * val4 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val5 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val3 q hq
  · linear_combination (hB (-2) q) * val5 q hq
  · linear_combination (hB (-2) q) * val3 q hq
  · linear_combination (1) * val5 q hq
  · linear_combination (1) * val3 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_3^{Young} = σ_3^{orth} · hoefsmitD`. -/
theorem orth_intertwine_3 (q : K) (hq : 1 < q) :
    hoefsmitD q * young42 2 q = orth42 2 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [Ring.inverse_eq_inv, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val6 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val8 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val6 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val8 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val9 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val7 q hq
  · linear_combination (hB (-2) q ^ 2) * val9 q hq
  · linear_combination (hB (-2) q ^ 2) * val7 q hq
  · linear_combination (hB (-2) q) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val0 q hq
  · linear_combination (hB (-2) q) * val0 q hq
  · linear_combination (1) * val1 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_4^{Young} = σ_4^{orth} · hoefsmitD`. -/
theorem orth_intertwine_4 (q : K) (hq : 1 < q) :
    hoefsmitD q * young42 3 q = orth42 3 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [Ring.inverse_eq_inv, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val10 q hq
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val12 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val13 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val11 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-2) q ^ 2) * val2 q hq
  · linear_combination (hB (-2) q ^ 2) * val4 q hq
  · linear_combination (hB (-2) q) * val5 q hq
  · linear_combination (hB (-2) q) * val3 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val0 q hq
  · linear_combination (hB (-2) q) * val2 q hq
  · linear_combination (hB (-2) q) * val4 q hq
  · linear_combination (1) * val5 q hq
  · linear_combination (1) * val3 q hq

/-- **Young to Hoefsmit**: `hoefsmitD · σ_5^{Young} = σ_5^{orth} · hoefsmitD`. -/
theorem orth_intertwine_5 (q : K) (hq : 1 < q) :
    hoefsmitD q * young42 4 q = orth42 4 q * hoefsmitD q := by
  refine kop_diag_intertwine fun a b => ?_
  fin_cases a <;> fin_cases b <;> simp [Ring.inverse_eq_inv, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]
  · linear_combination (hB (-4) q * hB (-3) q ^ 2 * hB (-2) q ^ 2) * val0 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val6 q hq
  · linear_combination (hB (-3) q ^ 2 * hB (-2) q ^ 2) * val8 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val9 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val7 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val6 q hq
  · linear_combination (hB (-3) q * hB (-2) q ^ 2) * val8 q hq
  · linear_combination (hB (-2) q ^ 2) * val9 q hq
  · linear_combination (hB (-2) q ^ 2) * val7 q hq
  · linear_combination (hB (-2) q) * val0 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val6 q hq
  · linear_combination (hB (-3) q * hB (-2) q) * val8 q hq
  · linear_combination (hB (-2) q) * val9 q hq
  · linear_combination (hB (-2) q) * val7 q hq
  · linear_combination (1) * val0 q hq

end QOU.Mass.HoefsmitOrth42
