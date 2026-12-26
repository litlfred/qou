import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

/-!
# The Hecke crossing as a stochastic tick (route B* for `ν_q`, bean `qou-jvlg`)

Audit: `docs/audits/2026-11-30-qns-nu-q-route-b-star.md`.
Exact companion: `computations/qns_nu_q_route_b_star_probe.py` (checks K1–K11).

Corpus convention: `σ² = (q − q⁻¹)σ + 1`. On a two-site exclusion bond, the
stochastic normalisation `T = σ/q` hops right with probability `1` and left with
probability `q⁻²` (Alcaraz–Rittenberg realisation; record only, not read).

This file proves the pure algebra:

* `sigma1_braid_one`, `sigma1_braid_two`: `σ₁σ₂σ₁ = σ₂σ₁σ₂` for `σ = q·T` in the
  one-particle and two-particle sectors of three sites (the zero- and
  three-particle sectors are scalar `q`).
* `bond_quadratic`: the bond block of `σ = q·T` satisfies the corpus quadratic
  relation.
* `bond_det_neg`: the bond block of `T` has determinant `−q⁻² < 0`. A `2×2`
  stochastic matrix with negative determinant is not `exp(tG)` of any generator
  (Kingman 1962; not formalised here), so `T` is an intrinsically discrete tick.
* `gap_bgk_R2`, `gap_poisson_R1`: the transport numbers `tanh(ln q)/2` and
  `1/(q²+1)` differ from the targets `ℏ_q/2` and `1/(2q)` by
  `±(q−1)²/(2q(q²+1))`, which is non-zero for `q ≠ 1`.

Nothing here selects `ν_q = ℏ_q/2`; the gaps are reported as found (anti-fit).

Base ring (§7c): the braid, quadratic and determinant identities hold over any
field `K`; only the sign statements need an ordered field. No `ℝ`.
-/

namespace QOU.FluidDynamics.HeckeStochasticTick

open Matrix

variable {K : Type*} [Field K] {q : K}

/-- `σ₁ = q·T₁` on the one-particle sector of three sites (basis: particle at
site 1, 2, 3; column = from, row = to). -/
noncomputable def s1one (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![0, q⁻¹, 0; q, q - q⁻¹, 0; 0, 0, q]

/-- `σ₂ = q·T₂` on the one-particle sector. -/
noncomputable def s2one (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![q, 0, 0; 0, 0, q⁻¹; 0, q, q - q⁻¹]

/-- `σ₁` on the two-particle sector (basis: hole at site 1, 2, 3). -/
noncomputable def s1two (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![q - q⁻¹, q, 0; q⁻¹, 0, 0; 0, 0, q]

/-- `σ₂` on the two-particle sector. -/
noncomputable def s2two (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![q, 0, 0; 0, q - q⁻¹, q; 0, q⁻¹, 0]

theorem sigma1_braid_one (hq : q ≠ 0) :
    s1one q * s2one q * s1one q = s2one q * s1one q * s2one q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1one, s2one, Matrix.mul_apply, Fin.sum_univ_succ] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> ring1

theorem sigma1_braid_two (hq : q ≠ 0) :
    s1two q * s2two q * s1two q = s2two q * s1two q * s2two q := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [s1two, s2two, Matrix.mul_apply, Fin.sum_univ_succ] <;> (try simp only [div_eq_mul_inv, mul_inv, ← inv_pow])
      <;> ring1

/-- The stochastic bond block `T` (basis `10`, `01`; column = from). -/
noncomputable def bondT (q : K) : Matrix (Fin 2) (Fin 2) K :=
  !![0, q⁻¹ ^ 2; 1, 1 - q⁻¹ ^ 2]

theorem bondT_col_sums (q : K) :
    (bondT q 0 0 + bondT q 1 0 = 1) ∧ (bondT q 0 1 + bondT q 1 1 = 1) := by
  simp [bondT]

/-- `σ = q·T` on the bond block satisfies `σ² = (q − q⁻¹)σ + 1`. -/
theorem bond_quadratic (hq : q ≠ 0) :
    (q • bondT q) * (q • bondT q) = (q - q⁻¹) • (q • bondT q) + 1 := by
  have e1 : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  have e2 : q ^ 2 * (q ^ 2)⁻¹ = 1 := mul_inv_cancel₀ (pow_ne_zero 2 hq)
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [bondT, Matrix.mul_apply, Fin.sum_univ_succ]
  · linear_combination e2
  · linear_combination (q ^ 2)⁻¹ * e1 - (q ^ 2)⁻¹ * e2
  · left; linear_combination (-q⁻¹) * e2 + q * (q ^ 2)⁻¹ * e1
  · linear_combination (1 - (q ^ 2)⁻¹) * e1 + (q ^ 2)⁻¹ * e2

theorem bond_det (q : K) : (bondT q).det = -(q⁻¹ ^ 2) := by
  simp [bondT, Matrix.det_fin_two]

section Ordered

variable [LinearOrder K] [IsStrictOrderedRing K]

theorem bond_det_neg (hq : q ≠ 0) : (bondT q).det < 0 := by
  rw [bond_det q]
  have : 0 < q⁻¹ ^ 2 := by positivity
  linarith

/-- R2 under the lattice-BGK reading: relaxation factor `λ = −q⁻²`,
`1/(1−λ) − ½ = (q²−1)/(2(q²+1))`. -/
theorem bgk_R2 (hq : q ≠ 0) :
    1 / (1 - (-(q⁻¹ ^ 2))) - 1 / 2 = (q ^ 2 - 1) / (2 * (q ^ 2 + 1)) := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  have e : (1 : K) - -(q⁻¹ ^ 2) = (q ^ 2 + 1) / q ^ 2 := by
    rw [eq_div_iff (pow_ne_zero 2 hq)]; linear_combination (q * q⁻¹ + 1) * mul_inv_cancel₀ hq
  rw [e, one_div_div, div_sub_div _ _ h1 h2,
    div_eq_div_iff (mul_ne_zero h1 h2) (mul_ne_zero h2 h1)]
  ring

/-- Gap of the R2/BGK transport number to `ℏ_q/2 = (q−1)/(2q)`. -/
theorem gap_bgk_R2 (hq : q ≠ 0) :
    (q ^ 2 - 1) / (2 * (q ^ 2 + 1)) - (q - 1) / (2 * q)
      = (q - 1) ^ 2 / (2 * q * (q ^ 2 + 1)) := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  rw [div_sub_div _ _ (mul_ne_zero h2 h1) (mul_ne_zero h2 hq),
    div_eq_div_iff (mul_ne_zero (mul_ne_zero h2 h1) (mul_ne_zero h2 hq))
      (mul_ne_zero (mul_ne_zero h2 hq) h1)]
  ring

/-- Gap of the R1/Poisson transport number `1/(q²+1)` to `1/(2q)`. -/
theorem gap_poisson_R1 (hq : q ≠ 0) :
    1 / (q ^ 2 + 1) - 1 / (2 * q) = -((q - 1) ^ 2 / (2 * q * (q ^ 2 + 1))) := by
  have h1 : q ^ 2 + 1 ≠ 0 := by positivity
  have h2 : (2 : K) ≠ 0 := two_ne_zero
  rw [neg_div', div_sub_div _ _ h1 (mul_ne_zero h2 hq),
    div_eq_div_iff (mul_ne_zero h1 (mul_ne_zero h2 hq)) (mul_ne_zero (mul_ne_zero h2 hq) h1)]
  ring

/-- The gap is non-zero away from the classical point. -/
theorem gap_ne_zero (hq : 0 < q) (h1 : q ≠ 1) :
    (q - 1) ^ 2 / (2 * q * (q ^ 2 + 1)) ≠ 0 := by
  have hn : (q - 1) ^ 2 ≠ 0 := pow_ne_zero 2 (sub_ne_zero.mpr h1)
  have hd : 2 * q * (q ^ 2 + 1) ≠ 0 := by positivity
  exact div_ne_zero hn hd

end Ordered

end QOU.FluidDynamics.HeckeStochasticTick
