import HeckeTemperleyLieb.HeckeH3AlgebraInstance
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Logic.Equiv.Fin.Basic
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-!
# Backing for `prop:borromean-h4-categorical-derivation`

Throughout, `q·q⁻¹ = 1`, `h = q − q⁻¹`, `u = [2]_q⁻¹ = (q + q⁻¹)⁻¹`, and
`β_Bor = (σ₁⁻¹σ₂)³`.

1. **R-matrix on `V_{1/2}^{⊗3}`.** With the braided R-matrix
   `Ř = [[q,0,0,0],[0,h,1,0],[0,1,0,0],[0,0,0,q]]`, `σ₁ = Ř ⊗ I`, `σ₂ = I ⊗ Ř`
   (Kronecker products, `8 × 8`) and `σ₁⁻¹ = σ₁ − h` (a genuine inverse),
   `tr_{V^{⊗3}}(β_Bor) = 8 − 6h⁴ − 2h⁶ = 4·1 + 2·(2 − 3h⁴ − h⁶)`.
2. **The `(2,1)` character.** In the seminormal representation of shape
   `(2,1)` (the one of `prop:h3-markov-wenzl-weights`),
   `χ^(2,1)(β_Bor) = 2 − 3h⁴ − h⁶`, the polynomial `2 − 3X⁴ − X⁶` at `X = h`,
   whose `X⁴` coefficient is `−3`. The one-dimensional characters give
   `χ^(3)(β_Bor) = χ^(1³)(β_Bor) = 1`.
3. **Markov trace.** In `H₃(q)` (normal-form algebra `H3A`) at the Jones–TL
   parameter `z = q²u = q³/(q² + 1)`,
   `tr_M(β_Bor) = 1 + u²·(χ^(2,1)(β_Bor) − 2)`, and `(h² + 4)·u² = 1`, so
   `tr_M(β_Bor) = (4 + h² − 3h⁴ − h⁶)/(h² + 4)`.
4. **The `h⁴` coefficient.** If `f` is the power series of
   `(4 + h² − 3h⁴ − h⁶)/(h² + 4)` (i.e. `f·(4 + X²) = 4 + X² − 3X⁴ − X⁶`) and
   `4w = 1`, then `[X⁴] f = (−3)·w`; at `q = 1`, `u² = w` is the `(2,1)` Markov
   weight `1/[2]² = 1/4`.
-/

namespace QOU.MassTheory.Backing.BorromeanH4CategoricalDerivation

open Matrix QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-! ## 1. The R-matrix on `V^{⊗3}` -/

/-- The braided R-matrix of `U_q(sl₂)` on `V_{1/2}^{⊗2}`, basis `↑↑, ↑↓, ↓↑, ↓↓`. -/
def Rc (q qi : R) : Matrix (Fin 4) (Fin 4) R :=
  !![q, 0, 0, 0; 0, q - qi, 1, 0; 0, 1, 0, 0; 0, 0, 0, q]

/-- `σ₁ = Ř ⊗ I` on `V^{⊗3}`. -/
def sig1 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  reindex finProdFinEquiv finProdFinEquiv (kronecker (Rc q qi) (1 : Matrix (Fin 2) (Fin 2) R))

/-- `σ₂ = I ⊗ Ř` on `V^{⊗3}`. -/
def sig2 (q qi : R) : Matrix (Fin 8) (Fin 8) R :=
  reindex finProdFinEquiv finProdFinEquiv (kronecker (1 : Matrix (Fin 2) (Fin 2) R) (Rc q qi))

/-- `σ₁⁻¹ = σ₁ − h` (from the Hecke relation). -/
def sig1inv (q qi : R) : Matrix (Fin 8) (Fin 8) R := sig1 q qi - (q - qi) • 1

theorem sig1_eq (q qi : R) : sig1 q qi = !![q, 0, 0, 0, 0, 0, 0, 0;
      0, q, 0, 0, 0, 0, 0, 0;
      0, 0, q - qi, 0, 1, 0, 0, 0;
      0, 0, 0, q - qi, 0, 1, 0, 0;
      0, 0, 1, 0, 0, 0, 0, 0;
      0, 0, 0, 1, 0, 0, 0, 0;
      0, 0, 0, 0, 0, 0, q, 0;
      0, 0, 0, 0, 0, 0, 0, q] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig1, Rc, kronecker, kroneckerMap_apply, finProdFinEquiv, Fin.divNat, Fin.modNat]

theorem sig2_eq (q qi : R) : sig2 q qi = !![q, 0, 0, 0, 0, 0, 0, 0;
      0, q - qi, 1, 0, 0, 0, 0, 0;
      0, 1, 0, 0, 0, 0, 0, 0;
      0, 0, 0, q, 0, 0, 0, 0;
      0, 0, 0, 0, q, 0, 0, 0;
      0, 0, 0, 0, 0, q - qi, 1, 0;
      0, 0, 0, 0, 0, 1, 0, 0;
      0, 0, 0, 0, 0, 0, 0, q] := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [sig2, Rc, kronecker, kroneckerMap_apply, finProdFinEquiv, Fin.divNat, Fin.modNat]

theorem sig1_mul_sig1inv (q qi : R) (hq : q * qi = 1) : sig1 q qi * sig1inv q qi = 1 := by
  rw [sig1inv, sig1_eq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_eight, Matrix.sub_apply, Matrix.one_apply] <;> grind

/-- `σ₁⁻¹σ₂` on `V^{⊗3}`. -/
theorem borP_eq (q qi : R) (hq : q * qi = 1) : sig1inv q qi * sig2 q qi = !![1, 0, 0, 0, 0, 0, 0, 0;
      0, 1 - qi ^ 2, qi, 0, 0, 0, 0, 0;
      0, 0, 0, 0, q, 0, 0, 0;
      0, 0, 0, 0, 0, q - qi, 1, 0;
      0, 1, 0, 0, 1 - q ^ 2, 0, 0, 0;
      0, 0, 0, q, 0, 2 - qi ^ 2 - q ^ 2, qi - q, 0;
      0, 0, 0, 0, 0, qi, 0, 0;
      0, 0, 0, 0, 0, 0, 0, 1] := by
  rw [sig1inv, sig1_eq, sig2_eq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_eight, Matrix.sub_apply, Matrix.one_apply] <;> grind

theorem borP2_eq (q qi : R) (hq : q * qi = 1) :
    (sig1inv q qi * sig2 q qi) * (sig1inv q qi * sig2 q qi) = !![1, 0, 0, 0, 0, 0, 0, 0;
      0, 1 + qi ^ 4 - 2 * qi ^ 2, qi - qi ^ 3, 0, 1, 0, 0, 0;
      0, q, 0, 0, q - q ^ 3, 0, 0, 0;
      0, 0, 0, -1 + q ^ 2, 0, qi ^ 3 - q ^ 3 - 2 * qi + 3 * q, 2 - qi ^ 2 - q ^ 2, 0;
      0, 2 - qi ^ 2 - q ^ 2, qi, 0, 1 + q ^ 4 - 2 * q ^ 2, 0, 0, 0;
      0, 0, 0, -qi - q ^ 3 + 2 * q, 0, 4 + qi ^ 4 + q ^ 4 - 3 * qi ^ 2 - 3 * q ^ 2,
        q ^ 3 - qi ^ 3 - 2 * q + 3 * qi, 0;
      0, 0, 0, 1, 0, -q - qi ^ 3 + 2 * qi, -1 + qi ^ 2, 0;
      0, 0, 0, 0, 0, 0, 0, 1] := by
  rw [borP_eq q qi hq]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_eight] <;> grind

/-- **R-matrix trace**: `tr_{V^{⊗3}}((σ₁⁻¹σ₂)³) = 8 − 6h⁴ − 2h⁶`. -/
theorem trace_borromean_V3 (q qi : R) (hq : q * qi = 1) :
    trace ((sig1inv q qi * sig2 q qi) * (sig1inv q qi * sig2 q qi) * (sig1inv q qi * sig2 q qi))
      = 8 - 6 * (q - qi) ^ 4 - 2 * (q - qi) ^ 6 := by
  rw [borP2_eq q qi hq, borP_eq q qi hq]
  simp [Matrix.trace, Fin.sum_univ_eight]
  grind

/-! ## 2. The `(2,1)` character of `β_Bor` -/

/-- `σ₁` in the `(2,1)` seminormal representation. -/
def S0 (q qi : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 0, -qi]

/-- `σ₂` in the `(2,1)` seminormal representation; `u = [2]⁻¹`. -/
def S1 (q qi u : R) : Matrix (Fin 2) (Fin 2) R := !![-qi ^ 2 * u, 1; 1 - u ^ 2, q ^ 2 * u]

/-- `σ₁⁻¹ = σ₁ − h` in the `(2,1)` representation. -/
def S0inv (q qi : R) : Matrix (Fin 2) (Fin 2) R := S0 q qi - (q - qi) • 1

/-- The `(2,1)` character of the Borromean braid. -/
theorem chi21_borromean (q qi u : R) (hq : q * qi = 1) (hu : (q + qi) * u = 1) :
    S0 q qi * S0inv q qi = 1 ∧
    trace ((S0inv q qi * S1 q qi u) * (S0inv q qi * S1 q qi u) * (S0inv q qi * S1 q qi u))
      = (2 - 3 * Polynomial.X ^ 4 - Polynomial.X ^ 6 : Polynomial R).eval (q - qi) := by
  constructor
  · ext i j
    fin_cases i <;> fin_cases j <;>
      simp [S0, S0inv, Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] <;> grind
  · simp [S0inv, S0, S1, Matrix.trace_fin_two, Matrix.mul_apply, Fin.sum_univ_two,
      Matrix.one_apply]
    grind

/-! ## 3. The Markov trace of `β_Bor` in `H₃(q)` -/

/-- `σ₁` in `H₃(q)`. -/
def s0 (h : R) : H3A R h := ⟨![0, 1, 0, 0, 0, 0]⟩
/-- `σ₂` in `H₃(q)`. -/
def s1 (h : R) : H3A R h := ⟨![0, 0, 1, 0, 0, 0]⟩
/-- `σ₁⁻¹ = σ₁ − h` in `H₃(q)`. -/
def s0inv (h : R) : H3A R h := ⟨![-h, 1, 0, 0, 0, 0]⟩

theorem s0_mul_s0inv (h : R) : s0 h * s0inv h = 1 := by
  ext i; fin_cases i <;> simp [s0, s0inv, mulNF, mulσ₀, mulσ₁, unitNF]

/-- `σ₁⁻¹σ₂` in `H₃(q)`. -/
def borA (h : R) : H3A R h := s0inv h * s1 h

theorem borA_eq (h : R) : borA h = ⟨![0, 0, -h, 0, 1, 0]⟩ := by
  ext i; fin_cases i <;> simp [borA, s0inv, s1, mulNF, mulσ₀, mulσ₁]

theorem borA3_eq (h : R) : borA h * borA h * borA h =
    ⟨![1 - h ^ 4, h ^ 3, -h ^ 5 - h ^ 3, -h ^ 2, h ^ 4 + h ^ 2, 0]⟩ := by
  have h2 : borA h * borA h = ⟨![h ^ 2, -h, h ^ 3, 1, -h ^ 2, 0]⟩ := by
    rw [borA_eq]; ext i; fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring
  rw [h2, borA_eq]; ext i; fin_cases i <;> simp [mulNF, mulσ₀, mulσ₁] <;> ring

/-! ## 4. The `h⁴` coefficient of the closed form -/

theorem coeff_four_closed_form (f : PowerSeries R) (w : R) (hw : 4 * w = 1)
    (hf : f * (PowerSeries.C (4 : R) + PowerSeries.X ^ 2)
      = PowerSeries.C (4 : R) + PowerSeries.X ^ 2 - PowerSeries.C (3 : R) * PowerSeries.X ^ 4
        - PowerSeries.X ^ 6) :
    PowerSeries.coeff 4 f = -3 * w := by
  open PowerSeries in
  have key : ∀ n, coeff n (f * (C (4 : R) + X ^ 2))
      = 4 * coeff n f + (if 2 ≤ n then coeff (n - 2) f else 0) := by
    intro n
    rw [mul_add, map_add, mul_comm f (C _), coeff_C_mul, coeff_mul_X_pow']
  open PowerSeries in
  have e : ∀ n, 4 * coeff n f + (if 2 ≤ n then coeff (n - 2) f else 0)
      = coeff n (C (4 : R) + X ^ 2 - C (3 : R) * X ^ 4 - X ^ 6 : PowerSeries R) := by
    intro n; rw [← key, hf]
  have e0 := e 0
  have e2 := e 2
  have e4 := e 4
  simp [PowerSeries.coeff_X_pow, PowerSeries.coeff_C_mul] at e0 e2 e4
  have hc0 : PowerSeries.constantCoeff f = 1 := by
    linear_combination w * e0 - (PowerSeries.constantCoeff f - 1) * hw
  have hc2 : PowerSeries.coeff 2 f = 0 := by
    linear_combination w * e2 - PowerSeries.coeff 2 f * hw - w * hc0
  linear_combination w * e4 - PowerSeries.coeff 4 f * hw - w * hc2

/-! ## The proposition -/

/-- **`prop:borromean-h4-categorical-derivation`.** For `β_Bor = (σ₁⁻¹σ₂)³`:
(1) the R-matrix trace on `V_{1/2}^{⊗3}` is `4·1 + 2·(2 − 3h⁴ − h⁶)`;
(2) `χ^(2,1)(β_Bor) = 2 − 3h⁴ − h⁶` (seminormal representation), whose `h⁴`
coefficient is `−3`;
(3) the Markov trace at `z = q²/[2]` is `1 + [2]⁻²·(χ^(2,1)(β_Bor) − 2)` with
`(h² + 4)·[2]⁻² = 1`, i.e. `(4 + h² − 3h⁴ − h⁶)/(h² + 4)`;
(4) the `h⁴` coefficient of that closed form is `(−3)·(1/4)`, and `1/4` is
`[2]⁻²` at `q = 1`. -/
-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/borromean-h4-categorical-derivation.md
theorem borromean_h4_categorical_derivation (q qi u : R) (hq : q * qi = 1)
    (hu : (q + qi) * u = 1) :
    trace ((sig1inv q qi * sig2 q qi) * (sig1inv q qi * sig2 q qi) * (sig1inv q qi * sig2 q qi))
      = 4 * 1 + 2 * (2 - 3 * (q - qi) ^ 4 - (q - qi) ^ 6) ∧
    trace ((S0inv q qi * S1 q qi u) * (S0inv q qi * S1 q qi u) * (S0inv q qi * S1 q qi u))
      = (2 - 3 * Polynomial.X ^ 4 - Polynomial.X ^ 6 : Polynomial R).eval (q - qi) ∧
    (2 - 3 * Polynomial.X ^ 4 - Polynomial.X ^ 6 : Polynomial R).coeff 4 = -3 ∧
    H3A.trace (q ^ 2 * u) (borA (q - qi) * borA (q - qi) * borA (q - qi))
      = 1 + u ^ 2 * ((2 - 3 * Polynomial.X ^ 4 - Polynomial.X ^ 6 : Polynomial R).eval (q - qi)
          - 2) ∧
    ((q - qi) ^ 2 + 4) * u ^ 2 = 1 ∧
    (∀ f : PowerSeries R, ∀ w : R, 4 * w = 1 →
      f * (PowerSeries.C (4 : R) + PowerSeries.X ^ 2)
        = PowerSeries.C (4 : R) + PowerSeries.X ^ 2 - PowerSeries.C (3 : R) * PowerSeries.X ^ 4
          - PowerSeries.X ^ 6 →
      PowerSeries.coeff 4 f
        = (2 - 3 * Polynomial.X ^ 4 - Polynomial.X ^ 6 : Polynomial R).coeff 4 * w) ∧
    (q = 1 → qi = 1 → 4 * u ^ 2 = 1) := by
  have hcoeff : (2 - 3 * Polynomial.X ^ 4 - Polynomial.X ^ 6 : Polynomial R).coeff 4 = -3 := by
    simp [Polynomial.coeff_X_pow]
  refine ⟨?_, (chi21_borromean q qi u hq hu).2, hcoeff, ?_, by grind, ?_, ?_⟩
  · rw [trace_borromean_V3 q qi hq]; ring
  · rw [borA3_eq]
    simp [H3A.trace, trM, TRM, Fin.sum_univ_six]
    grind
  · intro f w hw hf
    rw [hcoeff]
    exact coeff_four_closed_form f w hw hf
  · intro h1 h1'
    subst h1 h1'
    grind

end QOU.MassTheory.Backing.BorromeanH4CategoricalDerivation
