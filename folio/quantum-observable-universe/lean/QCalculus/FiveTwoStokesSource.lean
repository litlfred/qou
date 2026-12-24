/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QCalculus.FiveTwoStokesDeterminant

/-!
# The Stokes matrices of `5₂`: the formulas of the source, to all orders in `q`

Garoufalidis, Gu and Mariño attach to the knot `5₂` the `q`-series `H^±_{k,m}`, `k = 0, 1, 2`, the
`3 × 3` matrices `W_m(q)` built from them, and the Stokes matrices

  `S⁺(q) = ½ L₊ W_{-1}(q⁻¹) J W_{-1}(q)ᵀ R₊`,  `S⁻(q) = ½ L₋ W_{-1}(q) J W_{-1}(q⁻¹)ᵀ R₋`,

`J = antidiag(1, -2, 1)`. Their formulas contain the fractions `1/2`, `1/6` and `1/12`, so they
are stated here over a commutative ring with an element `r` such that `12 r = 1`. For `|q| > 1`
the source extends the series by `H⁺_{k,m}(q⁻¹) = (-1)^k H⁻_{k,-m}(q)`, and `W_m(q⁻¹)` is
expressed through the series `H⁻` in `q`. All series are formal.

* `det_W`: `det W_m = 2` for all `m ≥ -1`.
* `source_orthogonality`: `½ W_{m-1}(q) J' W_{-m-1}(q⁻¹)ᵀ` is the matrix
  `[[1,0,0],[0,0,1],[0,1,3-q^m]]` for all `m ≥ 0`, with `J' = antidiag(1, 2, 1)`.
* `sourcePlus_eq`, `sourceMinus_eq`: the Stokes matrices of the source are the matrices
  `stokesPlus`, `stokesMinus`, which are defined over every commutative ring without a division.
  By `map_stokesPlus`, `map_stokesMinus` they come from matrices over `ℤ⟦q⟧`: this is the
  integrality of the Stokes matrices.
* `stokesPlus_zero`, `stokesMinus_zero`: the constant terms.
* `fiveTwo_stokes_all_orders`: the statements together.

That these series are the Stokes matrices of a resummed perturbative series is a conjecture of
the source. It is analytic and is not used or claimed here.

-- Ref: [garoufalidis-gu-marino2023peacock]
-/

namespace QCalculus.FiveTwoStokesQSeries

open PowerSeries Finset QDifferenceDuality ArrayThree Mat3
open QCalculus.FigureEightStokesQSeries (invQPoch qPoch qPoch_mul_invQPoch constantCoeff_invQPoch)

variable (R : Type*) [CommRing R]

local notation "q" => (PowerSeries.X : PowerSeries R)

/-! ### The series of the source -/

/-- The Eisenstein series `E₂(q) = 1 - 24 Σ_{s ≥ 1} s q^s/(1 - q^s)`. -/
noncomputable def eisenstein : R⟦X⟧ := 1 - 24 * E2 R 0

/-- The factor of the `n`-th term of `H⁺_{k,m}` with `m = μ - 1`; `r` stands for `1/12`. -/
noncomputable def sourcePlusWeight (r : R) (k n μ : ℕ) : R⟦X⟧ :=
  match k with
  | 0 => 1
  | 1 => 1 + 2 * n + ((μ : R⟦X⟧) - 1) - 3 * E1 R n
  | _ => (1 + 2 * n + ((μ : R⟦X⟧) - 1) - 3 * E1 R n) ^ 2 - 3 * E2 R n - C (2 * r) * eisenstein R

/-- The factor of the `n`-th term of `H⁻_{k,m}` with `m = κ - 1`; `r` stands for `1/12`. -/
noncomputable def sourceMinusWeight (r : R) (k n κ : ℕ) : R⟦X⟧ :=
  match k with
  | 0 => 1
  | 1 => C (6 * r) + n + ((κ : R⟦X⟧) - 1) - 3 * E1 R n
  | _ => (C (6 * r) + n + ((κ : R⟦X⟧) - 1) - 3 * E1 R n) ^ 2 - 3 * E2 R n - C r * eisenstein R

/-- `H⁺_{k,m}(q) = Σ_n q^{n(n+1)+nm}/(q;q)_n³ · (…)` with `m = μ - 1`. -/
noncomputable def Hplus (r : R) (k μ : ℕ) : R⟦X⟧ :=
  qSum fun n => q ^ (n * n + n * μ) * invQPoch R n ^ 3 * sourcePlusWeight R r k n μ

/-- `H⁻_{k,m}(q) = Σ_n (-1)ⁿ q^{n(n+1)/2+nm}/(q;q)_n³ · (…)` with `m = κ - 1`. -/
noncomputable def Hminus (r : R) (k κ : ℕ) : R⟦X⟧ :=
  qSum fun n =>
    (-1) ^ n * q ^ (n * (n - 1) / 2 + n * κ) * invQPoch R n ^ 3 * sourceMinusWeight R r k n κ

/-- `W_{μ-1}(q)` for `|q| < 1`. -/
noncomputable def W (r : R) (μ : ℕ) : Mat3 R⟦X⟧ :=
  ⟨Hplus R r 0 μ, Hplus R r 1 μ, Hplus R r 2 μ,
    Hplus R r 0 (μ + 1), Hplus R r 1 (μ + 1), Hplus R r 2 (μ + 1),
    Hplus R r 0 (μ + 2), Hplus R r 1 (μ + 2), Hplus R r 2 (μ + 2)⟩

/-- `W_{-κ-1}(q⁻¹)`: the rows of `W⁻_{κ-1}(q)` in reverse order, with the sign of the middle
column changed. -/
noncomputable def Winv (r : R) (κ : ℕ) : Mat3 R⟦X⟧ :=
  ⟨Hminus R r 0 (κ + 2), -Hminus R r 1 (κ + 2), Hminus R r 2 (κ + 2),
    Hminus R r 0 (κ + 1), -Hminus R r 1 (κ + 1), Hminus R r 2 (κ + 1),
    Hminus R r 0 κ, -Hminus R r 1 κ, Hminus R r 2 κ⟩

variable {R}

lemma twelve_mul_const {r : R} (hr : 12 * r = 1) : (12 : R⟦X⟧) * C r = 1 := by
  rw [show (12 : R⟦X⟧) = C 12 from (map_ofNat C 12).symm, ← map_mul, hr, map_one]

lemma const_six_mul (r : R) : C (6 * r) = 6 * C r := by rw [map_mul, map_ofNat]

lemma const_two_mul (r : R) : C (2 * r) = 2 * C r := by rw [map_mul, map_ofNat]

private lemma admz : Admissible fun _ => (0 : R⟦X⟧) := fun _ => dvd_zero _

lemma plus_series_zero (r : R) (μ : ℕ) : Hplus R r 0 μ = y R 0 μ := rfl

lemma plus_series_one (r : R) (μ : ℕ) : Hplus R r 1 μ = y R 1 μ := by
  unfold Hplus y
  congr 1; funext n
  simp only [plusTerm, sourcePlusWeight, weight]; push_cast; ring

lemma plus_series_two {r : R} (hr : 12 * r = 1) (μ : ℕ) :
    Hplus R r 2 μ = 2 * y R 2 μ + y R 1 μ + (4 * E2 R 0 - 2 * C r) * y R 0 μ := by
  have h := twelve_mul_const hr
  have e := qSum_relation (a := fun n => q ^ (n * n + n * μ) * invQPoch R n ^ 3 *
      sourcePlusWeight R r 2 n μ)
    (fun n => ((pow_dvd_pow _ (by nlinarith [Nat.sub_le n 1, Nat.le_mul_self n])).mul_right
      _).mul_right _)
    (adm_plus R 2 μ) (adm_plus R 1 μ) (adm_plus R 0 μ) admz 2 1 (4 * E2 R 0 - 2 * C r) 0
    (fun n => by
      have hw := two_mul_weight_two R n (2 * n + μ)
      simp only [plusTerm, sourcePlusWeight, const_two_mul, eisenstein]
      simp only [weight] at hw ⊢
      push_cast at hw ⊢
      linear_combination (-(X ^ (n * n + n * μ) * invQPoch R n ^ 3)) * hw +
        4 * E2 R 0 * X ^ (n * n + n * μ) * invQPoch R n ^ 3 * h)
  simpa [Hplus, y] using e

lemma minus_series_zero (r : R) (κ : ℕ) : Hminus R r 0 κ = z R 0 κ := rfl

lemma adm_Hminus (r : R) (k κ : ℕ) : Admissible fun n => (-1) ^ n *
    q ^ (n * (n - 1) / 2 + n * κ) * invQPoch R n ^ 3 * sourceMinusWeight R r k n κ := fun n =>
  (((pow_dvd_pow _ (by have := le_tri n; omega)).mul_left _).mul_right _).mul_right _

lemma minus_series_one {r : R} (hr : 12 * r = 1) (κ : ℕ) :
    Hminus R r 1 κ = z R 1 κ - 6 * C r * z R 0 κ := by
  have h := twelve_mul_const hr
  have e := qSum_relation (adm_Hminus r 1 κ) (adm_minus R 1 κ) (adm_minus R 0 κ) admz admz
    1 (-(6 * C r)) 0 0 (fun n => by
      simp only [minusTerm, sourceMinusWeight, weight, const_six_mul]
      push_cast
      linear_combination (-1) ^ n * X ^ (n * (n - 1) / 2 + n * κ) * invQPoch R n ^ 3 * h)
  simp only [Hminus, z]
  linear_combination e

lemma minus_series_two {r : R} (hr : 12 * r = 1) (κ : ℕ) :
    Hminus R r 2 κ = 2 * z R 2 κ + (2 * E2 R 0 + 2 * C r) * z R 0 κ := by
  have h := twelve_mul_const hr
  have e := qSum_relation (adm_Hminus r 2 κ) (adm_minus R 2 κ) (adm_minus R 0 κ) admz admz
    2 (2 * E2 R 0 + 2 * C r) 0 0 (fun n => by
      have hw := two_mul_weight_two R n (n + κ)
      simp only [minusTerm, sourceMinusWeight, const_six_mul, eisenstein]
      simp only [weight] at hw ⊢
      push_cast at hw ⊢
      generalize (-1) ^ n * X ^ (n * (n - 1) / 2 + n * κ) * invQPoch R n ^ 3 = c
      linear_combination (-c) * hw + c * (2 * E2 R 0 + 3 * C r + (n + κ - 3 * E1 R n) - 1) * h)
  simp only [Hminus, z]
  linear_combination e

/-! ### Change of basis -/

/-- The columns of `W` in the integral basis. -/
noncomputable def basisPlus (r : R) : Mat3 R⟦X⟧ :=
  ⟨1, 0, 4 * E2 R 0 - 2 * C r, 0, 1, 1, 0, 0, 2⟩

/-- The columns of `Winv` in the integral basis. -/
noncomputable def basisMinus (r : R) : Mat3 R⟦X⟧ :=
  ⟨1, 6 * C r, 2 * E2 R 0 + 2 * C r, 0, -1, 0, 0, 0, 2⟩

lemma plus_matrix_eq {r : R} (hr : 12 * r = 1) (μ : ℕ) : W R r μ = mul (A R μ) (basisPlus r) := by
  apply Mat3.ext <;>
    simp only [W, mul, A, basisPlus, plus_series_zero, plus_series_one, plus_series_two hr] <;>
    ring1

lemma minus_matrix_eq {r : R} (hr : 12 * r = 1) (κ : ℕ) :
    Winv R r κ = mul (flip R) (mul (B R κ) (basisMinus r)) := by
  apply Mat3.ext <;>
    simp only [Winv, mul, B, basisMinus, flip, minus_series_zero, minus_series_one hr,
      minus_series_two hr] <;> ring1

/-- **`det W_m(q) = 2`** for every `m ≥ -1` (here `m = μ - 1`), to all orders in `q`. -/
theorem det_W {r : R} (hr : 12 * r = 1) (μ : ℕ) : det (W R r μ) = 2 := by
  rw [plus_matrix_eq hr, det_mul, det_A]; simp only [det, basisPlus]; ring

/-- **The orthogonality relation of the source**, for every `m ≥ 0` and to all orders in `q`:
`½ W_{m-1}(q) J W_{-m-1}(q⁻¹)ᵀ = [[1,0,0],[0,0,1],[0,1,3-q^m]]`, `J = antidiag(1,2,1)`. -/
theorem source_orthogonality {r : R} (hr : 12 * r = 1) (m : ℕ) :
    smul (6 * C r) (mul (W R r m) (mul ⟨0, 0, 1, 0, 2, 0, 1, 0, 0⟩ (tr (Winv R r m)))) =
      ⟨1, 0, 0, 0, 0, 1, 0, 1, 3 - q ^ m⟩ := by
  have h := twelve_mul_const hr
  have h1 : smul (6 * C r) (mul (basisPlus r)
      (mul ⟨0, 0, 1, 0, 2, 0, 1, 0, 0⟩ (tr (basisMinus r)))) = tr (gramInv R) := by
    apply Mat3.ext <;> simp only [smul, mul, tr, basisPlus, basisMinus, gramInv] <;>
      first
      | ring1 | linear_combination h | linear_combination -h | linear_combination 3 * E2 R 0 * h
      | linear_combination (6 * C r + 1) * h
  have h2 : mul (A R m) (mul (tr (gramInv R)) (tr (B R m))) = tr (conInv R m) := by
    rw [← orthogonality R m, tr_mul, tr_mul, tr_tr, ArrayThree.Mat3.mul_assoc]
  rw [plus_matrix_eq hr, minus_matrix_eq hr, tr_mul, tr_mul]
  have e : ∀ (c : R⟦X⟧) (a p j k b f : Mat3 R⟦X⟧), smul c (mul (mul a p) (mul j
      (mul (mul k b) f))) = mul (mul a (mul (smul c (mul p (mul j k))) b)) f := by
    intro c a p j k b f
    have e1 : ∀ (c : R⟦X⟧) (a b : Mat3 R⟦X⟧), smul c (mul a b) = mul (smul c a) b := by
      intro c a b; apply Mat3.ext <;> simp only [smul, mul] <;> ring1
    have e2 : ∀ (c : R⟦X⟧) (a b : Mat3 R⟦X⟧), mul (smul c a) b = mul a (smul c b) := by
      intro c a b; apply Mat3.ext <;> simp only [smul, mul] <;> ring1
    simp only [e1, ArrayThree.Mat3.mul_assoc, e2]
  rw [e, h1, h2]
  apply Mat3.ext <;> simp only [mul, tr, conInv, flip] <;> ring1

/-! ### The Stokes matrices of the source -/

/-- `S⁺(q)`, equation (S52p) of the source. -/
noncomputable def sourcePlus (r : R) : Mat3 R⟦X⟧ :=
  smul (6 * C r) (mul (leftPlus R) (mul (Winv R r 0) (mul ⟨0, 0, 1, 0, -2, 0, 1, 0, 0⟩
    (mul (tr (W R r 0)) (rightPlus R)))))

/-- `S⁻(q)`, equation (S52m) of the source. -/
noncomputable def sourceMinus (r : R) : Mat3 R⟦X⟧ :=
  smul (6 * C r) (mul (leftMinus R) (mul (W R r 0) (mul ⟨0, 0, 1, 0, -2, 0, 1, 0, 0⟩
    (mul (tr (Winv R r 0)) (rightMinus R)))))

lemma form_eq {r : R} (hr : 12 * r = 1) : smul (6 * C r) (mul (basisMinus r)
    (mul ⟨0, 0, 1, 0, -2, 0, 1, 0, 0⟩ (tr (basisPlus r)))) = stokesForm R := by
  have h := twelve_mul_const hr
  apply Mat3.ext <;> simp only [smul, mul, tr, basisPlus, basisMinus, stokesForm] <;>
    first
    | ring1 | linear_combination h | linear_combination -h | linear_combination 3 * E2 R 0 * h
    | linear_combination (-6 * C r) * h

theorem sourcePlus_eq {r : R} (hr : 12 * r = 1) : sourcePlus r = stokesPlus R := by
  have e : ∀ (c : R⟦X⟧) (l f b k j p a s : Mat3 R⟦X⟧),
      smul c (mul l (mul (mul f (mul b k)) (mul j (mul (mul p a) s)))) =
        mul l (mul f (mul b (mul (smul c (mul k (mul j p))) (mul a s)))) := by
    intro c l f b k j p a s
    have e2 : ∀ (c : R⟦X⟧) (a b : Mat3 R⟦X⟧), smul c (mul a b) = mul a (smul c b) := by
      intro c a b; apply Mat3.ext <;> simp only [smul, mul] <;> ring1
    have e1 : ∀ (c : R⟦X⟧) (a b : Mat3 R⟦X⟧), mul (smul c a) b = mul a (smul c b) := by
      intro c a b; apply Mat3.ext <;> simp only [smul, mul] <;> ring1
    simp only [e1, ArrayThree.Mat3.mul_assoc, e2]
  rw [sourcePlus, plus_matrix_eq hr, minus_matrix_eq hr, tr_mul, e, form_eq hr, stokesPlus]

theorem sourceMinus_eq {r : R} (hr : 12 * r = 1) : sourceMinus r = stokesMinus R := by
  have hf : smul (6 * C r) (mul (basisPlus r)
      (mul ⟨0, 0, 1, 0, -2, 0, 1, 0, 0⟩ (tr (basisMinus r)))) = stokesForm R := by
    have h := congrArg tr (form_eq hr)
    have h' : tr (stokesForm R) = stokesForm R := rfl
    rw [h'] at h
    rw [← h]; apply Mat3.ext <;> simp only [smul, mul, tr] <;> ring1
  have e : ∀ (c : R⟦X⟧) (l a p j k b f s : Mat3 R⟦X⟧),
      smul c (mul l (mul (mul a p) (mul j (mul (mul (mul k b) f) s)))) =
        mul l (mul a (mul (smul c (mul p (mul j k))) (mul b (mul f s)))) := by
    intro c l a p j k b f s
    have e2 : ∀ (c : R⟦X⟧) (a b : Mat3 R⟦X⟧), smul c (mul a b) = mul a (smul c b) := by
      intro c a b; apply Mat3.ext <;> simp only [smul, mul] <;> ring1
    have e1 : ∀ (c : R⟦X⟧) (a b : Mat3 R⟦X⟧), mul (smul c a) b = mul a (smul c b) := by
      intro c a b; apply Mat3.ext <;> simp only [smul, mul] <;> ring1
    simp only [e1, ArrayThree.Mat3.mul_assoc, e2]
  have hfl : tr (flip R) = flip R := rfl
  rw [sourceMinus, plus_matrix_eq hr, minus_matrix_eq hr, tr_mul, tr_mul, hfl, e, hf, stokesMinus]

/-! ### Change of rings, and the constant terms -/

section Map

variable {R' : Type*} [CommRing R'] (f : R →+* R')

lemma map_qSum (g : ℕ → R⟦X⟧) :
    PowerSeries.map f (qSum g) = qSum fun n => PowerSeries.map f (g n) := by
  ext i; simp [qSum, map_sum]

lemma map_geom (j : ℕ) : PowerSeries.map f (geom R j) = geom R' j := by
  have h := congrArg (PowerSeries.map f) (geom_mul R j)
  simp only [map_mul, map_sub, map_one, map_pow, PowerSeries.map_X] at h
  linear_combination geom R' j * h - PowerSeries.map f (geom R j) * geom_mul R' j

lemma map_invQPoch (n : ℕ) : PowerSeries.map f (invQPoch R n) = invQPoch R' n := by
  have h := congrArg (PowerSeries.map f) (qPoch_mul_invQPoch R n)
  have h' : PowerSeries.map f (qPoch R n) = qPoch R' n := by simp [qPoch, map_prod]
  rw [map_mul, h', map_one] at h
  linear_combination invQPoch R' n * h - PowerSeries.map f (invQPoch R n) * qPoch_mul_invQPoch R' n

lemma map_E1 (n : ℕ) : PowerSeries.map f (E1 R n) = E1 R' n := by
  simp [E1, map_qSum, map_geom]

lemma map_E2 (n : ℕ) : PowerSeries.map f (E2 R n) = E2 R' n := by
  simp [E2, map_qSum, map_geom]

lemma map_T (n : ℕ) : PowerSeries.map f (T R n) = T R' n := by
  simp [T, map_qSum, map_geom, map_E1]

lemma map_weight (k n ν : ℕ) : PowerSeries.map f (weight R k n ν) = weight R' k n ν := by
  rcases k with _ | _ | k <;> simp [weight, map_E1, map_T, map_ofNat]

lemma map_y (k μ : ℕ) : PowerSeries.map f (y R k μ) = y R' k μ := by
  simp only [y, map_qSum]
  congr 1; funext n; simp [plusTerm, map_invQPoch, map_weight]

lemma map_z (k κ : ℕ) : PowerSeries.map f (z R k κ) = z R' k κ := by
  simp only [z, map_qSum]
  congr 1; funext n; simp [minusTerm, map_invQPoch, map_weight]

lemma map_mul3 {S S' : Type*} [CommRing S] [CommRing S'] (g : S →+* S') (a b : Mat3 S) :
    Mat3.map g (mul a b) = mul (Mat3.map g a) (Mat3.map g b) := by
  apply Mat3.ext <;> simp [Mat3.map, mul]

/-- `S⁺` is compatible with ring homomorphisms. -/
theorem map_stokesPlus : Mat3.map (PowerSeries.map f) (stokesPlus R) = stokesPlus R' := by
  simp only [stokesPlus, map_mul3]
  simp [Mat3.map, leftPlus, flip, B, stokesForm, tr, A, rightPlus, map_y, map_z, map_E2,
    map_ofNat]

/-- `S⁻` is compatible with ring homomorphisms. -/
theorem map_stokesMinus : Mat3.map (PowerSeries.map f) (stokesMinus R) = stokesMinus R' := by
  simp only [stokesMinus, map_mul3]
  simp [Mat3.map, leftMinus, flip, B, stokesForm, tr, A, rightMinus, map_y, map_z, map_E2,
    map_ofNat]

end Map

lemma cc_qSum (f : ℕ → R⟦X⟧) :
    constantCoeff (qSum f) = constantCoeff (f 0) + constantCoeff (f 1) := by
  rw [← coeff_zero_eq_constantCoeff_apply, qSum, coeff_mk, sum_range_succ, sum_range_succ]
  simp

lemma cc_of_dvd {f : R⟦X⟧} {n : ℕ} (h : q ^ (n + 1) ∣ f) : constantCoeff f = 0 := by
  simpa using X_pow_dvd_iff.1 h 0 (by omega)

lemma cc_weight (k n ν : ℕ) : constantCoeff (weight R k n ν) =
    match k with | 0 => 1 | 1 => (ν : R) | _ => (ν.choose 2 : R) := by
  rcases k with _ | _ | k <;>
    simp [weight, cc_of_dvd (dvd_E1 R n), cc_of_dvd (dvd_T R n), map_ofNat]

lemma cc_y (k μ : ℕ) : constantCoeff (y R k μ) = constantCoeff (weight R k 0 μ) := by
  rw [y, cc_qSum]; simp [plusTerm, invQPoch_zero]

lemma cc_z_zero (k : ℕ) : constantCoeff (z R k 0) =
    constantCoeff (weight R k 0 0) - constantCoeff (weight R k 1 1) := by
  rw [z, cc_qSum]; simp [minusTerm, constantCoeff_invQPoch]; ring

lemma cc_z_succ (k κ : ℕ) :
    constantCoeff (z R k (κ + 1)) = constantCoeff (weight R k 0 (κ + 1)) := by
  rw [z, cc_qSum]; simp [minusTerm, constantCoeff_invQPoch]

/-- The constant term of `S⁺`. -/
theorem stokesPlus_zero :
    Mat3.map constantCoeff (stokesPlus R) = ⟨1, 4, 0, 0, 1, 0, -3, -9, 1⟩ := by
  simp only [stokesPlus, map_mul3]
  apply Mat3.ext <;>
    simp [Mat3.map, mul, leftPlus, flip, B, stokesForm, tr, A, rightPlus, cc_y, cc_z_zero,
      cc_z_succ, cc_weight, cc_of_dvd (dvd_E2 R 0), map_ofNat] <;> norm_num

/-- The constant term of `S⁻`. -/
theorem stokesMinus_zero :
    Mat3.map constantCoeff (stokesMinus R) = ⟨1, 0, 3, -4, 1, -3, 0, 0, 1⟩ := by
  simp only [stokesMinus, map_mul3]
  apply Mat3.ext <;>
    simp [Mat3.map, mul, leftMinus, flip, B, stokesForm, tr, A, rightMinus, cc_y, cc_z_zero,
      cc_z_succ, cc_weight, cc_of_dvd (dvd_E2 R 0), map_ofNat] <;> norm_num

/-- **The Stokes matrices of `5₂`, to all orders in `q`.** Over any commutative ring in which `12`
has an inverse `r`: `det W_m = 2` for `m ≥ -1` and the orthogonality relation for `m ≥ 0`; the
Stokes matrices are the images of matrices over `ℤ⟦q⟧`; they have determinant `1`; `(S⁺)ᵀ S⁻ = 1`; and their constant terms are as displayed. -/
theorem fiveTwo_stokes_all_orders {r : R} (hr : 12 * r = 1) :
    (∀ μ, det (W R r μ) = 2) ∧
      (∀ m : ℕ, smul (6 * C r) (mul (W R r m)
          (mul ⟨0, 0, 1, 0, 2, 0, 1, 0, 0⟩ (tr (Winv R r m)))) =
        ⟨1, 0, 0, 0, 0, 1, 0, 1, 3 - q ^ m⟩) ∧
      sourcePlus r = Mat3.map (PowerSeries.map (Int.castRingHom R)) (stokesPlus ℤ) ∧
      sourceMinus r = Mat3.map (PowerSeries.map (Int.castRingHom R)) (stokesMinus ℤ) ∧
      det (sourcePlus r) = 1 ∧ det (sourceMinus r) = 1 ∧
      mul (tr (sourcePlus r)) (sourceMinus r) = one ∧
      Mat3.map constantCoeff (sourcePlus r) = ⟨1, 4, 0, 0, 1, 0, -3, -9, 1⟩ ∧
      Mat3.map constantCoeff (sourceMinus r) = ⟨1, 0, 3, -4, 1, -3, 0, 0, 1⟩ := by
  rw [sourcePlus_eq hr, sourceMinus_eq hr, map_stokesPlus, map_stokesMinus]
  exact ⟨det_W hr, source_orthogonality hr, rfl, rfl, det_stokesPlus R, det_stokesMinus R,
    tr_stokesPlus_mul_stokesMinus R, stokesPlus_zero, stokesMinus_zero⟩

end QCalculus.FiveTwoStokesQSeries
