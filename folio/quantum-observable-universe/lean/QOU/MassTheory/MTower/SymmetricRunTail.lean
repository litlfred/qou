import QOU.MassTheory.MTower.ColourTailBound

/-!
# Premise A3: the symmetric run of the Bratteli walk (`[CommRing R]` & ordered-ring core)

Algebraic & ordered-ring core (§7c / `qou-dk7p`; owner ruling 2026-11-27: rings, never fields) of `QOU/MassTheory/MTower/SymmetricRunTail.lean`
(front F8e, bean `qou-8yo1`, epic `qou-mfx2`), with **zero** `Tendsto`, **zero** `tsum`, and
**zero** `ℝ` completeness:
* `tail_sum_finite` (`[CommRing R]`): exact Abel summation.
* `run_law`, `run_exit`, `expected_run_cost` (`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`,
  `q⁻¹` and `/` as `Ring.inverse`, with `q`, `q² ± 1` and the brackets `[j+1]` assumed units):
  top-row survival product `Π_{j<k} p_up(j) = τ(P_k)` and exit law.
* `tau_le_geom`, `tau_nonneg'`, `ratio_lt_one`, `boundary_term_abs_le`: explicit geometric rate
  `|τ_K Σ_{k≤K} g_k| ≤ C (K+1)(q/h)(q/[2])^K` over any strict ordered commutative ring.

The archimedean `Tendsto`/`tsum` limit theorems (`summable_tau_mul`, `boundary_tendsto_zero`,
`tail_sum_limit`) live in `QOU/Transcendental/MassTheory/MTower/SymmetricRunTailReal.lean`.
No `sorry`, no `Coev`.
-/

set_option autoImplicit false

namespace QOU.MTower.SymmetricRunTail

open Finset QOU.Core.QStepIdentities QOU.MTower.ColourTailBound

/-! ## Abel summation, over any commutative ring -/

theorem tail_sum_finite {R : Type*} [CommRing R] (T g : ℕ → R) (K : ℕ) :
    ∑ k ∈ range (K + 1), T k * g k =
      ∑ m ∈ range K, (T m - T (m + 1)) * ∑ k ∈ range (m + 1), g k +
        T K * ∑ k ∈ range (K + 1), g k := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [sum_range_succ, ih, sum_range_succ (fun m => (T m - T (m + 1)) * ∑ k ∈ range (m + 1), g k),
      sum_range_succ g (K + 1)]
    ring

/-! ## The run law and geometric boundary rate, over an ordered commutative ring -/

section Run

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Up-probability at the top-row vertex `j`: `p_up(j) = [j+2]/([2][j+1])`. -/
noncomputable def pUp (q : K) (j : ℕ) : K :=
  bal (q + Ring.inverse q) (j + 2) * Ring.inverse ((q + Ring.inverse q) * bal (q + Ring.inverse q) (j + 1))

/-- Down-probability at the top-row vertex `j`: `p_down(j) = [j]/([2][j+1])`. -/
noncomputable def pDown (q : K) (j : ℕ) : K :=
  bal (q + Ring.inverse q) j * Ring.inverse ((q + Ring.inverse q) * bal (q + Ring.inverse q) (j + 1))

theorem bal_pos {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) {n : ℕ} (hn : 1 ≤ n) : 0 < bal (q + Ring.inverse q) n := by
  have hq0 : 0 < q := by linarith
  obtain ⟨-, hH, hh, -⟩ := inverse_two_and_h hu hm hp
  have hiq := inverse_pos_of_isUnit hq0 hu
  have hiM := inverse_pos_of_isUnit (by nlinarith : (0 : K) < q ^ 2 - 1) hm
  have e1 : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hu
  rw [bal_eq hu hh, hH]
  apply mul_pos _ (by positivity)
  have hiq1 : Ring.inverse q < 1 := by nlinarith
  have h1 : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  have h2 : Ring.inverse q ^ n < 1 := pow_lt_one₀ hiq.le hiq1 (by omega)
  linarith

/-- **Run law:** `Π_{j<k} p_up(j) = τ(P_k) = [k+1]/[2]^k`. -/
theorem run_law {q : K} (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (hb : ∀ j, IsUnit (bal (q + Ring.inverse q) (j + 1))) (k : ℕ) :
    ∏ j ∈ range k, pUp q j = tau q k := by
  obtain ⟨-, -, -, ht⟩ := inverse_two_and_h hu hm hp
  induction k with
  | zero => simp [tau, bal]
  | succ k ih =>
    rw [prod_range_succ, ih]
    have eb := Ring.mul_inverse_cancel _ (hb k)
    simp only [tau, pUp]
    rw [Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow, pow_succ]
    generalize Ring.inverse (q + Ring.inverse q) = T
    generalize bal (q + Ring.inverse q) (k + 1) = B at eb ⊢
    linear_combination bal (q + Ring.inverse q) (k + 2) * T ^ k * T * eb

/-- **Exit law:** `P(N = m) = τ_m − τ_{m+1} = τ_m · p_down(m)`, and `p_up + p_down = 1`. -/
theorem run_exit {q : K} (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1)) (hp : IsUnit (q ^ 2 + 1))
    (hb : ∀ j, IsUnit (bal (q + Ring.inverse q) (j + 1))) (m : ℕ) :
    tau q m - tau q (m + 1) = tau q m * pDown q m ∧ pUp q m + pDown q m = 1 := by
  obtain ⟨-, -, -, ht⟩ := inverse_two_and_h hu hm hp
  have hw := walk_sum (q + Ring.inverse q) m
  have et := Ring.mul_inverse_cancel _ ht
  have eb := Ring.mul_inverse_cancel _ (hb m)
  constructor
  · simp only [tau, pDown]
    rw [Ring.mul_inverse_rev, ← Ring.inverse_pow, ← Ring.inverse_pow, pow_succ,
      show m + 1 + 1 = m + 2 from rfl]
    generalize Ring.inverse (q + Ring.inverse q) = T at et ⊢
    generalize q + Ring.inverse q = t at hw et eb ⊢
    generalize bal t (m + 1) = B at eb hw ⊢
    generalize bal t (m + 2) = B2 at hw ⊢
    generalize bal t m = B0 at hw ⊢
    generalize Ring.inverse B = Ib at eb ⊢
    linear_combination -(B * T ^ m) * et - B0 * T ^ m * T * eb - T ^ m * T * hw
  · simp only [pUp, pDown]
    rw [← add_mul, hw]
    exact Ring.mul_inverse_cancel _ (ht.mul (hb m))

/-- **The symmetric-run reading (theorem part of A3).** -/
theorem expected_run_cost {q : K} (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (hb : ∀ j, IsUnit (bal (q + Ring.inverse q) (j + 1)))
    (g : ℕ → K) (Kn : ℕ) :
    ∑ k ∈ range (Kn + 1), tau q k * g k =
      ∑ m ∈ range Kn, (tau q m * pDown q m) * ∑ k ∈ range (m + 1), g k +
        tau q Kn * ∑ k ∈ range (Kn + 1), g k := by
  rw [tail_sum_finite (tau q) g Kn]
  congr 1
  refine sum_congr rfl fun m _ => ?_
  rw [(run_exit hu hm hp hb m).1]

theorem tau_le_geom {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (k : ℕ) :
    tau q k ≤ q * Ring.inverse (q - Ring.inverse q) * (q * Ring.inverse (q + Ring.inverse q)) ^ k := by
  have hq0 : 0 < q := by linarith
  obtain ⟨hT, hH, hh, -⟩ := inverse_two_and_h hu hm hp
  have hiq := inverse_pos_of_isUnit hq0 hu
  have hiP := inverse_pos_of_isUnit (by positivity : (0 : K) < q ^ 2 + 1) hp
  have hiM := inverse_pos_of_isUnit (by nlinarith : (0 : K) < q ^ 2 - 1) hm
  unfold tau
  rw [bal_eq hu hh, ← Ring.inverse_pow (q + Ring.inverse q), hT, hH]
  have hd : 0 ≤ q * Ring.inverse (q ^ 2 - 1) * (q * Ring.inverse (q ^ 2 + 1)) ^ k := by positivity
  have : 0 ≤ Ring.inverse q ^ (k + 1) := by positivity
  calc (q ^ (k + 1) - Ring.inverse q ^ (k + 1)) * (q * Ring.inverse (q ^ 2 - 1)) *
        (q * Ring.inverse (q ^ 2 + 1)) ^ k
      = (q ^ (k + 1) - Ring.inverse q ^ (k + 1)) *
          (q * Ring.inverse (q ^ 2 - 1) * (q * Ring.inverse (q ^ 2 + 1)) ^ k) := by ring
    _ ≤ q ^ (k + 1) * (q * Ring.inverse (q ^ 2 - 1) * (q * Ring.inverse (q ^ 2 + 1)) ^ k) :=
        mul_le_mul_of_nonneg_right (by linarith) hd
    _ = q * (q * Ring.inverse (q ^ 2 - 1)) * (q * (q * Ring.inverse (q ^ 2 + 1))) ^ k := by
        rw [pow_succ, mul_pow]; ring

theorem tau_nonneg' {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (k : ℕ) : 0 ≤ tau q k := tau_nonneg hq hu hm hp k

theorem ratio_lt_one {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) :
    0 ≤ q * Ring.inverse (q + Ring.inverse q) ∧ q * Ring.inverse (q + Ring.inverse q) < 1 := by
  obtain ⟨hT, -, -, -⟩ := inverse_two_and_h hu hm hp
  obtain ⟨-, -, h0, h1⟩ := tail_bounds hq hu hm hp 0
  rw [hT, ← mul_assoc, ← sq]
  exact ⟨h0.le, h1⟩

/-- **Explicit finite boundary rate over any strict ordered commutative ring (`0` `Tendsto`):**
`|τ_K Σ_{k≤K} g_k| ≤ C · (q / (q − q⁻¹)) · (K · r^K + r^K)` with `r = q / (q + q⁻¹) < 1`. -/
theorem boundary_term_abs_le {q : K} (hq : 1 < q) (hu : IsUnit q) (hm : IsUnit (q ^ 2 - 1))
    (hp : IsUnit (q ^ 2 + 1)) (g : ℕ → K) (C : K) (hg : ∀ k, |g k| ≤ C) (Kn : ℕ) :
    |tau q Kn * ∑ k ∈ range (Kn + 1), g k| ≤
      C * (q * Ring.inverse (q - Ring.inverse q)) *
        (((Kn : K) * (q * Ring.inverse (q + Ring.inverse q)) ^ Kn) +
          (q * Ring.inverse (q + Ring.inverse q)) ^ Kn) := by
  obtain ⟨hr0, _⟩ := ratio_lt_one hq hu hm hp
  have hq0 : 0 < q := by linarith
  obtain ⟨-, hH, -, -⟩ := inverse_two_and_h hu hm hp
  have hiM := inverse_pos_of_isUnit (by nlinarith : (0 : K) < q ^ 2 - 1) hm
  have hHp : 0 ≤ q * Ring.inverse (q - Ring.inverse q) := by rw [hH]; positivity
  rw [abs_mul, abs_of_nonneg (tau_nonneg' hq hu hm hp Kn)]
  have hs : |∑ k ∈ range (Kn + 1), g k| ≤ (Kn + 1 : K) * C := by
    calc |∑ k ∈ range (Kn + 1), g k| ≤ ∑ k ∈ range (Kn + 1), |g k| := abs_sum_le_sum_abs _ _
      _ ≤ ∑ _k ∈ range (Kn + 1), C := sum_le_sum fun k _ => hg k
      _ = (Kn + 1 : K) * C := by simp
  calc tau q Kn * |∑ k ∈ range (Kn + 1), g k|
      ≤ (q * Ring.inverse (q - Ring.inverse q) * (q * Ring.inverse (q + Ring.inverse q)) ^ Kn) *
          ((Kn + 1 : K) * C) :=
        mul_le_mul (tau_le_geom hq hu hm hp Kn) hs (abs_nonneg _) (by positivity)
    _ = C * (q * Ring.inverse (q - Ring.inverse q)) *
          (((Kn : K) * (q * Ring.inverse (q + Ring.inverse q)) ^ Kn) +
            (q * Ring.inverse (q + Ring.inverse q)) ^ Kn) := by
        ring

end Run

end QOU.MTower.SymmetricRunTail
