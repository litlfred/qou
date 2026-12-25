import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination


/-!
# QOU.Transcendental.MassTheory.eos_borromean_cfl

Equation of state for Borromean (confined) and CFL (superconducting)
phases.  The key result: the CFL phase is ~2300× stiffer because
Vol(L_H) = 0 makes the effective quark mass ~1000× smaller than
the Borromean baryon mass.

## References

- [leitner2026] Ch. 7, §Strangelet Stability
- [alford1999] https://doi.org/10.1016/S0550-3213(98)00668-3

**Ground ring**: `ℝ` (archimedean realisation).
Evaluates formal results at q₀ ≈ 1.1098 for comparison with
experimental data. NOT part of the formal proof chain.
See `GroundRingAnnotations.lean`.
-/

noncomputable section

namespace QOU.Archimedean

/-- Borromean volume (8 × Catalan's constant). -/
-- Ref: [thurston1978]
def V_B' : ℝ := 7.32772

/-- The q-deformed Planck constant. -/
-- Ref: [leitner2026] Ch. 2
def hbarQ (q : ℝ) : ℝ := 1 - q⁻¹

/-- Baryon mass in the Borromean phase (topological mass formula). -/
-- Ref: [leitner2026] Ch. 4
def M_B (q : ℝ) : ℝ := V_B' / (hbarQ q) ^ 2

/-- Effective quark mass in the CFL phase (crossing energy per quark).
    Three quarks per baryon, each with crossing energy from the
    Hopf link.  Vol(L_H) = 0, so no volume contribution. -/
-- Ref: [leitner2026] Ch. 7
def M_D (q : ℝ) : ℝ := (q + q⁻¹) / 3

/-- Fermi gas pressure for baryons at number density n_B.
    P = ℏ_q² (3π²)^{2/3} / (5M) · n_B^{5/3}
    We factor out n_B^{5/3} and define the pressure coefficient. -/
-- Ref: [leitner2026] Ch. 7
def pressure_coeff_borromean (q : ℝ) : ℝ :=
  (hbarQ q) ^ 2 / (5 * M_B q)

def pressure_coeff_cfl (q : ℝ) : ℝ :=
  (hbarQ q) ^ 2 / (5 * M_D q) * 3 ^ (2/3 : ℝ)

/-- The stiffness ratio P_D/P_B at equal baryon density.
    Dominated by M_B/M_D × 3^{2/3}. -/
-- Ref: [leitner2026] Ch. 7
def stiffness_ratio (q : ℝ) : ℝ :=
  M_B q / M_D q * 3 ^ (5/3 : ℝ)

/-- `M_B` is large in the band `1 < q ≤ 2`, which contains the substrate:
    there `ℏ_q ≤ 1/2`, so `M_B q ≥ 4 · V_B'`. Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows");
    at `q₀ ≈ 1.10998` the value is about `746`, which is prose. -/
-- Ref: [leitner2026] Ch. 7
theorem M_B_large (q : ℝ) (hq : 1 < q) (hq2 : q ≤ 2) : 4 * V_B' ≤ M_B q := by
  unfold M_B V_B' hbarQ
  have hq0 : 0 < q := by linarith
  have hh0 : 0 < 1 - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  have hh : 1 - q⁻¹ ≤ 1 / 2 := by
    have : (1 : ℝ) / 2 ≤ q⁻¹ := by rw [one_div]; exact inv_anti₀ hq0 hq2
    linarith
  have hsq0 : 0 < (1 - q⁻¹) ^ 2 := by positivity
  have hsq : (1 - q⁻¹) ^ 2 ≤ 1 / 4 := by nlinarith
  rw [le_div_iff₀ hsq0]
  nlinarith

/-- `M_D` is small in the band `1 < q < 2`: `q + q⁻¹ < 5/2`, so `M_D q < 1`.
    Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows"). -/
-- Ref: [leitner2026] Ch. 7
theorem M_D_small (q : ℝ) (hq : 1 < q) (hq2 : q < 2) : M_D q < 1 := by
  unfold M_D
  have hq0 : 0 < q := by linarith
  have hinv : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

/-- The exact mass ratio: `M_B/M_D = 3 V_B' q³ / ((q − 1)² (q² + 1))` for `q > 1`.
    Symbolic in `q` (owner card 2026-12-11, "Restate symbolic, retire windows"). Its size at `q₀ ≈ 1.10998`, above `1000`, is
    prose; the decimal lemma `mass_ratio_gt_1000` is archived in fsh-guts `retired-lean/q-1-1097-literals-2026-12-11/`. -/
-- Ref: [leitner2026] Ch. 7
theorem mass_ratio_closed_form (q : ℝ) (hq : 1 < q) :
    M_B q / M_D q = 3 * V_B' * q ^ 3 / ((q - 1) ^ 2 * (q ^ 2 + 1)) := by
  unfold M_B M_D hbarQ
  have hq0 : q ≠ 0 := (by linarith : (0 : ℝ) < q).ne'
  have hd : q - 1 ≠ 0 := by linarith
  have hs : q ^ 2 + 1 ≠ 0 := by positivity
  field_simp

/-- The conformal speed of sound squared. -/
-- Ref: [leitner2026] Ch. 7
def conformal_cs_squared : ℝ := 1 / 3

/-- Speed of sound in the Borromean phase at Fermi energy E_F.
    c_s² = (2/3) · E_F / (M_B + E_F). -/
-- Ref: [leitner2026] Ch. 7
def cs_squared_borromean (q : ℝ) (E_F : ℝ) : ℝ :=
  (2 / 3) * E_F / (M_B q + E_F)

/-- At nuclear saturation density, E_F ≪ M_B, so c_s² ≪ 1.
    We show: for any E_F < M_B/100, c_s² < 1/100. -/
-- Ref: [leitner2026] Ch. 7
theorem cs_borromean_nonrelativistic (q : ℝ) (E_F : ℝ)
    (hq : 1 < q) (hEF : E_F > 0) (hsmall : E_F < M_B q / 100) :
    cs_squared_borromean q E_F < 1 / 100 := by
  have hh0 : 0 < 1 - q⁻¹ := by have := inv_lt_one_of_one_lt₀ hq; linarith
  unfold cs_squared_borromean M_B V_B' hbarQ at *
  set C : ℝ := 7.32772 / (1 - q⁻¹) ^ 2 with hC_def
  -- C > 0
  have hC_pos : (0 : ℝ) < C := by rw [hC_def]; positivity
  -- C + E_F > 0
  have hCE_pos : (0 : ℝ) < C + E_F := by linarith
  -- Goal: 2/3 * E_F / (C + E_F) < 1/100
  -- Equiv to: 200 * E_F < 3 * (C + E_F)  [multiply by 3(C+E_F)/100 > 0]
  -- i.e.: 197 * E_F < 3 * C
  -- From hsmall: E_F < C/100, so 197 * E_F < 197 * C / 100 < 3 * C  ✓
  rw [div_lt_iff₀ hCE_pos]
  nlinarith [hsmall, hC_pos]

/- In the CFL phase, the conformal limit c_s² → 1/3 is approached
    when E_F ≫ M_D.  Formally: for any ε > 0, there exists E_F₀
    such that |c_s² - 1/3| < ε for all E_F > E_F₀. -/
-- Ref: [leitner2026] Ch. 7
-- This is a standard analysis fact about E_F/(M + E_F) → 1.
-- The physical content is that M_D is small enough to reach
-- the conformal limit at achievable densities.

end QOU.Archimedean

end

/-!
## Ring-first core of the equation of state

Write `t = n^{1/3}` for the fermion number density of a phase and
`a = ℏ_q² (3π²)^{2/3} / (10 M)`. Then the Fermi-gas pressure is
`P = 2 a t⁵`, the energy density is `ε = M t³ + 3 a t⁵`, and the Fermi
energy is `E_F = 5 a t²`. Both are polynomials in `t` over any commutative
ring, so the derivatives below are formal and no real power is needed.
-/

namespace QOU.Observations.EosBorromeanCfl

open Polynomial

/-- Speed of sound of a non-relativistic Fermi gas, ring-first:
`3 · P'(t) · (M + E_F) = 2 · E_F · ε'(t)`, i.e. `c_s² = dP/dε =
(2/3) E_F / (M + E_F)` wherever `dε/dt` and `M + E_F` are invertible
(the chain rule in `t` cancels from the ratio). -/
theorem fermi_gas_sound_speed {R : Type*} [CommRing R] (M a t : R) :
    3 * (derivative (C (2 * a) * X ^ 5)).eval t * (M + 5 * a * t ^ 2)
      = 2 * (5 * a * t ^ 2) * (derivative (C M * X ^ 3 + C (3 * a) * X ^ 5)).eval t := by
  simp only [derivative_add, derivative_C_mul_X_pow, eval_add, eval_mul, eval_pow, eval_X, eval_C]
  push_cast
  ring

/-- Stiffness ratio of the kinetic pressures at equal baryon density.
With `a_D M_D = a_B M_B` (both coefficients are `ℏ_q²(3π²)^{2/3}/10`
divided by the phase mass) and `s³ = 3` relating the quark density
`n_q = 3 n_B` to the baryon density, `P_D · M_D = s⁵ · P_B · M_B`,
i.e. `P_D / P_B = (M_B / M_D) · 3^{5/3}` for the kinetic parts. -/
theorem stiffness_ratio_kinetic {R : Type*} [CommRing R] (M_B M_D a_B a_D s t : R)
    (h : a_D * M_D = a_B * M_B) :
    (2 * a_D * (s * t) ^ 5) * M_D = s ^ 5 * (2 * a_B * t ^ 5) * M_B := by
  linear_combination (2 * s ^ 5 * t ^ 5) * h

end QOU.Observations.EosBorromeanCfl
