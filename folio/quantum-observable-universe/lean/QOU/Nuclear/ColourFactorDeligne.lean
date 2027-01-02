import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Basic
import QOU.Core.QStep

/-!
# A colour tensor factor cannot enlarge the ruled Q_β cell

Issue #8833, front 3 (owner 2026-11-21, "1 and 3 simultaneously").
Pre-registration: `computations/probes/qbeta_colour_factor/PREREGISTRATION.md`.

## Setting

The ruled cell is `ε_p(X) = q·tr_{W_p}(X)/[2]³`, `ε_n(X) = q⁻¹·tr_{W_n}(X)/[2]³` on
`X = V³`, `V = σ₀σ₁⁻¹` (`QOU/QBeta/FlavourWeightSplit.lean`). Its strands carry isospin only.

Give each strand colour too: the strand object is `C² ⊠ C^N` in the Deligne product of
`Rep U_q(sl₂)` and `Rep U_q(sl_N)`. The braid then acts by a Kronecker product
`ρ₂(X) ⊗ ρ_N(X)`, and the K-weighted trace of a Kronecker product is the product of the two
traces (`trace_kronecker_mul`). So the colour sector multiplies `ε_p` and `ε_n` by the **same**
factor `F(X)`: the colour quantum trace divided by its normaliser.

## What is proved

* `S0`, `S1` (the 2-dim `(2,1)` representation of `H₃(q)`) satisfy the Hecke and braid
  relations (`hecke_S0`, `hecke_S1`, `braid_S`), and `S1inv` is the inverse of `S1`.
* `chi21_V3`: `χ_(2,1)(V³) = 2 − h⁴[3]`, `h = q − q⁻¹`. The one-dimensional characters give
  `χ_(3)(V³) = χ_(1³)(V³) = 1` (`chiTriv_V3`, `chiSign_V3`).
* `weyl_sum`: `Σ_λ f_λ dim_q S_λ(C^N) = [N]³` on three strands, for symbolic `a = q^N`.
* `colourFactorV3_eq`: the full colour trace on `V³`, normalised by `[N]³`, is
  `1 − h⁴·[N−1][N+1]/[N]²`, and `qn_pm_one`: `[N−1][N+1] = [N]² − 1`.
* `colourFactorV3_lt_one`: for real `1 < q < a` (i.e. rank `N ≥ 2`), the factor is `< 1`.
* `framing_drops`: scaling `σ ↦ c·σ` (the sl_N framing) leaves `V = σ₀σ₁⁻¹` unchanged.
* `singletScalar_V_pow`: on the colour singlet `Λ^N_q`, every `σᵢ` acts by `−q⁻¹c` and
  `σᵢ⁻¹` by its inverse, so every `V^k` acts by `1`.

Scope (b) for this family, invariant named: the factor is `1 − h⁴(1 − 1/[N]²) ≤ 1` (full
trace), `1/[N]³`-weighted or `1` (singlet), so no member reaches the `F ≈ 2.404` the cell
needs. Nothing here is fitted or selected.
-/

set_option linter.unnecessarySeqFocus false

namespace QOU.QBeta.ColourFactorDeligne

open Matrix

section Generic

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-- `Ring.inverse a = b` from `a * b = 1`. -/
private theorem inv_of_mul_eq_one {a b : R} (h : a * b = 1) : ri a = b := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  calc ri a = ri a * (a * b) := by rw [h, mul_one]
    _ = b := by rw [← mul_assoc, Ring.inverse_mul_cancel a ha, one_mul]

/-- `h = q − q⁻¹`. -/
noncomputable def hh (q : R) : R := QStep.stepTwo q (ri q)
/-- `[3] = q² + 1 + q⁻²`. -/
noncomputable def q3 (q : R) : R := q ^ 2 + 1 + ri q ^ 2

/-- `[2] = q + q⁻¹`. -/
noncomputable def q2 (q : R) : R := q + ri q

/-- The 2-dim `(2,1)` representation of `H₃(q)`: generator `σ₀`. -/
noncomputable def S0 (q : R) : Matrix (Fin 2) (Fin 2) R := !![-ri q, 1; 0, q]

/-- The 2-dim `(2,1)` representation of `H₃(q)`: generator `σ₁`. -/
noncomputable def S1 (q : R) : Matrix (Fin 2) (Fin 2) R := !![q, 0; 1, -ri q]

/-- `σ₁⁻¹`, written out. -/
noncomputable def S1inv (q : R) : Matrix (Fin 2) (Fin 2) R := !![ri q, 0; 1, -q]

theorem hecke_S0 (q : R) (hq : IsUnit q) :
    (S0 q - !![q, 0; 0, q]) * (S0 q + !![ri q, 0; 0, ri q]) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S0, Matrix.mul_apply, Fin.sum_univ_two]
  · ring

theorem hecke_S1 (q : R) (hq : IsUnit q) :
    (S1 q - !![q, 0; 0, q]) * (S1 q + !![ri q, 0; 0, ri q]) = 0 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S1, Matrix.mul_apply, Fin.sum_univ_two]
  · ring

theorem braid_S (q : R) (hq : IsUnit q) : S0 q * S1 q * S0 q = S1 q * S0 q * S1 q := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [S0, S1, Matrix.mul_apply, Fin.sum_univ_two]
  · linear_combination ((ri q) + q) * e
  · linear_combination (-1) * e
  · linear_combination (1) * e
  · linear_combination (-(ri q) - q) * e

theorem S1_mul_S1inv (q : R) (hq : IsUnit q) : S1 q * S1inv q = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [S1, S1inv, Matrix.mul_fin_two, Matrix.one_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp
  · linear_combination (1) * e
  · linear_combination (1) * e

/-- `σ₁⁻¹ = σ₁ − h·1` (the Hecke rewrite). -/
theorem S1inv_eq (q : R) : S1inv q = S1 q - !![hh q, 0; 0, hh q] := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [S1inv, S1, hh] <;> ring

/-- The photon vertex `V = σ₀σ₁⁻¹` on the `(2,1)` block. -/
noncomputable def Vmat (q : R) : Matrix (Fin 2) (Fin 2) R := S0 q * S1inv q

/-- `χ_(2,1)(V³) = 2 − h⁴[3]`. -/
theorem chi21_V3 (q : R) (hq : IsUnit q) :
    trace (Vmat q * Vmat q * Vmat q) = 2 - hh q ^ 4 * q3 q := by
  have e := Ring.mul_inverse_cancel q hq
  simp only [Vmat, S0, S1inv, Matrix.mul_fin_two, Matrix.trace_fin_two_of, hh, q3,
    QStep.stepTwo]
  · linear_combination (-4*(ri q)^4 + 7*(ri q)^3*q - 8*(ri q)^2*q^2 + 3*(ri q)^2 + 7*(ri q)*q^3
      + (ri q)*q - 4*q^4 + 3*q^2 + 1) * e

/-- `χ_(3)(V³) = 1`: `σᵢ ↦ q`, so `V ↦ q·q⁻¹`. -/
theorem chiTriv_V3 (q : R) (hq : IsUnit q) : (q * ri q) ^ 3 = 1 := by
  rw [Ring.mul_inverse_cancel q hq, one_pow]

/-- `χ_(1³)(V³) = 1`: `σᵢ ↦ −q⁻¹`, so `V ↦ (−q⁻¹)(−q)`. -/
theorem chiSign_V3 (q : R) (hq : IsUnit q) : ((-ri q) * (-q)) ^ 3 = 1 := by
  rw [neg_mul_neg, Ring.inverse_mul_cancel q hq, one_pow]

/-- `[N + k]` for `k = -2..2`, with `a = q^N` kept symbolic. -/
noncomputable def qN (q a : R) : R := (a - ri a) * ri (q - ri q)
noncomputable def qNp1 (q a : R) : R := (a * q - ri (a * q)) * ri (q - ri q)
noncomputable def qNp2 (q a : R) : R := (a * q ^ 2 - ri (a * q ^ 2)) * ri (q - ri q)
noncomputable def qNm1 (q a : R) : R := (a * ri q - ri (a * ri q)) * ri (q - ri q)
noncomputable def qNm2 (q a : R) : R := (a * ri q ^ 2 - ri (a * ri q ^ 2)) * ri (q - ri q)

/-- Quantum dimension of `S_(3)(C^N)`. -/
noncomputable def dS3 (q a : R) : R := qN q a * qNp1 q a * qNp2 q a * ri (q2 q * q3 q)

/-- Quantum dimension of `S_(2,1)(C^N)`. -/
noncomputable def dS21 (q a : R) : R := qNm1 q a * qN q a * qNp1 q a * ri (q3 q)

/-- Quantum dimension of `Λ³(C^N)`. -/
noncomputable def dL3 (q a : R) : R := qNm2 q a * qNm1 q a * qN q a * ri (q2 q * q3 q)

/-- Standing nondegeneracy hypotheses (over a field: the quantities are nonzero). -/
structure Good (q a : R) : Prop where
  hq : IsUnit q
  ha : IsUnit a
  hq21 : IsUnit (q ^ 2 - 1)
  h2 : IsUnit (q ^ 2 + 1)
  h3 : IsUnit (q ^ 4 + q ^ 2 + 1)
  hN : IsUnit (a ^ 2 - 1)

section Forms
variable (q a : R) (hq : IsUnit q) (ha : IsUnit a) (h1 : IsUnit (q ^ 2 - 1))
include hq h1

private lemma fden : ri (q - ri q) = q * ri (q ^ 2 - 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  apply inv_of_mul_eq_one
  · linear_combination (-(ri (q ^ 2 - 1))) * e + (1) * e1

include ha

private lemma f0 : qN q a = (a ^ 2 - 1) * q * (ri a * ri (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  unfold qN; rw [fden q hq h1]
  · linear_combination (-q*a*(ri (q ^ 2 - 1))) * ea
private lemma fp1 : qNp1 q a = (a ^ 2 * q ^ 2 - 1) * (ri a * ri (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  unfold qNp1; rw [fden q hq h1, Ring.mul_inverse_rev]
  · linear_combination (-(ri a)*(ri (q ^ 2 - 1))) * e + (-q^2*a*(ri (q ^ 2 - 1))) * ea
private lemma fp2 : qNp2 q a = (a ^ 2 * q ^ 4 - 1) * (ri a * ri q * ri (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  unfold qNp2; rw [fden q hq h1, Ring.mul_inverse_rev, ← Ring.inverse_pow]
  · linear_combination (-(ri a)*(ri (q ^ 2 - 1))*((ri q) + q^3*a^2)) * e
      + (-q^3*a*(ri (q ^ 2 - 1))) * ea
private lemma fm1 : qNm1 q a = (a ^ 2 - q ^ 2) * (ri a * ri (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  have hii : ri (ri q) = q := inv_of_mul_eq_one (Ring.inverse_mul_cancel q hq)
  unfold qNm1; rw [fden q hq h1, Ring.mul_inverse_rev, hii]
  · linear_combination (a*(ri (q ^ 2 - 1))) * e + (-a*(ri (q ^ 2 - 1))) * ea
private lemma fm2 : qNm2 q a = (a ^ 2 - q ^ 4) * (ri a * ri q * ri (q ^ 2 - 1)) := by
  have e := Ring.mul_inverse_cancel q hq
  have ea := Ring.mul_inverse_cancel a ha
  have hii : ri (ri q ^ 2) = q ^ 2 := inv_of_mul_eq_one (by
    rw [← mul_pow, Ring.inverse_mul_cancel q hq, one_pow])
  unfold qNm2; rw [fden q hq h1, Ring.mul_inverse_rev, hii]
  · linear_combination ((ri (q ^ 2 - 1))*((ri q)*a + q^3*(ri a))) * e
      + (-(ri q)*a*(ri (q ^ 2 - 1))) * ea

end Forms

private lemma f2 (q : R) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    ri (q2 q) = q * ri (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel _ h2
  apply inv_of_mul_eq_one; unfold q2
  · linear_combination ((ri (q ^ 2 + 1))) * e + (1) * e2
private lemma f3 (q : R) (hq : IsUnit q) (h3 : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    ri (q3 q) = q ^ 2 * ri (q ^ 4 + q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e3 := Ring.mul_inverse_cancel _ h3
  apply inv_of_mul_eq_one; unfold q3
  · linear_combination ((ri (q ^ 4 + q ^ 2 + 1))*((ri q)*q + 1)) * e + (1) * e3

/-- `Σ_λ f_λ dim_q S_λ(C^N) = [N]³` on three strands (`f_(3) = f_(1³) = 1`, `f_(2,1) = 2`). -/
theorem weyl_sum (q a : R) (g : Good q a) :
    dS3 q a + 2 * dS21 q a + dL3 q a = qN q a ^ 3 := by
  unfold dS3 dS21 dL3
  rw [Ring.mul_inverse_rev, f2 q g.hq g.h2, f3 q g.hq g.h3,
    f0 q a g.hq g.ha g.hq21, fp1 q a g.hq g.ha g.hq21, fp2 q a g.hq g.ha g.hq21,
    fm1 q a g.hq g.ha g.hq21, fm2 q a g.hq g.ha g.hq21]
  have e := Ring.mul_inverse_cancel q g.hq
  have ea := Ring.mul_inverse_cancel a g.ha
  have e1 := Ring.mul_inverse_cancel _ g.hq21
  have e2 := Ring.mul_inverse_cancel _ g.h2
  have e3 := Ring.mul_inverse_cancel _ g.h3
  have key : (a ^ 2 * q ^ 2 - 1) * (a ^ 2 * q ^ 4 - 1) + (a ^ 2 - q ^ 4) * (a ^ 2 - q ^ 2) +
      2 * (a ^ 2 - q ^ 2) * (a ^ 2 * q ^ 2 - 1) * (q ^ 2 + 1) =
      (a ^ 2 - 1) ^ 2 * (q ^ 2 + 1) * (q ^ 4 + q ^ 2 + 1) := by ring
  set i1 := ri (q ^ 2 - 1)
  set i2 := ri (q ^ 2 + 1)
  set i3 := ri (q ^ 4 + q ^ 2 + 1)
  set Z := (a ^ 2 - 1) * q ^ 3 * (ri a ^ 3 * i1 ^ 3)
  set A := (a ^ 2 * q ^ 2 - 1) * (a ^ 2 * q ^ 4 - 1)
  set B := (a ^ 2 - q ^ 4) * (a ^ 2 - q ^ 2)
  set Y := (a ^ 2 - q ^ 2) * (a ^ 2 * q ^ 2 - 1)
  linear_combination Z * (A + B) * i2 * i3 * e + Z * i2 * i3 * key +
    Z * ((a ^ 2 - 1) ^ 2 * (q ^ 4 + q ^ 2 + 1) * i3 - 2 * Y * i3) * e2 +
    Z * (a ^ 2 - 1) ^ 2 * e3

/-- `[N−1][N+1] = [N]² − 1`. -/
theorem qn_pm_one (q a : R) (g : Good q a) :
    qNm1 q a * qNp1 q a = qN q a ^ 2 - 1 := by
  rw [f0 q a g.hq g.ha g.hq21, fp1 q a g.hq g.ha g.hq21, fm1 q a g.hq g.ha g.hq21]
  have e := Ring.mul_inverse_cancel q g.hq
  have ea := Ring.mul_inverse_cancel a g.ha
  have e1 := Ring.mul_inverse_cancel _ g.hq21
  · linear_combination (-(ri (q ^ 2 - 1))^2*(q - 1)^2*(q + 1)^2*((ri a)*a + 1)) * ea
      + (-q^2*(ri (q ^ 2 - 1)) + (ri (q ^ 2 - 1)) - 1) * e1

/-- The full colour quantum trace on `V³`, normalised by `[N]³`: the characters of `V³` on
the three blocks weighted by the quantum dimensions of the colour Schur functors. -/
noncomputable def colourFactorV3 (q a : R) : R :=
  (dS3 q a * (q * ri q) ^ 3 + dS21 q a * trace (Vmat q * Vmat q * Vmat q)
    + dL3 q a * ((-ri q) * (-q)) ^ 3) * ri (qN q a ^ 3)

theorem qN_isUnit (q a : R) (g : Good q a) : IsUnit (qN q a) := by
  rw [f0 q a g.hq g.ha g.hq21]
  exact ((g.hN.mul g.hq).mul ((g.ha.ringInverse).mul
    (g.hq21.ringInverse)))

/-- **The colour factor on `V³`**: `1 − h⁴·[N−1][N+1]/[N]²`. -/
theorem colourFactorV3_eq (q a : R) (g : Good q a) :
    colourFactorV3 q a = 1 - hh q ^ 4 * (qNm1 q a * qNp1 q a) * ri (qN q a ^ 2) := by
  have hN := qN_isUnit q a g
  have hw := weyl_sum q a g
  unfold colourFactorV3
  rw [chiTriv_V3 q g.hq, chiSign_V3 q g.hq, chi21_V3 q g.hq]
  have hq3 : q3 q = (q ^ 4 + q ^ 2 + 1) * ri q ^ 2 := by
    have e := Ring.mul_inverse_cancel q g.hq
    unfold q3
    linear_combination (-(q ^ 2 + 1) * (q * ri q + 1)) * e
  have h3 : IsUnit (q3 q) := by
    rw [hq3]; exact g.h3.mul (g.hq.ringInverse.pow 2)
  have hd : dS21 q a * q3 q = qNm1 q a * qN q a * qNp1 q a := by
    unfold dS21
    have e3 := Ring.inverse_mul_cancel _ h3
    linear_combination (qNm1 q a * qN q a * qNp1 q a) * e3
  set N := qN q a with hNdef
  have eN := Ring.mul_inverse_cancel N hN
  simp only [← Ring.inverse_pow]
  have e : dS3 q a + dL3 q a = N ^ 3 - 2 * dS21 q a := by linear_combination hw
  linear_combination (ri N ^ 3) * e - (hh q ^ 4 * ri N ^ 3) * hd +
    (N ^ 2 * ri N ^ 2 + N * ri N + 1 - hh q ^ 4 * (qNm1 q a * qNp1 q a) * ri N ^ 2) * eN

/-- The sl_N framing `σ ↦ c·σ` drops out of `V = σ₀σ₁⁻¹`. -/
theorem framing_drops (q c : R) (hc : IsUnit c) :
    (c • S0 q) * (ri c • S1inv q) = Vmat q := by
  rw [Matrix.smul_mul, Matrix.mul_smul, smul_smul, Ring.mul_inverse_cancel c hc, one_smul]; rfl

/-- On the colour singlet every `σᵢ` acts by the scalar `s = −q⁻¹c`, `σᵢ⁻¹` by `s⁻¹`, so
every power of `V` acts by `1`. -/
theorem singletScalar_V_pow (s : R) (hs : IsUnit s) (k : ℕ) : (s * ri s) ^ k = 1 := by
  rw [Ring.mul_inverse_cancel s hs, one_pow]

/-- Flavour-blindness: the K-weighted trace of a Kronecker product factorises, so the colour
factor multiplies the proton and neutron components alike. -/
theorem trace_kronecker_mul {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m]
    [DecidableEq n] (A : Matrix m m R) (B : Matrix n n R) :
    trace (kroneckerMap (· * ·) A B) = trace A * trace B :=
  Matrix.trace_kronecker A B

end Generic

section Real

/-- `[N] > 1` for real `1 < q < a`. -/
theorem qN_gt_one {q a : ℝ} (hq : 1 < q) (ha : q < a) : 1 < qN q a := by
  have hq0 : 0 < q := by linarith
  unfold qN
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have hden : 0 < q - q⁻¹ := by
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
    linarith
  rw [lt_div_iff₀ hden, one_mul]
  have : a⁻¹ < q⁻¹ := inv_strictAnti₀ hq0 ha
  linarith

/-- **Scope (b)**: for every rank `N ≥ 2` (`a = q^N > q`) and every real `q > 1`, the full
colour factor on `V³` is strictly below 1. -/
theorem colourFactorV3_lt_one {q a : ℝ} (hq : 1 < q) (ha : q < a) :
    colourFactorV3 q a < 1 := by
  have hq0 : 0 < q := by linarith
  have ha0 : 0 < a := by linarith
  have hN := qN_gt_one hq ha
  have hhpos : 0 < hh q := by
    unfold hh QStep.stepTwo; rw [Ring.inverse_eq_inv']
    have : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq; linarith
  have g : Good q a :=
    { hq := hq0.ne'.isUnit, ha := ha0.ne'.isUnit,
      hq21 := (show (0 : ℝ) < q ^ 2 - 1 by nlinarith).ne'.isUnit,
      h2 := (show (0 : ℝ) < q ^ 2 + 1 by positivity).ne'.isUnit,
      h3 := (show (0 : ℝ) < q ^ 4 + q ^ 2 + 1 by positivity).ne'.isUnit,
      hN := (show (0 : ℝ) < a ^ 2 - 1 by nlinarith).ne'.isUnit }
  rw [colourFactorV3_eq q a g, qn_pm_one q a g, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  have hN2 : 0 < qN q a ^ 2 := by positivity
  have : 0 < hh q ^ 4 * (qN q a ^ 2 - 1) / qN q a ^ 2 := by
    apply div_pos _ hN2
    apply mul_pos (by positivity)
    nlinarith
  linarith

end Real

end QOU.QBeta.ColourFactorDeligne
