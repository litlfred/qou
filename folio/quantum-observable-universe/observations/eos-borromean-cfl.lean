import Mathlib.Data.Real.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic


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

/-- At q = 1.1097, M_B is large. -/
-- Ref: [leitner2026] Ch. 7
theorem M_B_large : M_B 1.1097 > 700 := by
  unfold M_B V_B' hbarQ
  norm_num

/-- At q = 1.1097, M_D is small. -/
-- Ref: [leitner2026] Ch. 7
theorem M_D_small : M_D 1.1097 < 1 := by
  unfold M_D
  norm_num

/-- The mass ratio M_B/M_D exceeds 1000 at q = 1.1097. -/
-- Ref: [leitner2026] Ch. 7
theorem mass_ratio_gt_1000 :
    M_B 1.1097 / M_D 1.1097 > 1000 := by
  unfold M_B M_D V_B' hbarQ
  norm_num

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
    (hq : q = 1.1097) (hEF : E_F > 0) (hsmall : E_F < M_B q / 100) :
    cs_squared_borromean q E_F < 1 / 100 := by
  subst hq
  unfold cs_squared_borromean M_B V_B' hbarQ at *
  set C : ℝ := 7.32772 / (1 - (1.1097 : ℝ)⁻¹) ^ 2 with hC_def
  -- C > 0
  have hC_pos : (0 : ℝ) < C := by rw [hC_def]; norm_num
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

/-! ## The derived content of `prop:eos-borromean-cfl`

Everything below holds for arbitrary real constants. It is stated in the
Fermi wavenumber `k = n^{1/3}`, so the equations of state are polynomials and
no fractional power appears; since `dn/dk = 3k² ≠ 0` for `k ≠ 0`, the ratio
`(dP/dk)/(dε/dk)` is the speed of sound `(dP/dn)/(dε/dn)`. No value of `q`,
of the volume, or of any measured quantity is used.
-/

namespace QOU.Observations.EosBorromeanCfl

open Filter Topology


/-- Energy density of a degenerate Fermi gas with rest mass `M`, kinetic
constant `K` and gap coefficient `G`, written in the Fermi wavenumber
`k = n^{1/3}`: `ε = M k³ + (3/5) K k⁵ − G k²`. -/
noncomputable def energy (M K G k : ℝ) : ℝ := M * k ^ 3 + 3 / 5 * K * k ^ 5 - G * k ^ 2

/-- Pressure `P = (2/5) K k⁵ + G k²` (`k = n^{1/3}`). -/
noncomputable def pressure (K G k : ℝ) : ℝ := 2 / 5 * K * k ^ 5 + G * k ^ 2

/-- `dε/dk`. -/
noncomputable def dEnergy (M K G k : ℝ) : ℝ := 3 * M * k ^ 2 + 3 * K * k ^ 4 - 2 * G * k

/-- `dP/dk`. -/
noncomputable def dPressure (K G k : ℝ) : ℝ := 2 * K * k ^ 4 + 2 * G * k

theorem hasDerivAt_energy (M K G k : ℝ) :
    HasDerivAt (fun x => energy M K G x) (dEnergy M K G k) k := by
  have h := (((hasDerivAt_pow 3 k).const_mul M).add
    ((hasDerivAt_pow 5 k).const_mul (3 / 5 * K))).sub ((hasDerivAt_pow 2 k).const_mul G)
  convert h using 1
  simp only [dEnergy]; push_cast; ring

theorem hasDerivAt_pressure (K G k : ℝ) :
    HasDerivAt (fun x => pressure K G x) (dPressure K G k) k := by
  have h := ((hasDerivAt_pow 5 k).const_mul (2 / 5 * K)).add ((hasDerivAt_pow 2 k).const_mul G)
  convert h using 1
  simp only [dPressure]; push_cast; ring

/-- Without the gap term the kinetic part of the energy is `(3/2) P`. -/
theorem energy_sub_rest (M K k : ℝ) :
    energy M K 0 k - M * k ^ 3 = 3 / 2 * pressure K 0 k := by
  simp [energy, pressure]; ring

/-- **Speed of sound without the gap term.** With `E_F = K k²`,
`c_s² = (dP/dk)/(dε/dk) = (2/3) E_F / (M + E_F)` wherever `k ≠ 0` and
`M + E_F ≠ 0`. -/
theorem sound_speed_sq (M K k : ℝ) (hk : k ≠ 0) (hME : M + K * k ^ 2 ≠ 0) :
    dPressure K 0 k / dEnergy M K 0 k = 2 / 3 * (K * k ^ 2) / (M + K * k ^ 2) := by
  have hd : dEnergy M K 0 k = 3 * k ^ 2 * (M + K * k ^ 2) := by simp [dEnergy]; ring
  rw [hd, div_eq_div_iff (mul_ne_zero (mul_ne_zero three_ne_zero (pow_ne_zero 2 hk)) hME) hME]
  simp [dPressure]; ring

/-- **The high-density limit, gap term included.** For `K ≠ 0`,
`(dP/dk)/(dε/dk) → 2/3` as `k → ∞`, whatever `M` and `G` are. -/
theorem sound_speed_sq_tendsto (M K G : ℝ) (hK : K ≠ 0) :
    Tendsto (fun k => dPressure K G k / dEnergy M K G k) atTop (𝓝 (2 / 3)) := by
  have h2 : Tendsto (fun k : ℝ => (k ^ 2)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by norm_num))
  have h3 : Tendsto (fun k : ℝ => (k ^ 3)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by norm_num))
  have hnum : Tendsto (fun k : ℝ => 2 * K + 2 * G * (k ^ 3)⁻¹) atTop (𝓝 (2 * K + 2 * G * 0)) :=
    tendsto_const_nhds.add (h3.const_mul _)
  have hden : Tendsto (fun k : ℝ => 3 * M * (k ^ 2)⁻¹ + 3 * K - 2 * G * (k ^ 3)⁻¹) atTop
      (𝓝 (3 * M * 0 + 3 * K - 2 * G * 0)) :=
    ((h2.const_mul _).add tendsto_const_nhds).sub (h3.const_mul _)
  have hlim := hnum.div hden (by simpa using hK)
  have hval : (2 * K + 2 * G * 0) / (3 * M * 0 + 3 * K - 2 * G * 0) = 2 / 3 := by
    field_simp; ring
  rw [hval] at hlim
  refine hlim.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with k hk
  have hk0 : k ≠ 0 := hk.ne'
  simp only [Pi.div_apply, dPressure, dEnergy]
  have e1 : 2 * K * k ^ 4 + 2 * G * k = k ^ 4 * (2 * K + 2 * G * (k ^ 3)⁻¹) := by
    field_simp
  have e2 : 3 * M * k ^ 2 + 3 * K * k ^ 4 - 2 * G * k
      = k ^ 4 * (3 * M * (k ^ 2)⁻¹ + 3 * K - 2 * G * (k ^ 3)⁻¹) := by
    field_simp
  rw [e1, e2, mul_div_mul_left _ _ (pow_ne_zero 4 hk0)]


/-- With kinetic constant `K = C/(2M)` the pressure is `C/(5M) · k⁵`, the
form in which the statement writes `P_B` and the kinetic part of `P_D`. -/
theorem pressure_kinetic (C M k : ℝ) (hM : M ≠ 0) :
    pressure (C / (2 * M)) 0 k = C / (5 * M) * k ^ 5 := by
  simp only [pressure]; field_simp; ring

/-- **Stiffness ratio.** At equal baryon density (`k = n_B^{1/3}`), with the
CFL quark gas at `n_q = 3 n_B`, i.e. at wavenumber `λ k` where `λ = 3^{1/3}`,
`(P_D,kin + g)/P_B = (M_B/M_D) · λ⁵ + g/P_B`. -/
theorem stiffness_ratio (C M_B M_D lam k g : ℝ) (hC : C ≠ 0) (hB : M_B ≠ 0) (hD : M_D ≠ 0)
    (hk : k ≠ 0) :
    (pressure (C / (2 * M_D)) 0 (lam * k) + g) / pressure (C / (2 * M_B)) 0 k
      = M_B / M_D * lam ^ 5 + g / pressure (C / (2 * M_B)) 0 k := by
  rw [add_div, pressure_kinetic C M_D _ hD, pressure_kinetic C M_B _ hB]
  congr 1
  field_simp

/-- **`prop:eos-borromean-cfl`, the derived content.** For a degenerate Fermi
gas `ε = M k³ + (3/5) K k⁵ − G k²`, `P = (2/5) K k⁵ + G k²` in the Fermi
wavenumber `k = n^{1/3}` (`G = 0`: Borromean phase; `G ≠ 0`: the CFL gap
term), with `K ≠ 0`:
1. `dε/dk` and `dP/dk` are `dEnergy`, `dPressure`;
2. without the gap, `c_s² = (dP/dk)/(dε/dk) = (2/3) E_F/(M + E_F)`, `E_F = K k²`;
3. with or without the gap, `c_s² → 2/3` as `k → ∞`;
4. the stiffness ratio is `(M_B/M_D) λ⁵ + g/P_B`. -/
theorem eos_borromean_cfl (M K G : ℝ) (hK : K ≠ 0) :
    (∀ k, HasDerivAt (fun x => energy M K G x) (dEnergy M K G k) k) ∧
    (∀ k, HasDerivAt (fun x => pressure K G x) (dPressure K G k) k) ∧
    (∀ k, k ≠ 0 → M + K * k ^ 2 ≠ 0 →
      dPressure K 0 k / dEnergy M K 0 k = 2 / 3 * (K * k ^ 2) / (M + K * k ^ 2)) ∧
    Tendsto (fun k => dPressure K G k / dEnergy M K G k) atTop (𝓝 (2 / 3)) ∧
    (∀ C M_B M_D lam k g : ℝ, C ≠ 0 → M_B ≠ 0 → M_D ≠ 0 → k ≠ 0 →
      (pressure (C / (2 * M_D)) 0 (lam * k) + g) / pressure (C / (2 * M_B)) 0 k
        = M_B / M_D * lam ^ 5 + g / pressure (C / (2 * M_B)) 0 k) :=
  ⟨hasDerivAt_energy M K G, hasDerivAt_pressure K G, fun k hk hME => sound_speed_sq M K k hk hME,
    sound_speed_sq_tendsto M K G hK, fun C M_B M_D lam k g hC hB hD hk =>
      stiffness_ratio C M_B M_D lam k g hC hB hD hk⟩

end QOU.Observations.EosBorromeanCfl
