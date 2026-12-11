import Mathlib.Tactic

/-!
# QOU.Core.C1SeriesCoeffs — the C1 series coefficient recursions over a commutative ring

The coefficient recursions of the two local solutions of the ramified C1 `q`-difference
operator, restated over a commutative ring `R` (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e; milestone `qou-tnz0`). Division is `Ring.inverse`, which
is `x⁻¹` over a field (`Ring.inverse_eq_inv'`); a statement that cancels a denominator takes it
as a unit. The convergence of the series, and the analytic operator brackets, stay in
`QOU.Transcendental.Nuclear.C1SeriesConvergence` and `…C1ConnectionAnalyticDischarge`.

* `0`-side: `g₀ = 1`, `g₁ = 0`, `g_{k+2} = t²p^{2(k+2)}/D_{k+2} · g_k` with
  `D_k = t²p^{2k} + (q − 1)tpᵏ + (q − 1)`. The odd coefficients vanish
  (`zeroSideCoeff_two_mul_add_one`), and at `q = p²` with `D_{k+2}` a unit the recursion is the
  coefficient bracket `zeroCoeffAt = 0` (`zeroSideCoeff_zeroCoeffAt_eq_zero`).
* `∞`-side: `h₀ = 1` and a two-term recursion with denominator
  `infSideDen = T²p³p^{−2k} + (1 − p²)`. The deck symmetry is `h_k(−T) = (−1)ᵏ h_k(T)`
  (`infSideCoeff_neg_T`), and with `infSideDen` a unit the recursion is the bracket
  `infCoeffAt = 0` (`infSideCoeff_infCoeffAt_eq_zero`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.QBeta.C1Series

variable {R : Type*} [CommRing R]

/-! ## The `0`-side recursion -/

/-- The `0`-side recursion's ratio, `t²p^{2k} / (t²p^{2k} + (q−1)tp^k + (q−1))`. -/
noncomputable def zeroSideRatio (p q t : R) (k : ℕ) : R :=
  t ^ 2 * p ^ (2 * k) * Ring.inverse (t ^ 2 * p ^ (2 * k) + (q - 1) * t * p ^ k + (q - 1))

/-- `0`-side coefficients: `g₀ = 1`, `g₁ = 0`, `g_{k+2} = ratio(k+2)·g_k`. -/
noncomputable def zeroSideCoeff (p q t : R) : ℕ → R
  | 0 => 1
  | 1 => 0
  | (k + 2) => zeroSideRatio p q t (k + 2) * zeroSideCoeff p q t k

/-- Odd coefficients of the `0`-side recursion vanish identically (`g_{2m+1} = 0`). -/
theorem zeroSideCoeff_two_mul_add_one (p q t : R) (m : ℕ) :
    zeroSideCoeff p q t (2 * m + 1) = 0 := by
  induction m with
  | zero => rfl
  | succ n ih =>
    have hstep : 2 * (n + 1) + 1 = (2 * n + 1) + 2 := by omega
    rw [hstep, zeroSideCoeff, ih, mul_zero]

/-- The `0`-side coefficient bracket at index `k`. -/
def zeroCoeffAt (p t : R) (g : ℕ → R) (k : ℕ) : R :=
  t ^ 2 * p ^ (2 * (k + 2)) * g k
    - t ^ 2 * p ^ (2 * (k + 2)) * g (k + 2)
    - (p ^ 2 - 1) * t * p ^ (k + 2) * g (k + 2)
    - (p ^ 2 - 1) * g (k + 2)

theorem zeroCoeffAt_eq_zero_iff (p t : R) (g : ℕ → R) (k : ℕ) :
    zeroCoeffAt p t g k = 0
      ↔ (t ^ 2 * p ^ (2 * (k + 2)) + (p ^ 2 - 1) * t * p ^ (k + 2) + (p ^ 2 - 1))
            * g (k + 2)
          = t ^ 2 * p ^ (2 * (k + 2)) * g k := by
  rw [zeroCoeffAt, ← sub_eq_zero]
  constructor <;> intro h1 <;> linear_combination -h1

/-- **The `0`-side recursion solves its coefficient bracket** at `q = p²`, whenever the
recursion denominator `D_{k+2}` is a unit. -/
theorem zeroSideCoeff_zeroCoeffAt_eq_zero (p q t : R) (hqp : q = p ^ 2) (k : ℕ)
    (hden : IsUnit (t ^ 2 * p ^ (2 * (k + 2)) + (q - 1) * t * p ^ (k + 2) + (q - 1))) :
    zeroCoeffAt p t (zeroSideCoeff p q t) k = 0 := by
  subst hqp
  rw [zeroCoeffAt_eq_zero_iff]
  have hc := Ring.mul_inverse_cancel _ hden
  show _ * (zeroSideRatio p (p ^ 2) t (k + 2) * zeroSideCoeff p (p ^ 2) t k) = _
  unfold zeroSideRatio
  linear_combination (t ^ 2 * p ^ (2 * (k + 2)) * zeroSideCoeff p (p ^ 2) t k) * hc

/-! ## The `∞`-side recursion -/

/-- Denominator of the `∞`-side recursion, `T²p³(1/p)^{2k} + (1−p²)`. -/
noncomputable def infSideDen (p T : R) (k : ℕ) : R :=
  T ^ 2 * p ^ 3 * (Ring.inverse p) ^ (2 * k) + (1 - p ^ 2)

/-- `∞`-side coefficients: `h₀ = 1` and the two-term recursion of
`computations/qbeta/c3_w2_c1_pole_divisor.py`. -/
noncomputable def infSideCoeff (p T : R) : ℕ → R
  | 0 => 1
  | 1 => -T * (1 - p ^ 2) * Ring.inverse (infSideDen p T 1)
  | (k + 2) => (-T * (1 - p ^ 2) * (Ring.inverse p) ^ (k + 1) * infSideCoeff p T (k + 1)
                + T ^ 2 * Ring.inverse p * (Ring.inverse p) ^ (2 * k) * infSideCoeff p T k) *
                Ring.inverse (infSideDen p T (k + 2))

/-- Deck sign alternation `h_k(−T) = (−1)ᵏ h_k(T)` of the `∞`-side coefficients. -/
theorem infSideCoeff_neg_T (p T : R) (k : ℕ) :
    infSideCoeff p (-T) k = (-1 : R) ^ k * infSideCoeff p T k := by
  have hden : ∀ n : ℕ, infSideDen p (-T) n = infSideDen p T n := by
    intro n; simp [infSideDen]
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => simp [infSideCoeff]
    | 1 =>
      simp only [infSideCoeff, hden, pow_one]
      ring
    | n + 2 =>
      have ih1 := ih (n + 1) (by omega)
      have ih0 := ih n (by omega)
      simp only [infSideCoeff, hden, ih1, ih0]
      rw [pow_add (-1 : R) n 2, pow_add (-1 : R) n 1]
      ring

/-- The `∞`-side coefficient bracket at index `k`. -/
noncomputable def infCoeffAt (p T : R) (h : ℕ → R) (k : ℕ) : R :=
  T ^ 2 * p ^ 3 * (Ring.inverse p) ^ (2 * (k + 2)) * h (k + 2)
    - T ^ 2 * Ring.inverse p * (Ring.inverse p) ^ (2 * k) * h k
    - (p ^ 2 - 1) * T * (Ring.inverse p) ^ (k + 1) * h (k + 1)
    - (p ^ 2 - 1) * h (k + 2)

theorem infCoeffAt_eq_zero_iff (p T : R) (h : ℕ → R) (k : ℕ) :
    infCoeffAt p T h k = 0
      ↔ (T ^ 2 * p ^ 3 * (Ring.inverse p) ^ (2 * (k + 2)) - (p ^ 2 - 1)) * h (k + 2)
          = (p ^ 2 - 1) * T * (Ring.inverse p) ^ (k + 1) * h (k + 1)
            + T ^ 2 * Ring.inverse p * (Ring.inverse p) ^ (2 * k) * h k := by
  rw [infCoeffAt, ← sub_eq_zero]
  constructor <;> intro h1 <;> linear_combination h1

/-- **The `∞`-side recursion solves its coefficient bracket** whenever the recursion
denominator `infSideDen p T (k + 2)` is a unit. -/
theorem infSideCoeff_infCoeffAt_eq_zero (p T : R) (k : ℕ)
    (hden : IsUnit (infSideDen p T (k + 2))) :
    infCoeffAt p T (infSideCoeff p T) k = 0 := by
  rw [infCoeffAt_eq_zero_iff]
  have hd : T ^ 2 * p ^ 3 * (Ring.inverse p) ^ (2 * (k + 2)) - (p ^ 2 - 1) =
      infSideDen p T (k + 2) := by
    unfold infSideDen; ring
  rw [hd]
  have hc := Ring.mul_inverse_cancel _ hden
  show infSideDen p T (k + 2) *
      ((-T * (1 - p ^ 2) * (Ring.inverse p) ^ (k + 1) * infSideCoeff p T (k + 1)
        + T ^ 2 * Ring.inverse p * (Ring.inverse p) ^ (2 * k) * infSideCoeff p T k) *
        Ring.inverse (infSideDen p T (k + 2))) = _
  linear_combination (-T * (1 - p ^ 2) * (Ring.inverse p) ^ (k + 1) * infSideCoeff p T (k + 1)
        + T ^ 2 * Ring.inverse p * (Ring.inverse p) ^ (2 * k) * infSideCoeff p T k) * hc

end QOU.QBeta.C1Series
