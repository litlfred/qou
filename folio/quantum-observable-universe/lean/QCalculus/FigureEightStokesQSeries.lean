import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.RingTheory.PowerSeries.WellKnown
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.NumberTheory.Divisors

/-!
# QCalculus.FigureEightStokesQSeries — the Stokes matrices of `4₁` as integer q-series

Bean `qou-s5qs` (option 5.2 of `qou-gfsr`, epic `qou-dk7p`), stage 1.

The resurgent Stokes matrices of the figure-eight knot at `u = 0` are, by
Garoufalidis–Gu–Mariño [garoufalidis-gu-marino2023peacock, §5, eqs. (5.51),
(5.59)], explicit products of constant integer matrices and the matrix

  `W_{-1}(q) = [[G⁰_{-1}, G¹_{-1}], [G⁰_0, G¹_0]]`

of q-series

  `G⁰_m(q) = Σ_n (-1)ⁿ q^{n(n+1)/2 + m n} / (q;q)_n²`,
  `G¹_m(q) = Σ_n (-1)ⁿ q^{n(n+1)/2 + m n} / (q;q)_n² · (2m + E₁(q) + 2 Σ_{j=1}^{n} (1+q^j)/(1-q^j))`,
  `E₁(q) = 1 - 4 Σ_{n≥1} qⁿ/(1-qⁿ)`.

This file defines every one of these objects as a **formal power series over an
arbitrary commutative ring** `R`. No Borel transform, no Laplace integral, no
sector and no norm appears: `1/(q;q)_n` is the formal inverse of a power series
with constant term `1` (`PowerSeries.invOfUnit`), and each infinite sum over `n`
is defined coefficient by coefficient as a finite sum, which is legitimate
because the `n`-th term has `q`-adic order at least `n(n-1)/2`
(`coeff_term_eq_zero`, `coeff_G_eq_sum_of_le`: any cut-off past `i + 1` gives the
same `i`-th coefficient).

The Stokes matrices are then ring elements:

* `twoStokesPlus R  = A₊ · W · J · Wᵀ · B₊`,  i.e. `2 S⁺(q)`;
* `twoStokesMinus R = A₋ · W · J · Wᵀ · B₋`,  i.e. `2 S⁻(q)`,

stated with the factor `2` kept on the left so that no division is needed over
a general `R`.

## Proved here (sorry-free)

* `constantCoeff_W`: `W_{-1}(0) = [[0, -2], [1, 1]]`, so `det W_{-1}(0) = 2`
  (`det_W_zero`), the `q = 0` shadow of GGM Theorem 9 (`det W_m = 2`).
* `stokesPlus_zero`, `stokesMinus_zero`: the constant terms are
  `2·[[1, 3], [0, 1]]` and `2·[[1, 0], [-3, 1]]`, the matrices of GGM eq. (5.60),
  whose off-diagonal entries `±3` are the `4₁` Stokes constants used by
  `QOU.Resurgence.StokesDTBPSBridge`.
* Coefficient stabilisation (`coeff_G_eq_sum_of_le`): the `i`-th coefficient of
  each `G` is the `i`-th coefficient of any partial sum with more than `i + 1`
  terms.

## An erratum in the printed formula

GGM eq. (5.59a), as printed in the arXiv v3 TeX source
(`library/arxiv-2012.00062v3/source/files/GGM_peacock_20v4.tex`, label
`S41p`), has left factor `[[0, -1], [1, 1]]`. With that factor the `q = 0`
term is `[[-1, -3], [0, 1]]`, which contradicts the same paper's eq. (5.60)
(`S⁺(0) = [[1, 3], [0, 1]]`) and eq. (61) (`S⁺_{11} - 1 = -8q - …`). The left
factor used here, `A₊ = [[0, 1], [1, 1]]`, is the printed one with the sign of its
first row flipped; it reproduces (5.60) and (61), and it also restores
`det S⁺ = 1` (the printed factor has determinant `+1`, which forces
`det S⁺ = -1`, since `det J = -1`). This is not a fit: the sign is fixed
independently by GGM eq. (21), `S⁺_{σ₁σ₁}(q) = Ind^rot_{4₁}(0, 1; q)`, computed
from the Dimofte–Gaiotto–Gukov tetrahedral index in the companion probe
(`computations/probes/figure_eight_stokes_q_series_probe.py`, witness
`figure-eight-stokes-q-series.witness.json`), which gives
`1 - 8q - 9q² + 18q³ + 46q⁴ + 90q⁵ + 62q⁶ + O(q⁷)` with leading `+1`.
`S⁻` uses the printed (5.59b) unchanged; it already gives (5.60).

## What is NOT claimed

* That these q-series ARE the Stokes matrices of the Borel-resummed
  perturbative series of `4₁`. That identification is GGM Conjecture 10 plus
  their resurgence analysis; it is analytic and is cited, not formalized. If it
  is ever stated in Lean it belongs behind `QOU/Transcendental/`.
* The equality with the 3D index beyond the probe's `q⁶`. The higher
  coefficients are checked only by the exact-integer probe, not here.

Integrality of `S^±`, `det W_{-1} = 2` and `det S^± = 1` to all orders in `q` are
proved in `QCalculus.FigureEightStokesDeterminant`.

No empirical value enters this file.

-- Ref: [garoufalidis-gu-marino2023peacock]
-- Ref: [dimofte-gaiotto-gukov2014]
-/

namespace QCalculus.FigureEightStokesQSeries

open PowerSeries Finset

variable (R : Type*) [CommRing R]

local notation "q" => (PowerSeries.X : PowerSeries R)

/-! ### Formal inverses of `(q;q)_n` and `1 - q^j` -/

/-- `(q;q)_n = ∏_{k=1}^{n} (1 - q^k)` as a power series. -/
noncomputable def qPoch (n : ℕ) : PowerSeries R :=
  ∏ k ∈ range n, (1 - q ^ (k + 1))

lemma constantCoeff_qPoch (n : ℕ) : constantCoeff (qPoch R n) = 1 := by
  simp [qPoch, map_prod]

/-- `1/(q;q)_n`, the formal inverse (constant term `1`). -/
noncomputable def invQPoch (n : ℕ) : PowerSeries R :=
  invOfUnit (qPoch R n) 1

lemma qPoch_mul_invQPoch (n : ℕ) : qPoch R n * invQPoch R n = 1 :=
  mul_invOfUnit _ _ (by simp [constantCoeff_qPoch])

lemma constantCoeff_invQPoch (n : ℕ) : constantCoeff (invQPoch R n) = 1 := by
  have h := congrArg (constantCoeff) (qPoch_mul_invQPoch R n)
  simpa [constantCoeff_qPoch] using h

/-- `(1 + q^j)/(1 - q^j)` for `j ≥ 1`, using the formal inverse of `1 - q^j`. -/
noncomputable def ratio (j : ℕ) : PowerSeries R :=
  (1 + q ^ (j + 1)) * invOfUnit (1 - q ^ (j + 1)) 1

lemma constantCoeff_ratio (j : ℕ) : constantCoeff (ratio R j) = 1 := by
  have h : (1 - q ^ (j + 1)) * invOfUnit (1 - q ^ (j + 1)) (1 : Rˣ) = 1 :=
    mul_invOfUnit _ _ (by simp)
  have h' := congrArg (constantCoeff) h
  simp only [map_mul, map_sub, map_one, map_pow, constantCoeff_X, ne_eq,
    add_eq_zero, one_ne_zero, and_false, not_false_eq_true, zero_pow, sub_zero,
    one_mul] at h'
  simp [ratio, h']

/-- The Eisenstein series `E₁(q) = 1 - 4 Σ_{n≥1} qⁿ/(1-qⁿ) = 1 - 4 Σ_{n≥1} d(n) qⁿ`,
where `d(n)` is the number of divisors of `n`. -/
def E1 : PowerSeries R :=
  PowerSeries.mk fun i => if i = 0 then 1 else -4 * (i.divisors.card : R)

lemma constantCoeff_E1 : constantCoeff (E1 R) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply]; simp [E1]

/-! ### The series `G⁰_m`, `G¹_m` for `m = k - 1`, `k ∈ ℕ` -/

/-- The exponent `n(n+1)/2 + m n` with `m = k - 1`, i.e. `n(n-1)/2 + k n`, a
natural number for every `k : ℕ`. -/
def expo (k n : ℕ) : ℕ := n * (n - 1) / 2 + k * n

lemma le_expo (k n : ℕ) : n - 1 ≤ expo k n := by
  unfold expo
  rcases n with _ | n
  · simp
  · have : n ≤ (n + 1) * n / 2 := by
      rcases n with _ | n
      · simp
      · apply Nat.le_div_iff_mul_le (by norm_num) |>.mpr
        nlinarith
    simp only [Nat.add_sub_cancel]
    omega

/-- The weight `2m + E₁ + 2 Σ_{j=1}^{n} (1+q^j)/(1-q^j)` of `G¹`, with `m = k - 1`. -/
noncomputable def weight1 (k n : ℕ) : PowerSeries R :=
  C (2 * ((k : R) - 1)) + E1 R + 2 * ∑ j ∈ range n, ratio R j

/-- The `n`-th term of `G^j_{k-1}`: `(-1)ⁿ q^{expo} / (q;q)_n²`, times `weight1`
when `j = 1`. -/
noncomputable def term (j k n : ℕ) : PowerSeries R :=
  (-1) ^ n * q ^ expo k n * invQPoch R n ^ 2 * (if j = 0 then 1 else weight1 R k n)

lemma coeff_term_eq_zero (j k n i : ℕ) (h : i + 2 ≤ n) : coeff i (term R j k n) = 0 := by
  have hlt : i < expo k n := by have := le_expo k n; omega
  have : term R j k n = q ^ expo k n *
      ((-1) ^ n * invQPoch R n ^ 2 * (if j = 0 then 1 else weight1 R k n)) := by
    unfold term; ring
  rw [this, coeff_X_pow_mul', if_neg (by omega)]

/-- `G^j_{k-1}(q)`: the `i`-th coefficient is that of the partial sum over `n < i + 2`. -/
noncomputable def G (j k : ℕ) : PowerSeries R :=
  PowerSeries.mk fun i => coeff i (∑ n ∈ range (i + 2), term R j k n)

lemma coeff_sum_stable (j k i d : ℕ) :
    coeff i (∑ n ∈ range (i + 2 + d), term R j k n) =
      coeff i (∑ n ∈ range (i + 2), term R j k n) := by
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [← add_assoc, sum_range_succ, map_add, coeff_term_eq_zero R j k _ i (by omega),
      add_zero, ih]

/-- The defining cut-off is immaterial: any partial sum with at least `i + 2` terms
has the same `i`-th coefficient. So `G` is the `q`-adic sum of its terms. -/
lemma coeff_G_eq_sum_of_le (j k i M : ℕ) (hM : i + 2 ≤ M) :
    coeff i (G R j k) = coeff i (∑ n ∈ range M, term R j k n) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hM
  rw [coeff_sum_stable]
  simp only [G, coeff_mk]

lemma constantCoeff_G (j k : ℕ) :
    constantCoeff (G R j k) =
      constantCoeff (term R j k 0) + constantCoeff (term R j k 1) := by
  rw [← coeff_zero_eq_constantCoeff_apply, G, coeff_mk, sum_range_succ, sum_range_succ,
    sum_range_zero, zero_add, map_add, coeff_zero_eq_constantCoeff_apply,
    coeff_zero_eq_constantCoeff_apply]

/-! ### The matrix `W_{-1}` and the Stokes matrices -/

/-- `W_{-1}(q) = [[G⁰_{-1}, G¹_{-1}], [G⁰_0, G¹_0]]` (GGM eq. (5.50) at `m = -1`). -/
noncomputable def W : Matrix (Fin 2) (Fin 2) (PowerSeries R) :=
  !![G R 0 0, G R 1 0; G R 0 1, G R 1 1]

/-- Constant integer matrices, embedded in `R⟦q⟧`. -/
noncomputable def cst (M : Matrix (Fin 2) (Fin 2) ℤ) : Matrix (Fin 2) (Fin 2) (PowerSeries R) :=
  M.map (Int.castRingHom (PowerSeries R))

/-- `2 S⁺(q)`, GGM eq. (5.59a) with the sign-corrected left factor (see the module
docstring). -/
noncomputable def twoStokesPlus : Matrix (Fin 2) (Fin 2) (PowerSeries R) :=
  cst R !![0, 1; 1, 1] * W R * cst R !![0, 1; 1, 0] * (W R).transpose *
    cst R !![0, -1; 1, 2]

/-- `2 S⁻(q)`, GGM eq. (5.59b) as printed. -/
noncomputable def twoStokesMinus : Matrix (Fin 2) (Fin 2) (PowerSeries R) :=
  cst R !![-1, -1; 0, 1] * W R * cst R !![0, 1; 1, 0] * (W R).transpose *
    cst R !![1, 0; -2, 1]

/-! ### The `q = 0` terms -/

/-- `W_{-1}(0) = [[0, -2], [1, 1]]`. -/
theorem constantCoeff_W :
    (W R).map (constantCoeff) = !![0, -2; 1, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [W, constantCoeff_G, term, expo, weight1, constantCoeff_invQPoch,
      constantCoeff_E1, constantCoeff_ratio, map_ofNat]

/-- `det W_{-1}(0) = 2`: the `q⁰` term of GGM Theorem 9 (`det W_m = 2`). -/
theorem det_W_zero : Matrix.det ((W R).map constantCoeff) = 2 := by
  rw [constantCoeff_W, Matrix.det_fin_two_of]; ring

lemma map_cst (M : Matrix (Fin 2) (Fin 2) ℤ) :
    (cst R M).map (constantCoeff) = M.map (Int.castRingHom R) := by
  ext i j; simp [cst]

/-- `S⁺(0) = [[1, 3], [0, 1]]` (GGM eq. (5.60)), stated as `2 S⁺(0) = 2·[[1,3],[0,1]]`. -/
theorem stokesPlus_zero :
    (twoStokesPlus R).map (constantCoeff) = !![2, 6; 0, 2] := by
  simp only [twoStokesPlus, Matrix.map_mul, Matrix.transpose_map, map_cst,
    constantCoeff_W]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-- `S⁻(0) = [[1, 0], [-3, 1]]` (GGM eq. (5.60)). -/
theorem stokesMinus_zero :
    (twoStokesMinus R).map (constantCoeff) = !![2, 0; -6, 2] := by
  simp only [twoStokesMinus, Matrix.map_mul, Matrix.transpose_map, map_cst,
    constantCoeff_W]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring

/-! ### The proposition, bundled -/

/-- **`prop:figure-eight-stokes-leading`, constant terms.** `W_{-1}(0) = [[0, -2], [1, 1]]`,
`det W_{-1}(0) = 2`, `2 S⁺(0) = [[2, 6], [0, 2]]` and `2 S⁻(0) = [[2, 0], [-6, 2]]`, over any
commutative ring. -/
theorem figureEight_stokes_leading_constant_terms :
    (W R).map constantCoeff = !![0, -2; 1, 1]
      ∧ Matrix.det ((W R).map constantCoeff) = 2
      ∧ (twoStokesPlus R).map constantCoeff = !![2, 6; 0, 2]
      ∧ (twoStokesMinus R).map constantCoeff = !![2, 0; -6, 2] :=
  ⟨constantCoeff_W R, det_W_zero R, stokesPlus_zero R, stokesMinus_zero R⟩

/-- **`prop:figure-eight-stokes-leading`, halved.** If `2` is not a zero divisor in `R`
(`IsLeftRegular 2`, e.g. over `ℤ`), any matrices `S⁺(0)`, `S⁻(0)` with
`2 S^±(0)` the constant terms above are `[[1, 3], [0, 1]]` and `[[1, 0], [-3, 1]]`. -/
theorem figureEight_stokes_leading_halved (h2 : IsLeftRegular (2 : R))
    {Sp Sm : Matrix (Fin 2) (Fin 2) R}
    (hp : (2 : R) • Sp = (twoStokesPlus R).map constantCoeff)
    (hm : (2 : R) • Sm = (twoStokesMinus R).map constantCoeff) :
    Sp = !![1, 3; 0, 1] ∧ Sm = !![1, 0; -3, 1] := by
  have cancel : ∀ a b : R, 2 * a = 2 * b → a = b := fun a b h => h2 h
  rw [stokesPlus_zero] at hp
  rw [stokesMinus_zero] at hm
  constructor
  · ext i j
    have h := congrFun (congrFun hp i) j
    fin_cases i <;> fin_cases j <;> simp at h <;> simp <;> apply cancel <;>
      rw [h] <;> norm_num
  · ext i j
    have h := congrFun (congrFun hm i) j
    fin_cases i <;> fin_cases j <;> simp at h <;> simp <;> apply cancel <;>
      rw [h] <;> norm_num

/-- **`prop:figure-eight-stokes-leading`.** The constant terms of `W_{-1}` and `2 S^±`, and,
where `2` is not a zero divisor, the halved leading Stokes matrices. -/
theorem figureEight_stokes_leading :
    ((W R).map constantCoeff = !![0, -2; 1, 1]
      ∧ Matrix.det ((W R).map constantCoeff) = 2
      ∧ (twoStokesPlus R).map constantCoeff = !![2, 6; 0, 2]
      ∧ (twoStokesMinus R).map constantCoeff = !![2, 0; -6, 2])
    ∧ (IsLeftRegular (2 : R) → ∀ Sp Sm : Matrix (Fin 2) (Fin 2) R,
        (2 : R) • Sp = (twoStokesPlus R).map constantCoeff →
        (2 : R) • Sm = (twoStokesMinus R).map constantCoeff →
        Sp = !![1, 3; 0, 1] ∧ Sm = !![1, 0; -3, 1]) :=
  ⟨figureEight_stokes_leading_constant_terms R,
    fun h2 _ _ hp hm => figureEight_stokes_leading_halved R h2 hp hm⟩

end QCalculus.FigureEightStokesQSeries
