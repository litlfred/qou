import MathlibExt.PowerSeriesHensel
import QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon
import QOU.MassTheory.Backing.H3MarkovWenzlWeights

/-!
# The Borromean Markov trace: long division, expansion in `h`, and the characters

`borromean_trace_every_item` states every claim of the page. The expansion in `h = q - q⁻¹` is taken in `R⟦h⟧` for a commutative
ring `R` in which `2` is invertible. There the equation `q² - h q - 1 = 0` has a solution with constant term `1`.
-/

namespace QOU.BraidKnot.BorromeanTrace

open PowerSeries QOU.Machinery.H3 QOU.MassTheory.Backing.H3MarkovWenzlWeights
open QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon

section ring
variable {R : Type*} [CommRing R]

/-- The character of the partition `(2,1)` on normal-form coordinates. -/
theorem chi21 (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) (v : Fin 6 → R) :
    (rho21 q qi u v).trace = 2 * v 0 + (q - qi) * (v 1 + v 2) - v 3 - v 4 := by
  have e : ∀ w : Fin 6 → R, (rho21 q qi u w).trace = w 0 * (1 + 1) + w 1 * (q - qi) + w 2 * (-qi ^ 2 * u + q ^ 2 * u) +
      w 3 * (-qi ^ 2 * u * q - q ^ 2 * u * qi) + w 4 * (-qi ^ 2 * u * q - q ^ 2 * u * qi) +
      w 5 * (-q ^ 2 * qi ^ 2 * u + qi ^ 2 * q ^ 2 * u) := fun w => by
    rw [(rho21 q qi u w).trace_fin_two]
    simp [rho21, S0, S1]
    ring
  rw [e]
  linear_combination (v 2 * (q - qi) - v 3 - v 4) * hu + (-(v 3 + v 4) * u * (q + qi)) * hq

/-- The braid `σ₀² σ₁⁻²` in normal-form coordinates: the right action of its four letters on `1`. -/
def pureNF (h : R) : Fin 6 → R :=
  let v := mulσ₀ h (mulσ₀ h borNfOne)
  let w := mulσ₁ h v - h • v
  mulσ₁ h w - h • w

theorem pureNF_eq (h : R) : pureNF h = ![1 + h ^ 2, h + h ^ 3, -h, 0, -h ^ 2, 0] := by
  funext i
  fin_cases i <;> simp [pureNF, mulσ₀, mulσ₁, borNfOne] <;> ring

/-- `(h² + 4) f = P` determines the coefficients of `f`. -/
theorem coeff_rec {f P : R⟦X⟧} (h : (X ^ 2 + 4) * f = P) :
    4 * coeff 0 f = coeff 0 P ∧ 4 * coeff 1 f = coeff 1 P ∧ ∀ n, coeff n f + 4 * coeff (n + 2) f = coeff (n + 2) P := by
  have h4 : ∀ n, coeff n (4 * f) = 4 * coeff n f := fun n => by
    rw [show (4 : R⟦X⟧) = C 4 by rw [map_ofNat], coeff_C_mul]
  refine ⟨?_, ?_, fun n => ?_⟩ <;> rw [← h, add_mul, map_add, h4, coeff_X_pow_mul']
  · simp
  · simp
  · simp
/-- In `R⟦h⟧` with `2` invertible: `q - q⁻¹ = h` with `q(0) = 1`, and `q + q⁻¹` is a unit. -/
theorem exists_q {e : R} (he : 2 * e = 1) : ∃ q qi u : R⟦X⟧, constantCoeff q = 1 ∧ q * qi = 1 ∧ q - qi = X ∧ (q + qi) * u = 1 := by
  let f : Polynomial R⟦X⟧ := Polynomial.X ^ 2 - Polynomial.C X * Polynomial.X - 1
  have hf : f.map constantCoeff = Polynomial.X ^ 2 - 1 := by simp [f]
  obtain ⟨h0, h1⟩ := PowerSeries.Hensel.root_spec f 1 (by simp [hf]) (by
    rw [hf]; simp; exact isUnit_iff_exists_inv.2 ⟨e, by rw [one_add_one_eq_two, he]⟩)
  set q := PowerSeries.Hensel.root f 1
  have hq : q ^ 2 - X * q - 1 = 0 := by simpa [f] using h1
  have hu : IsUnit (q + (q - X)) := by
    rw [isUnit_iff_constantCoeff, map_add, map_sub, h0, constantCoeff_X]
    exact isUnit_iff_exists_inv.2 ⟨e, by linear_combination he⟩
  obtain ⟨u, hu⟩ := isUnit_iff_exists_inv.1 hu
  exact ⟨q, q - X, u, h0, by linear_combination hq, by ring, hu⟩

/-- The algebra over every commutative ring in which `q` and `[2] = q + q⁻¹` are invertible. -/
theorem algebra {q qi u : R} (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    (q + qi) ^ 2 = (q - qi) ^ 2 + 4 ∧ (q ^ 3 + q + qi + qi ^ 3) * u ^ 3 = ((q - qi) ^ 2 + 2) * u ^ 2 ∧
    chi1 q (borromeanNF (q - qi)) = 1 ∧ chi1 (-qi) (borromeanNF (q - qi)) = 1 ∧
    (rho21 q qi u (borromeanNF (q - qi))).trace = 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 ∧
    trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) = (4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) * u ^ 2 ∧
    chi1 q (pureNF (q - qi)) = 1 ∧ chi1 (-qi) (pureNF (q - qi)) = 1 ∧
    (rho21 q qi u (pureNF (q - qi))).trace = 2 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4 ∧
    trM (q ^ 2 * u) (q - qi) (pureNF (q - qi)) = ((q - qi) ^ 2 + 2) ^ 2 * u ^ 2 := by
  have h1 : (q + qi) ^ 2 = (q - qi) ^ 2 + 4 := by linear_combination 4 * hq
  have h2 : (q ^ 3 + q + qi + qi ^ 3) * u ^ 3 = ((q - qi) ^ 2 + 2) * u ^ 2 := by
    linear_combination ((q - qi) ^ 2 + 2) * u ^ 2 * hu + (q + qi) * u ^ 3 * hq
  have w := (h3_markov_wenzl_weights q qi u hq hu).1
  have b1 : chi1 q (borromeanNF (q - qi)) = 1 := by
    rw [borromeanNF_eq]; simp [chi1]; linear_combination (q - qi) ^ 4 * hq
  have b2 : chi1 (-qi) (borromeanNF (q - qi)) = 1 := by
    rw [borromeanNF_eq]; simp [chi1]; linear_combination (q - qi) ^ 4 * hq
  have b3 : (rho21 q qi u (borromeanNF (q - qi))).trace = 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 := by
    rw [chi21 q qi u hq hu, borromeanNF_eq]; simp; ring
  have c1 : chi1 q (pureNF (q - qi)) = 1 := by
    rw [pureNF_eq]; simp [chi1]; linear_combination -(q - qi) ^ 2 * hq
  have c2 : chi1 (-qi) (pureNF (q - qi)) = 1 := by
    rw [pureNF_eq]; simp [chi1]; linear_combination -(q - qi) ^ 2 * hq
  have c3 : (rho21 q qi u (pureNF (q - qi))).trace = 2 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4 := by
    rw [chi21 q qi u hq hu, pureNF_eq]; simp; ring
  refine ⟨h1, h2, b1, b2, b3, ?_, c1, c2, c3, ?_⟩
  · have := w (borromeanNF (q - qi))
    rw [b1, b2, b3, h2] at this; rw [this]; ring
  · have := w (pureNF (q - qi))
    rw [c1, c2, c3, h2] at this; rw [this]; ring

/-- The argument for the vanishing of the `h²` coefficient, for any finite family of weights and characters. -/
theorem general {ι : Type*} [Fintype ι] (y χ : ι → R⟦X⟧) (d : ι → ℕ) (h1 : ∑ i, y i * (d i : R⟦X⟧) = 1) :
    ∑ i, coeff 2 (y i) * d i = 0 ∧
    coeff 2 (∑ i, y i * χ i) = ∑ i, coeff 2 (y i) * coeff 0 (χ i) + ∑ i, coeff 1 (y i) * coeff 1 (χ i) +
      ∑ i, coeff 0 (y i) * coeff 2 (χ i) ∧
    ((∀ i, coeff 0 (χ i) = d i) → (∀ i, d i ≤ 1 → coeff 2 (χ i) = 0) → (∀ i, coeff 1 (y i) = 0) →
      (∀ i, coeff 0 (y i) ≠ 0 → 1 < d i → coeff 2 (χ i) = 0) → coeff 2 (∑ i, y i * χ i) = 0) := by
  have a : ∑ i, coeff 2 (y i) * d i = 0 := by
    have := congrArg (coeff 2) h1
    rw [map_sum, coeff_one] at this
    rw [← (this.trans (by simp) : _ = (0 : R))]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [show ((d i : ℕ) : R⟦X⟧) = C (d i : R) by rw [map_natCast], coeff_mul_C]
  have b : coeff 2 (∑ i, y i * χ i) = ∑ i, coeff 2 (y i) * coeff 0 (χ i) + ∑ i, coeff 1 (y i) * coeff 1 (χ i) +
      ∑ i, coeff 0 (y i) * coeff 2 (χ i) := by
    rw [map_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.sub_zero, Nat.sub_self, Nat.reduceSub, zero_add]
    ring
  refine ⟨a, b, fun p o l t => ?_⟩
  rw [b, Finset.sum_congr rfl fun i _ => by rw [p i], a, Finset.sum_eq_zero fun i _ => by rw [l i, zero_mul], zero_add, zero_add]
  refine Finset.sum_eq_zero fun i _ => ?_
  by_cases hi : d i ≤ 1
  · rw [o i hi, mul_zero]
  · by_cases hy : coeff 0 (y i) = 0
    · rw [hy, zero_mul]
    · rw [t i hy (not_le.1 hi), mul_zero]

end ring

/-- **The Borromean Markov trace: checks and expansion.** -/
theorem borromean_trace_every_item :
    -- the cross-check with the Jones polynomial, the long division and the closed form
    (∀ (R : Type*) [CommRing R] (q qi u : R), q * qi = 1 → (q + qi) * u = 1 →
      murasugiBorromeanJones (q ^ 2) (qi ^ 2) =
        -(q ^ 2 + qi ^ 2) ^ 3 + 3 * (q ^ 2 + qi ^ 2) ^ 2 + (q ^ 2 + qi ^ 2) - 2 ∧
      (q + qi) ^ 2 = q ^ 2 + qi ^ 2 + 2 ∧ q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 ∧ (q + qi) ^ 2 = (q - qi) ^ 2 + 4 ∧
      trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) = murasugiBorromeanJones (q ^ 2) (qi ^ 2) * u ^ 2 ∧
      trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) =
        -(q ^ 2 + qi ^ 2) ^ 2 + 5 * (q ^ 2 + qi ^ 2) - 9 + 16 * u ^ 2 ∧
      trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) = (4 + (q - qi) ^ 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) * u ^ 2 ∧
      trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)) = 1 + (-3 * (q - qi) ^ 4 - (q - qi) ^ 6) * u ^ 2 ∧
      trM (q ^ 2 * u) (q - qi) borNfOne = 1 ∧
      -- the weights and the characters of the three partitions
      (∀ v, trM (q ^ 2 * u) (q - qi) v =
        (q ^ 3 + q + qi + qi ^ 3) * u ^ 3 * chi1 q v + u ^ 2 * (rho21 q qi u v).trace + 0 * chi1 (-qi) v) ∧
      (q ^ 3 + q + qi + qi ^ 3) * u ^ 3 * 1 + u ^ 2 * 2 + 0 * 1 = 1 ∧
      chi1 q (borromeanNF (q - qi)) = 1 ∧ chi1 (-qi) (borromeanNF (q - qi)) = 1 ∧
      (rho21 q qi u (borromeanNF (q - qi))).trace = 2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6 ∧
      (rho21 q qi u (borromeanNF (q - qi))).trace * q ^ 6 =
        -q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1 ∧
      -- the pure braid `σ₀² σ₁⁻²` of writhe zero
      chi1 q (pureNF (q - qi)) = 1 ∧ chi1 (-qi) (pureNF (q - qi)) = 1 ∧
      (rho21 q qi u (pureNF (q - qi))).trace = 2 + 3 * (q - qi) ^ 2 + (q - qi) ^ 4 ∧
      trM (q ^ 2 * u) (q - qi) (pureNF (q - qi)) = ((q - qi) ^ 2 + 2) ^ 2 * u ^ 2) ∧
    -- both braids are pure
    (((Equiv.swap (0 : Fin 3) 1)⁻¹ * Equiv.swap (1 : Fin 3) 2) ^ 3 = 1 ∧
      (Equiv.swap (0 : Fin 3) 1) ^ 2 * (Equiv.swap (1 : Fin 3) 2)⁻¹ ^ 2 = 1) ∧
    -- the expansions in `h`, over a ring in which `2` has the inverse `e`
    (∀ (R : Type*) [CommRing R] (e : R), 2 * e = 1 →
      (∃ q qi u : R⟦X⟧, constantCoeff q = 1 ∧ q * qi = 1 ∧ q - qi = X ∧ (q + qi) * u = 1) ∧
      ∀ q qi u : R⟦X⟧, q * qi = 1 → q - qi = X → (q + qi) * u = 1 →
        let c : ℕ → R := fun n => coeff n (trM (q ^ 2 * u) (q - qi) (borromeanNF (q - qi)))
        (c 0 = 1 ∧ c 2 = 0 ∧ c 4 = -3 * e ^ 2 ∧ c 6 = -e ^ 4 ∧ c 8 = e ^ 6 ∧ (∀ n, c (2 * n + 1) = 0) ∧
          ∀ n, c (n + 7) = -e ^ 2 * c (n + 5)) ∧
        coeff 2 ((q ^ 3 + q + qi + qi ^ 3) * u ^ 3 * chi1 q (borromeanNF (q - qi))) = e ^ 3 ∧
        coeff 2 (u ^ 2 * (rho21 q qi u (borromeanNF (q - qi))).trace) = -e ^ 3 ∧
        coeff 2 ((rho21 q qi u (borromeanNF (q - qi))).trace) = 0 ∧
        (coeff 0 (trM (q ^ 2 * u) (q - qi) (pureNF (q - qi))) = 1 ∧ coeff 1 (trM (q ^ 2 * u) (q - qi) (pureNF (q - qi))) = 0 ∧
          coeff 2 (trM (q ^ 2 * u) (q - qi) (pureNF (q - qi))) = 3 * e ^ 2 ∧
          coeff 3 (trM (q ^ 2 * u) (q - qi) (pureNF (q - qi))) = 0)) ∧
    -- the general argument
    (∀ (R : Type*) [CommRing R] (ι : Type*) [Fintype ι] (y χ : ι → R⟦X⟧) (d : ι → ℕ), ∑ i, y i * (d i : R⟦X⟧) = 1 →
      ∑ i, coeff 2 (y i) * d i = 0 ∧
      coeff 2 (∑ i, y i * χ i) = ∑ i, coeff 2 (y i) * coeff 0 (χ i) + ∑ i, coeff 1 (y i) * coeff 1 (χ i) +
        ∑ i, coeff 0 (y i) * coeff 2 (χ i) ∧
      ((∀ i, coeff 0 (χ i) = d i) → (∀ i, d i ≤ 1 → coeff 2 (χ i) = 0) → (∀ i, coeff 1 (y i) = 0) →
        (∀ i, coeff 0 (y i) ≠ 0 → 1 < d i → coeff 2 (χ i) = 0) → coeff 2 (∑ i, y i * χ i) = 0)) := by
  refine ⟨fun R _ q qi u hq hu => ?_, by decide, fun R _ e he => ⟨exists_q he, fun q qi u hq hX hu => ?_⟩,
    fun R _ ι _ y χ d h => general y χ d h⟩
  · obtain ⟨h1, h2, b1, b2, b3, b4, c1, c2, c3, c4⟩ := algebra hq hu
    have hJ : murasugiBorromeanJones (q ^ 2) (qi ^ 2) =
        -(q ^ 2 + qi ^ 2) ^ 3 + 3 * (q ^ 2 + qi ^ 2) ^ 2 + (q ^ 2 + qi ^ 2) - 2 := by
      unfold murasugiBorromeanJones
      linear_combination (3 * (q ^ 2 + qi ^ 2) - 6) * (q * qi + 1) * hq
    have hU : q ^ 2 + qi ^ 2 = (q - qi) ^ 2 + 2 := by linear_combination 2 * hq
    have hu2 : ((q - qi) ^ 2 + 4) * u ^ 2 = 1 := by rw [← h1]; linear_combination ((q + qi) * u + 1) * hu
    refine ⟨hJ, by linear_combination 2 * hq, hU, h1, ?_, ?_, b4, ?_, by simp [trM, TRM, borNfOne, Fin.sum_univ_six],
      (h3_markov_wenzl_weights q qi u hq hu).1, ?_, b1, b2, b3, ?_, c1, c2, c3, c4⟩
    · rw [b4, hJ, hU]; ring
    · rw [b4, hU]; linear_combination (-((q - qi) ^ 2 + 2) ^ 2 + 5 * ((q - qi) ^ 2 + 2) - 9) * hu2
    · rw [b4]; linear_combination hu2
    · rw [h2]; linear_combination hu2
    · have e2 : (q - qi) * q = q ^ 2 - 1 := by linear_combination -hq
      have e4 : (q - qi) ^ 4 * q ^ 4 = (q ^ 2 - 1) ^ 4 := by rw [← mul_pow, e2]
      have e6 : (q - qi) ^ 6 * q ^ 6 = (q ^ 2 - 1) ^ 6 := by rw [← mul_pow, e2]
      rw [b3]; linear_combination -3 * q ^ 2 * e4 - e6
  · obtain ⟨-, h2, b1, b2, b3, b4, -, -, -, c4⟩ := algebra hq hu
    have hu2 : (X ^ 2 + 4) * u ^ 2 = 1 := by
      rw [← hX]; linear_combination ((q + qi) * u + 1) * hu - 4 * u ^ 2 * hq
    rw [b1, b3, b4, c4, h2, hX]
    have cc : ∀ {x y : R}, 4 * x = y → x = e ^ 2 * y := fun {x y} h => by
      rw [← h]; linear_combination (-(2 * e + 1) * x) * he
    have num : ∀ (a b c d : R) (n : ℕ), coeff n (C a + C b * X ^ 2 + C c * X ^ 4 + C d * X ^ 6 : R⟦X⟧) =
        (if n = 0 then a else 0) + (if n = 2 then b else 0) + (if n = 4 then c else 0) + if n = 6 then d else 0 := fun a b c d n => by
      simp only [map_add, coeff_C_mul, coeff_X_pow, coeff_C, mul_ite, mul_one, mul_zero]
    -- a rational function with denominator `h² + 4`
    have rat : ∀ (a b c d : R) (f : R⟦X⟧), f = (C a + C b * X ^ 2 + C c * X ^ 4 + C d * X ^ 6) * u ^ 2 →
        coeff 0 f = e ^ 2 * a ∧ coeff 1 f = 0 ∧ ∀ n, coeff (n + 2) f = e ^ 2 *
          ((if n = 0 then b else 0) + (if n = 2 then c else 0) + (if n = 4 then d else 0) - coeff n f) := by
      rintro a b c d f rfl
      obtain ⟨a0, a1, an⟩ := coeff_rec (f := (C a + C b * X ^ 2 + C c * X ^ 4 + C d * X ^ 6) * u ^ 2)
        (P := C a + C b * X ^ 2 + C c * X ^ 4 + C d * X ^ 6)
        (by linear_combination (C a + C b * X ^ 2 + C c * X ^ 4 + C d * X ^ 6) * hu2)
      rw [num] at a0 a1
      refine ⟨by simpa using cc a0, by simpa using cc a1, fun n => cc ?_⟩
      have := an n
      rw [num] at this
      simp only [Nat.add_eq_zero, OfNat.ofNat_ne_zero, and_false, if_false, zero_add, Nat.reduceEqDiff, Nat.add_eq_right] at this
      linear_combination this
    have k2 : (C 2 : R⟦X⟧) = 2 := map_ofNat C 2
    have k3 : (C 3 : R⟦X⟧) = 3 := map_ofNat C 3
    have k4 : (C 4 : R⟦X⟧) = 4 := map_ofNat C 4
    obtain ⟨a0, a1, an⟩ := rat 4 1 (-3) (-1) ((4 + X ^ 2 - 3 * X ^ 4 - X ^ 6) * u ^ 2) (by simp only [map_neg, k3, k4, map_one]; ring)
    obtain ⟨y0, -, yn⟩ := rat 2 1 0 0 ((X ^ 2 + 2) * u ^ 2 * 1) (by simp only [k2, map_zero, map_one]; ring)
    obtain ⟨x0, -, xn⟩ := rat 2 0 (-3) (-1) (u ^ 2 * (2 - 3 * X ^ 4 - X ^ 6)) (by simp only [map_neg, k2, k3, map_zero, map_one]; ring)
    obtain ⟨w0, w1, wn⟩ := rat 4 4 1 0 ((X ^ 2 + 2) ^ 2 * u ^ 2) (by simp only [k4, map_zero, map_one]; ring)
    have e2 : e ^ 2 * 4 = 1 := by linear_combination (2 * e + 1) * he
    have a2 := an 0
    have y2 := yn 0
    have x2 := xn 0
    have w2 := wn 0
    have w3 := wn 1
    rw [a0, e2] at a2
    rw [y0] at y2
    rw [x0] at x2
    rw [w0] at w2
    rw [w1] at w3
    have a4 := an 2
    norm_num at a2 a4 y2 x2 w2 w3
    rw [a2] at a4
    have a6 := an 4
    rw [a4] at a6
    have a8 := an 6
    rw [a6] at a8
    norm_num at a4 a6 a8
    have odd : ∀ n, coeff (2 * n + 1) ((4 + X ^ 2 - 3 * X ^ 4 - X ^ 6 : R⟦X⟧) * u ^ 2) = 0 := fun n => by
      induction n with
      | zero => exact a1
      | succ n ih =>
        rw [show 2 * (n + 1) + 1 = 2 * n + 1 + 2 by ring, an, ih, if_neg (by omega), if_neg (by omega), if_neg (by omega)]; ring
    have h3 : (2 - 3 * X ^ 4 - X ^ 6 : R⟦X⟧) = C 2 + C 0 * X ^ 2 + C (-3) * X ^ 4 + C (-1) * X ^ 6 := by
      simp only [map_neg, k2, k3, map_zero, map_one]; ring
    refine ⟨⟨a0.trans e2, ?_, ?_, ?_, ?_, odd, fun n => ?_⟩, ?_, ?_, ?_, w0.trans e2, w1, ?_, ?_⟩
    · exact a2
    · linear_combination a4
    · linear_combination a6 + e ^ 2 * e2
    · linear_combination a8 - e ^ 4 * e2
    · show coeff (n + 5 + 2) _ = _
      rw [an, if_neg (by omega), if_neg (by omega), if_neg (by omega)]; ring
    · rw [mul_one] at yn ⊢; linear_combination y2 - (e ^ 3 + e ^ 2) * he
    · linear_combination x2 - e ^ 3 * he
    · rw [h3, num]; simp
    · linear_combination w2 - e ^ 2 * e2
    · exact w3

end QOU.BraidKnot.BorromeanTrace
