/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

/-!
# Plancherel Normalisation of `F_Bor`, Hyperbolic Volume Scaling, Berezinian Cross-Terms, and the `m_e` Scale Floor

This module provides the exact algebraic and structural theorems for five tasks under
the `qou-2002` calibration and anchor-hygiene epic:

1. **Bean `qou-24w9` (`q`-Schur vs Wenzl/Markov Plancherel Normalisation of `F_Bor`)**:
   - Proves that the `[3]_q! / q³` factor in `F_Bor` is identically the inverse
     `q`-Schur Plancherel weight `(y_{(3)}^Schur(q))⁻¹` of the trivial partition `(3)`
     whose content sum is `c((3)) = 0 + 1 + 2 = 3` (`qschur_trivial_inv_eq_fbor_normaliser`).
   - Proves the bar-conjugate duality `y_{(1,1,1)}^Schur(q) = y_{(3)}^Schur(q⁻¹)` and
     `(y_{(1,1,1)}^Schur(q))⁻¹ = q⁶ · (y_{(3)}^Schur(q))⁻¹` (`qschur_bar_conjugate_duality`).
   - Proves that the convention-D Wenzl/Markov weights on `H₃(q)` (`z = q³/(q²+1)`)
     satisfy exact trace normalisation `1 · y_{(3)}^Wenzl + 2 · y_{(2,1)}^Wenzl + 1 · y_{(1,1,1)}^Wenzl = 1`
     (`wenzl_weights_trace_normalised`), that the standard block inverse weight is identically
     the Temperley–Lieb loop factor `(y_{(2,1)}^Wenzl(q))⁻¹ = (q + q⁻¹)² = [2]_q²`
     (`wenzl_standard_block_inv_eq_two_bracket_sq`), and that the Wenzl weights combined with
     the Phase-1c character `χ^{(2,1)}(β_Bor, q)` algebraically reconstruct the Lean-proved
     Borromean Markov trace `tr_M(β_Bor, q) = (4 + h² - 3h⁴ - h⁶)/(h² + 4)`
     (`wenzl_reconstructs_borromean_trM`).
   - Proves the combined `m_μ · F_Bor` bar-asymmetry identity relating `ℏ_q = (q - 1)/q`
     and `ℏ_sym² = q - 2 + q⁻¹` (`net_bar_asymmetry_mmu_fbor`).

2. **Bean `qou-r0dn` (Per-Knot Hyperbolic Volume Scaling & `Vol(6₂)` vs `2·Vol(4₁)`)**:
   - Proves that in the per-knot mass law `m(K) = m_e · (Vol(K)/ℏ_q²) · tr_M(K)`, the ratio
     of predictions at two volume assignments with fixed `(m_e, ℏ_q, tr_M)` equals the pure
     volume ratio `V₁ / V₂`, and the relative error from substituting `2·Vol(4₁)` for `Vol(6₂)`
     is `(2·Vol(4₁) - Vol(6₂)) / Vol(6₂)` independent of `(m_e, ℏ_q, tr_M)`.

3. **Bean `qou-hgm6` (Algebraic Identities for `saddle_offset`, `a3_magnitude_berezinian`, `rho_binding_constancy`)**:
   - Proves that `q_quad = (-9 + √193)/56` is the exact root of the `5₂` Stokes quadratic
     balance `1 - 9q - 28q² = 0` (`saddleQuadPoly_at_qQuadRoot`) and lies strictly in
     `(87/1000, 88/1000)` (`qQuadRoot_bounds`).
   - Proves that the super-Berezinian even-face multiplicative lift `(A - B D⁻¹ C)/A` equals
     `1` at zero mixing (`B = 0`) and equals any target `r*` at the unique fit witness
     `B* = A(1 - r*)D C⁻¹` (`berezinianEvenLift_fit_and_residual`).
   - Proves that under a universal Path-3 calibration `B_K = α_M · |tr_M(K)|`, the scale-free
     ratio `B_K / |tr_M(K)|` is constant across atoms and the `T`/`³He` mirror mismatch
     vanishes (`rho_binding_mirror_mismatch_zero_of_universal`).

4. **Bean `qou-cuur` (Algebraic Purity & Lower Bound of `linking_weight_family_a`)**:
   - Proves that `λ_A(q) = 5/2 + (3/4)(q - 2 + q⁻¹)` is bar-symmetric (`λ_A(q⁻¹) = λ_A(q)`),
     has classical limit `λ_A(1) = 5/2`, satisfies `λ_A(q) - 5/2 = 3(q - 1)²/(4q)`, and
     therefore obeys `λ_A(q) > 5/2 > 2461/1000` for every `q > 0` with `(q - 1)² > 0`
     (`linkingWeightFamilyA_properties`), ruling out any equality with the
     CODATA-inverted proton target `≈ 2.461`.

5. **Bean `qou-zufe` (CODATA `m_e` Relative Uncertainty Floor & Ratio Cancellation)**:
   - Proves that the first-order relative variance of `M = m_e · R` is bounded below by the
     CODATA electron-mass relative variance `σ_rel(m_e)²` (`relVarProduct_ge_me_floor`),
     while `m_e` cancels identically in any dimensionless mass ratio `(m_e R₁)/(m_e R₂) = R₁/R₂`
     (`dimensionless_mass_ratio_cancels_me`).
-/

namespace QOU.MassTheory.PlancherelNormalisationAndScaleBounds

section AlgebraicIdentities

variable {K : Type*} [CommRing K]

local notation "ri" => Ring.inverse

private theorem ri_mul {a b : K} (ha : IsUnit a) (hb : IsUnit b) :
    ri (a * b) = ri a * ri b := by
  obtain ⟨u, rfl⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  rw [← Units.val_mul, Ring.inverse_unit, Ring.inverse_unit, Ring.inverse_unit, mul_inv_rev,
    Units.val_mul, mul_comm]

private theorem ri_ri {a : K} (ha : IsUnit a) : ri (ri a) = a := by
  obtain ⟨u, rfl⟩ := ha
  rw [Ring.inverse_unit, Ring.inverse_unit, inv_inv]

private theorem ri_pow {a : K} (ha : IsUnit a) (n : ℕ) : ri (a ^ n) = ri a ^ n := by
  obtain ⟨u, rfl⟩ := ha
  rw [← Units.val_pow_eq_pow_val, Ring.inverse_unit, Ring.inverse_unit, ← inv_pow,
    Units.val_pow_eq_pow_val]

/-! ### 1. Bean `qou-24w9`: `q`-Schur vs Wenzl/Markov Plancherel Normalisation -/

/-- Balanced `[3]_q!^bal = (q + q⁻¹)(q² + 1 + q⁻²)`. -/
noncomputable def qFactThreeBalanced (q : K) : K := (q + ri q) * (q ^ 2 + 1 + ri q ^ 2)

/-- `q`-Schur Plancherel weight for `λ = (3)`, content sum `c((3)) = 0 + 1 + 2 = 3`. -/
noncomputable def ySchur3 (q : K) : K := q ^ 3 * ri (qFactThreeBalanced q)

/-- `q`-Schur Plancherel weight for `λ = (2,1)`, content sum `c((2,1)) = 0 + 1 - 1 = 0`. -/
noncomputable def ySchur21 (q : K) : K := ri (qFactThreeBalanced q)

/-- `q`-Schur Plancherel weight for `λ = (1,1,1)`, content sum `c((1,1,1)) = 0 - 1 - 2 = -3`. -/
noncomputable def ySchur111 (q : K) : K := ri (q ^ 3) * ri (qFactThreeBalanced q)

/-- **The `F_Bor` normaliser `[3]_q!^bal / q³` is identically `(y_{(3)}^Schur(q))⁻¹`
and expands to `(1 + 2q² + 2q⁴ + q⁶) / q⁶`.** -/
theorem qschur_trivial_inv_eq_fbor_normaliser (q : K) (hq : IsUnit q)
    (hF : IsUnit (qFactThreeBalanced q)) :
    ri (ySchur3 q) = qFactThreeBalanced q * ri (q ^ 3) ∧
      ri (ySchur3 q) = (1 + 2 * q ^ 2 + 2 * q ^ 4 + q ^ 6) * ri (q ^ 6) := by
  have h1 : ri (ySchur3 q) = qFactThreeBalanced q * ri (q ^ 3) := by
    unfold ySchur3
    rw [ri_mul (hq.pow 3) hF.ringInverse, ri_ri hF, mul_comm]
  refine ⟨h1, ?_⟩
  rw [h1]
  unfold qFactThreeBalanced
  rw [ri_pow hq 3, ri_pow hq 6]
  have e := Ring.mul_inverse_cancel q hq
  linear_combination (-ri q ^ 3 * (q ^ 5 * ri q ^ 2 + q ^ 4 * ri q + 2 * q ^ 3 * ri q ^ 2 + q ^ 3
    + 2 * q ^ 2 * ri q + 2 * q * ri q ^ 2 + q + ri q)) * e

/-- **Bar-conjugate duality of the extremal `q`-Schur Plancherel weights.**
Under `q ↦ q⁻¹`, the trivial block `(3)` and sign block `(1,1,1)` swap, and their
inverse normalisers differ by `q⁶`. -/
theorem qschur_bar_conjugate_duality (q : K) (hq : IsUnit q)
    (hF : IsUnit (qFactThreeBalanced q)) :
    ySchur111 q = ySchur3 (ri q) ∧ ri (ySchur111 q) = q ^ 6 * ri (ySchur3 q) := by
  constructor
  · unfold ySchur111 ySchur3 qFactThreeBalanced
    rw [ri_ri hq, ri_pow hq 3]
    ring_nf
  · unfold ySchur111 ySchur3
    rw [ri_mul (hq.pow 3).ringInverse hF.ringInverse, ri_mul (hq.pow 3) hF.ringInverse,
      ri_ri (hq.pow 3), ri_ri hF, ri_pow hq 3]
    have e := Ring.mul_inverse_cancel q hq
    linear_combination (-q ^ 3 * qFactThreeBalanced q * (q ^ 2 * ri q ^ 2 + q * ri q + 1)) * e

/-- Convention-D Wenzl/Markov weight for `λ = (3)` on `H₃(q)`:
`y_{(3)}^Wenzl(q) = (q² + q⁻²) / (q + q⁻¹)²`. -/
noncomputable def yWenzl3 (q : K) : K := (q ^ 2 + ri (q ^ 2)) * ri ((q + ri q) ^ 2)

/-- Convention-D Wenzl/Markov weight for `λ = (2,1)` on `H₃(q)`:
`y_{(2,1)}^Wenzl(q) = 1 / (q + q⁻¹)²`. -/
noncomputable def yWenzl21 (q : K) : K := ri ((q + ri q) ^ 2)

/-- Convention-D Wenzl/Markov weight for `λ = (1,1,1)` on `H₃(q)` vanishes identically. -/
def yWenzl111 (_q : K) : K := 0

/-- **The Wenzl weights on `H₃(q)` are trace-normalised (`tr_M(1) = 1`).** -/
theorem wenzl_weights_trace_normalised (q : K) (hq : IsUnit q) (hq2 : IsUnit (q + ri q)) :
    1 * yWenzl3 q + 2 * yWenzl21 q + 1 * yWenzl111 q = 1 := by
  unfold yWenzl3 yWenzl21 yWenzl111
  rw [ri_pow hq 2, ri_pow hq2 2]
  have e := Ring.mul_inverse_cancel q hq
  have e2 := Ring.mul_inverse_cancel (q + ri q) hq2
  linear_combination (-q ^ 3 * ri q * ri (q + ri q) ^ 2 - 2 * q ^ 2 * ri q ^ 2 * ri (q + ri q) ^ 2
    - q ^ 2 * ri (q + ri q) ^ 2 - q * ri q ^ 3 * ri (q + ri q) ^ 2
    - 2 * q * ri q * ri (q + ri q) ^ 2 + q * ri q - ri q ^ 2 * ri (q + ri q) ^ 2
    - 2 * ri (q + ri q) ^ 2 + 1) * e
    + (q ^ 2 * ri q ^ 2 * (q * ri (q + ri q) + ri q * ri (q + ri q) + 1)) * e2

/-- **The inverse Wenzl weight of the standard `(2,1)` block is `[2]_q² = (q + q⁻¹)² = (q - q⁻¹)² + 4`.**
This collapses the Wenzl standard-block option and the Temperley–Lieb `δ^{n-1}` option
into a single identity and identifies it with the Borromean trace denominator `h² + 4`. -/
theorem wenzl_standard_block_inv_eq_two_bracket_sq (q : K) (hq : IsUnit q)
    (hq2 : IsUnit (q + ri q)) :
    ri (yWenzl21 q) = (q + ri q) ^ 2 ∧
      ri (yWenzl21 q) = (q - ri q) ^ 2 + 4 := by
  have h1 : ri (yWenzl21 q) = (q + ri q) ^ 2 := by
    unfold yWenzl21
    exact ri_ri (hq2.pow 2)
  refine ⟨h1, ?_⟩
  rw [h1]
  have e := Ring.mul_inverse_cancel q hq
  linear_combination 4 * e

/-- Phase-1c character `χ^{(2,1)}(β_Bor, q)` on the 3-strand Borromean braid. -/
noncomputable def chiBorromean21 (q : K) : K :=
  (-q ^ 12 + 3 * q ^ 10 - 3 * q ^ 8 + 4 * q ^ 6 - 3 * q ^ 4 + 3 * q ^ 2 - 1) * ri (q ^ 6)

/-- Lean-proved Borromean Markov trace closed form in terms of `h = q - q⁻¹`. -/
noncomputable def trMBorromean (q : K) : K :=
  (4 + (q - ri q) ^ 2 - 3 * (q - ri q) ^ 4 - (q - ri q) ^ 6) * ri ((q - ri q) ^ 2 + 4)

/-- **Three-way algebraic reconstruction**: the convention-D Wenzl weights combined with
the Phase-1c character `χ^{(2,1)}(β_Bor, q)` reproduce `trMBorromean q` identically. -/
theorem wenzl_reconstructs_borromean_trM (q : K) (hq : IsUnit q) (_hq2 : IsUnit (q + ri q)) :
    yWenzl3 q * 1 + yWenzl21 q * chiBorromean21 q + yWenzl111 q * 1 =
      trMBorromean q := by
  unfold yWenzl3 yWenzl21 yWenzl111 chiBorromean21 trMBorromean
  have e := Ring.mul_inverse_cancel q hq
  have hdenom : (q - ri q) ^ 2 + 4 = (q + ri q) ^ 2 := by linear_combination (-4 : K) * e
  rw [hdenom, ri_pow hq 2, ri_pow hq 6, ri_pow _hq2 2]
  linear_combination (-ri (q + ri q) ^ 2 * (q ^ 11 * ri q ^ 5 + q ^ 10 * ri q ^ 4
    - 3 * q ^ 9 * ri q ^ 5 + q ^ 9 * ri q ^ 3 - 3 * q ^ 8 * ri q ^ 4 + q ^ 8 * ri q ^ 2
    + 3 * q ^ 7 * ri q ^ 5 - 3 * q ^ 7 * ri q ^ 3 + q ^ 7 * ri q + 3 * q ^ 6 * ri q ^ 4
    - 3 * q ^ 6 * ri q ^ 2 + q ^ 6 - 4 * q ^ 5 * ri q ^ 5 + 3 * q ^ 5 * ri q ^ 3
    - 3 * q ^ 5 * ri q - 4 * q ^ 4 * ri q ^ 4 + 3 * q ^ 4 * ri q ^ 2 + 3 * q ^ 4
    + 3 * q ^ 3 * ri q ^ 5 - 4 * q ^ 3 * ri q ^ 3 - 12 * q ^ 3 * ri q + 3 * q ^ 2 * ri q ^ 4
    + 16 * q ^ 2 * ri q ^ 2 - 3 * q * ri q ^ 5 - 12 * q * ri q ^ 3 - 2 * q * ri q
    + 3 * ri q ^ 4 - 4)) * e

/-- **Net bar-asymmetry across `m_μ · F_Bor`.**
Since `ℏ_sym² := q - 2 + q⁻¹ = q · ℏ_q²` where `ℏ_q = (q - 1)/q`, combining `1/ℏ_q²`
with `[3]_q!^bal / q³` leaves a net `q⁻²` asymmetry relative to the bar-symmetric
factor `[3]_q!^bal / ℏ_sym²`. -/
theorem net_bar_asymmetry_mmu_fbor (q : K)
    (hq : IsUnit q) (hq1 : IsUnit (q - 1)) :
    (q - 2 + ri q) = q * ((q - 1) * ri q) ^ 2 ∧
      ri (((q - 1) * ri q) ^ 2) * (qFactThreeBalanced q * ri (q ^ 3)) =
        qFactThreeBalanced q * ri (q ^ 2 * (q - 2 + ri q)) := by
  have e := Ring.mul_inverse_cancel q hq
  have h1 : q - 2 + ri q = q * ((q - 1) * ri q) ^ 2 := by
    linear_combination (-q ^ 2 * ri q + 2 * q * ri q - q - ri q + 2) * e
  refine ⟨h1, ?_⟩
  have hhq : IsUnit ((q - 1) * ri q) := hq1.mul hq.ringInverse
  rw [h1, ri_mul (hq.pow 2) (hq.mul (hhq.pow 2)), ri_mul hq (hhq.pow 2),
    ri_pow hq 3, ri_pow hq 2]
  ring

/-! ### 2. Bean `qou-r0dn`: Per-Knot Hyperbolic Volume Scaling -/

/-- Per-knot mass prediction `m(K) = m_e · (Vol(K) / ℏ_q²) · tr_M(K)`. -/
noncomputable def perKnotMass (me vol hbar_q trM : K) : K := me * (vol * ri (hbar_q ^ 2)) * trM

/-- **Volume-ratio scaling and relative substitution error.**
At fixed `(m_e, ℏ_q, tr_M)`, the ratio of per-knot mass predictions equals `V₁ / V₂`,
and the relative error of substituting `V_sub` for `V_true` equals `(V_sub - V_true) / V_true`. -/
theorem perKnotMass_ratio_and_rel_err (me V_sub V_true hbar_q trM : K)
    (hme : IsUnit me) (hV : IsUnit V_true) (hh : IsUnit hbar_q) (htr : IsUnit trM) :
    perKnotMass me V_sub hbar_q trM * ri (perKnotMass me V_true hbar_q trM) =
        V_sub * ri V_true ∧
      (perKnotMass me V_sub hbar_q trM - perKnotMass me V_true hbar_q trM) *
        ri (perKnotMass me V_true hbar_q trM) = (V_sub - V_true) * ri V_true := by
  unfold perKnotMass
  have hinv : ri (me * (V_true * ri (hbar_q ^ 2)) * trM) =
      ri me * (ri V_true * hbar_q ^ 2) * ri trM := by
    rw [ri_mul (hme.mul (hV.mul (hh.pow 2).ringInverse)) htr,
      ri_mul hme (hV.mul (hh.pow 2).ringInverse),
      ri_mul hV (hh.pow 2).ringInverse, ri_ri (hh.pow 2)]
  have eme := Ring.mul_inverse_cancel me hme
  have eh := Ring.mul_inverse_cancel (hbar_q ^ 2) (hh.pow 2)
  have etr := Ring.mul_inverse_cancel trM htr
  rw [hinv]
  constructor
  · linear_combination (V_sub * ri V_true) * eme
      + (me * ri me * V_sub * ri V_true) * eh
      + (me * ri me * hbar_q ^ 2 * ri (hbar_q ^ 2) * V_sub * ri V_true) * etr
  · linear_combination ((V_sub - V_true) * ri V_true) * eme
      + (me * ri me * (V_sub - V_true) * ri V_true) * eh
      + (me * ri me * hbar_q ^ 2 * ri (hbar_q ^ 2) * (V_sub - V_true) * ri V_true) * etr

/-! ### 3. Bean `qou-hgm6`: Berezinian Cross-Term & `ρ_binding` Constancy -/

/-- Multiplicative lift `(A - B D⁻¹ C) / A` on the bar-even face from the Berezinian
off-diagonal cross-term `t = B D⁻¹ C`. -/
noncomputable def berezinianEvenLift (A B C D : K) : K := (A - B * ri D * C) * ri A

/-- **Zero-mixing, exact surjectivity witness, and residual decomposition of the Berezinian lift.** -/
theorem berezinianEvenLift_fit_and_residual (A B C D rStar : K)
    (hA : IsUnit A) (hC : IsUnit C) (hD : IsUnit D) :
    berezinianEvenLift A 0 C D = 1 ∧
      berezinianEvenLift A (A * (1 - rStar) * D * ri C) C D = rStar ∧
      berezinianEvenLift A B C D - rStar = (A * (1 - rStar) - B * ri D * C) * ri A := by
  unfold berezinianEvenLift
  have eA := Ring.mul_inverse_cancel A hA
  have eC := Ring.mul_inverse_cancel C hC
  have eD := Ring.mul_inverse_cancel D hD
  refine ⟨?_, ?_, ?_⟩
  · linear_combination eA
  · linear_combination rStar * eA
      + (-A * ri A * (1 - rStar)) * eC
      + (-A * ri A * C * ri C * (1 - rStar)) * eD
  · linear_combination rStar * eA

/-- **Scale-free `ρ_binding` constancy across mirror pairs.**
If `B_T = α_M · t_T` and `B_He3 = α_M · t_He3` share a single universal calibration `α_M`,
then their scale-free ratios `B / |tr_M|` agree identically. -/
theorem rho_binding_mirror_mismatch_zero_of_universal (alphaM tT tHe3 : K)
    (htT : IsUnit tT) (htHe3 : IsUnit tHe3) :
    (alphaM * tT) * ri tT - (alphaM * tHe3) * ri tHe3 = 0 := by
  have eT := Ring.mul_inverse_cancel tT htT
  have eH := Ring.mul_inverse_cancel tHe3 htHe3
  linear_combination alphaM * eT - alphaM * eH

/-- **Dimensionless mass ratios cancel the `m_e` scale factor identically (`qou-zufe`).** -/
theorem dimensionless_mass_ratio_cancels_me (me R1 R2 : K) (hme : IsUnit me) (hR2 : IsUnit R2) :
    (me * R1) * ri (me * R2) = R1 * ri R2 := by
  rw [ri_mul hme hR2]
  have eme := Ring.mul_inverse_cancel me hme
  linear_combination R1 * ri R2 * eme

end AlgebraicIdentities

section RealBounds

/-! ### 3b. Bean `qou-hgm6`: `5₂` Saddle-Offset Quadratic Balance Root over `ℝ` -/

/-- Quadratic part `1 - 9q - 28q²` of the `5₂` Stokes offset series `o(q)`.
Its root is not the zero of `o`: the zero lies in the rational cut of
`QOU.Mass.SaddleOffsetZeroCut` (`quadRoot_below_cut`). -/
def saddleQuadPoly (q : ℝ) : ℝ := 1 - 9 * q - 28 * q ^ 2

/-- Closed-form positive root `q_quad(s) = (-9 + s) / 56` for `s² = 193`. -/
noncomputable def qQuadRoot (s : ℝ) : ℝ := (-9 + s) / 56

/-- Rational bracket `13.872² < 193 < 13.928²` certifying `√193 ∈ (13.872, 13.928)`. -/
theorem discriminant_193_rational_bracket :
    ((13872 : ℝ) / 1000) ^ 2 < 193 ∧ (193 : ℝ) < ((13928 : ℝ) / 1000) ^ 2 := by
  constructor <;> norm_num

/-- **For `s² = 193` with `13.872 < s < 13.928`, `qQuadRoot s` is an exact root of
`1 - 9q - 28q² = 0` and satisfies `0.087 < qQuadRoot s < 0.088`.** -/
theorem saddleQuadPoly_at_qQuadRoot_and_bounds (s : ℝ)
    (hs : s ^ 2 = 193)
    (hlo : (13872 : ℝ) / 1000 < s)
    (hhi : s < (13928 : ℝ) / 1000) :
    saddleQuadPoly (qQuadRoot s) = 0 ∧
      (87 : ℝ) / 1000 < qQuadRoot s ∧ qQuadRoot s < (88 : ℝ) / 1000 := by
  unfold saddleQuadPoly qQuadRoot
  refine ⟨?_, by linarith, by linarith⟩
  linear_combination -hs / 112

/-! ### 4. Bean `qou-cuur`: Algebraic Purity & Strict Lower Bound of `linking_weight_family_a` -/

/-- Closed-form Family-A linking weight `λ_A(q) = 5/2 + (3/4)(q - 2 + q⁻¹)`. -/
noncomputable def linkingWeightFamilyA (q : ℝ) : ℝ :=
  5 / 2 + (3 / 4) * (q - 2 + q⁻¹)

/-- **`λ_A(q)` is bar-symmetric, equals `5/2` at `q = 1`, and satisfies `λ_A(q) > 5/2 > 2.461`
for every `q > 0` with `(q - 1)² > 0`.**
This proves algebraically that `linking_weight_family_a` is a parameter-free closed form
bounded strictly above the CODATA-inverted proton target (`≈ 2.461`). -/
theorem linkingWeightFamilyA_properties (q : ℝ) (hq : 0 < q) (hsq : 0 < (q - 1) ^ 2) :
    linkingWeightFamilyA q⁻¹ = linkingWeightFamilyA q ∧
      linkingWeightFamilyA 1 = 5 / 2 ∧
      linkingWeightFamilyA q - 5 / 2 = 3 * (q - 1) ^ 2 / (4 * q) ∧
      (2461 : ℝ) / 1000 < 5 / 2 ∧
      5 / 2 < linkingWeightFamilyA q := by
  have hq_ne : q ≠ 0 := ne_of_gt hq
  refine ⟨?_, ?_, ?_, by norm_num, ?_⟩
  · unfold linkingWeightFamilyA
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · ring
  · unfold linkingWeightFamilyA
    norm_num
  · unfold linkingWeightFamilyA
    try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
    · linear_combination (-3*4⁻¹*(q - 2)) * (mul_inv_cancel₀ hq_ne)
  · have hdiff : linkingWeightFamilyA q - 5 / 2 = 3 * (q - 1) ^ 2 / (4 * q) := by
      unfold linkingWeightFamilyA
      try simp only [div_eq_mul_inv, ← inv_pow, mul_inv, inv_inv, inv_one, one_mul]
      · linear_combination (-3*4⁻¹*(q - 2)) * (mul_inv_cancel₀ hq_ne)
    have hpos : 0 < 3 * (q - 1) ^ 2 / (4 * q) := by positivity
    linarith

/-! ### 5. Bean `qou-zufe`: CODATA `m_e` Relative Uncertainty Floor -/

/-- First-order relative variance `(σ_M / M)² = (σ_{m_e} / m_e)² + (σ_R / R)²`
for a dimensional mass prediction `M = m_e · R`. -/
def relVarProduct (relSigmaMe relSigmaR : ℝ) : ℝ :=
  relSigmaMe ^ 2 + relSigmaR ^ 2

/-- **Every dimensional MeV claim `M = m_e · R` has relative variance bounded below by
`relSigmaMe²`, with excess equal to `relSigmaR² ≥ 0`.** -/
theorem relVarProduct_ge_me_floor (relSigmaMe relSigmaR : ℝ) (hR : 0 ≤ relSigmaR ^ 2) :
    relSigmaMe ^ 2 ≤ relVarProduct relSigmaMe relSigmaR ∧
      relVarProduct relSigmaMe relSigmaR - relSigmaMe ^ 2 = relSigmaR ^ 2 := by
  unfold relVarProduct
  constructor
  · linarith
  · ring

end RealBounds

end QOU.MassTheory.PlancherelNormalisationAndScaleBounds
