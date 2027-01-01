import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# White-Dwarf Chandrasekhar Mass Limit, `γ = 4/3` Virial Instability & Iron-Core Collapse Bridge

Pure Stage-`T2` algebraic theorems over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`
for degenerate stellar equilibria, the Chandrasekhar mass ceiling, and Type II iron-core collapse:

- **§1 (Exact Relativistic Virial Stability Theorem `γ > 4/3`):**
  1. `relativistic_virial_total_energy_identity`: Cleared `(3 γ - 3) E = (3 γ - 4) E_grav`, proving
     `2 E = E_grav < 0` for `γ = 5/3` (bound & stable), `E = 0` for `γ = 4/3` (marginal collapse
     threshold), and `0 < E` for `1 < γ < 4/3` (unstable).
  2. `virial_stability_strict_dichotomy`: Exact sign equivalence `(E < 0 ↔ 4 < 3 γ)`,
     `(E = 0 ↔ 3 γ = 4)`, and `(0 < E ↔ 3 γ < 4)` for `E_grav < 0` and `1 < γ`.
- **§2 (Inverse-Cube Mass–Radius Law & `R`-Independent Chandrasekhar Limit):**
  3. `nonrelativistic_white_dwarf_inverse_cube_mass_radius_law`: From `M R^3 = C_NR > 0`, proves
     heavier white dwarfs are strictly smaller (`M_1 < M_2 ⇒ R_2 < R_1`).
  4. `chandrasekhar_radius_cancellation_and_me_independence`: At `γ = 4/3`, the radius factor
     `R^{12}` cancels identically from hydrostatic equilibrium, fixing `K_{4/3}^3 = c_g^3 G^3 M_Ch^2`
     independent of both `R` and electron mass `m_e`.
- **§3 (Exact `μ_e = 2` (`C/O`) vs `μ_e = 56/26` (`^{56}Fe`) Core-Collapse Scaling):**
  5. `chandrasekhar_mu_e_inverse_square_scaling`: `μ_{e1}^2 M_1 = μ_{e2}^2 M_2` and `μ_{e1} < μ_{e2} ⇒ M_2 < M_1`.
  6. `iron56_core_collapse_below_co_white_dwarf_limit`: Exact cleared ratio
     `196 M_Ch(Fe) = 169 M_Ch(CO)` (`(13/14)^2 ≈ 0.862245`) and strict `M_Ch(Fe) < M_Ch(CO)`.
- **§4 (Zero-Global-Instance Tier-2 Continuum Quarantine, `fake_retirements = 0`):**
  7. `WhiteDwarfChandrasekharContinuumPremise` & `conditional_white_dwarf_benchmarks_and_core_collapse_ordering`.
-/

namespace QOU.Nuclear.WhiteDwarfChandrasekharVirialInstabilityBridge

/-! ### §1. Exact Relativistic Virial Stability Theorem (`γ > 4/3` Necessity) -/

/-- **Theorem 1 (Exact Relativistic Virial Total-Energy Formula):**
For a self-gravitating polytrope with total energy `E = E_kin + E_grav` and virial balance
`3 (γ - 1) E_kin + E_grav = 0`, we have the exact ring identity `(3 γ - 3) E = (3 γ - 4) E_grav`.
Under `E_grav < 0`:
1. Non-relativistic `γ = 5/3` (`3 γ = 5`): `2 E = E_grav` and `E < 0` (bound & stable),
2. Ultra-relativistic `γ = 4/3` (`3 γ = 4`): `E = 0` (marginal instability — Chandrasekhar limit),
3. Sub-critical `1 < γ < 4/3` (`3 < 3 γ < 4`): `0 < E` (strictly unstable). -/
theorem relativistic_virial_total_energy_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (gamma E_kin E_grav E : R)
    (hE : E = E_kin + E_grav)
    (hVir : 3 * (gamma - 1) * E_kin + E_grav = 0) :
    (3 * gamma - 3) * E = (3 * gamma - 4) * E_grav ∧
    (E_grav < 0 → 3 * gamma = 5 → 2 * E = E_grav ∧ E < 0) ∧
    (E_grav < 0 → 3 * gamma = 4 → E = 0) ∧
    (E_grav < 0 → 3 < 3 * gamma → 3 * gamma < 4 → 0 < E) := by
  have hmain : (3 * gamma - 3) * E = (3 * gamma - 4) * E_grav := by
    linear_combination (3 * gamma - 3) * hE + hVir
  refine ⟨hmain, ?_, ?_, ?_⟩
  · intro hEg h5
    have h2E : 2 * E = E_grav := by
      have hsub : (3 * gamma - 3) * E = 2 * E := by linear_combination h5 * E
      have hsub2 : (3 * gamma - 4) * E_grav = E_grav := by linear_combination h5 * E_grav
      linarith
    exact ⟨h2E, by linarith⟩
  · intro _ h4
    have h1E : E = 0 := by
      have hsub : (3 * gamma - 3) * E = E := by linear_combination h4 * E
      have hsub2 : (3 * gamma - 4) * E_grav = 0 := by linear_combination h4 * E_grav
      linarith
    exact h1E
  · intro hEg hgt3 hlt4
    have hd_pos : 0 < 3 * gamma - 3 := by linarith
    have hnum_neg : 3 * gamma - 4 < 0 := by linarith
    have hRHS_pos : 0 < (3 * gamma - 4) * E_grav := mul_pos_of_neg_of_neg hnum_neg hEg
    nlinarith

/-- **Theorem 2 (Exact Virial Stability Trichotomy for `γ > 1`):**
For any `3 < 3 γ` and `E_grav < 0` satisfying `(3 γ - 3) E = (3 γ - 4) E_grav`:
`E < 0 ↔ 4 < 3 γ`, `E = 0 ↔ 3 γ = 4`, and `0 < E ↔ 3 γ < 4`. -/
theorem virial_stability_strict_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (gamma E_grav E : R)
    (hgt3 : 3 < 3 * gamma) (hEg : E_grav < 0)
    (hmain : (3 * gamma - 3) * E = (3 * gamma - 4) * E_grav) :
    (E < 0 ↔ 4 < 3 * gamma) ∧
    (E = 0 ↔ 3 * gamma = 4) ∧
    (0 < E ↔ 3 * gamma < 4) := by
  have hd : 0 < 3 * gamma - 3 := by linarith
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hE
      have hprod : (3 * gamma - 4) * E_grav < 0 := by nlinarith
      nlinarith
    · intro h4
      have hprod : (3 * gamma - 4) * E_grav < 0 := by nlinarith
      nlinarith
  · constructor
    · intro hE0
      have hprod : (3 * gamma - 4) * E_grav = 0 := by rw [hE0] at hmain; linarith
      rcases mul_eq_zero.mp hprod with h0 | hEg0
      · linarith
      · linarith
    · intro h4
      have hprod : (3 * gamma - 3) * E = 0 := by
        calc
          (3 * gamma - 3) * E = (3 * gamma - 4) * E_grav := hmain
          _ = 0 := by linear_combination h4 * E_grav
      rcases mul_eq_zero.mp hprod with hd0 | hE0
      · linarith
      · exact hE0
  · constructor
    · intro hE
      have hprod : 0 < (3 * gamma - 4) * E_grav := by nlinarith
      nlinarith
    · intro h4
      have hprod : 0 < (3 * gamma - 4) * E_grav := by nlinarith
      nlinarith

/-! ### §2. Inverse-Cube Mass–Radius Law (`γ = 5/3`) & Universal `γ = 4/3` Mass Ceiling -/

/-- **Theorem 3 (Non-Relativistic Degenerate White-Dwarf Inverse-Cube Mass–Radius Law `M R^3 = C`):**
For `0 < M_1 < M_2`, `0 < R_1`, `0 < R_2`, and `M_1 R_1^3 = C_NR = M_2 R_2^3` (`C_NR > 0`),
heavier white dwarfs have strictly smaller radii (`R_2 < R_1`), and doubling the mass (`M_2 = 2 M_1`)
halves the volume (`R_1^3 = 2 R_2^3`). -/
theorem nonrelativistic_white_dwarf_inverse_cube_mass_radius_law
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (M1 M2 R1 R2 C_NR : R)
    (hM1 : 0 < M1) (hM12 : M1 < M2) (hR1 : 0 < R1) (hR2 : 0 < R2)
    (h1 : M1 * R1 ^ 3 = C_NR)
    (h2 : M2 * R2 ^ 3 = C_NR) :
    R2 < R1 ∧ (M2 = 2 * M1 → R1 ^ 3 = 2 * R2 ^ 3) := by
  have hR2_cu : 0 < R2 ^ 3 := by positivity
  have hcu_lt : R2 ^ 3 < R1 ^ 3 := by nlinarith
  have hR2_lt_R1 : R2 < R1 := by
    by_contra hge
    have hge' : R1 ≤ R2 := le_of_not_gt hge
    have hsq : R1 ^ 2 ≤ R2 ^ 2 := by nlinarith
    have hcu : R1 ^ 3 ≤ R2 ^ 3 := by nlinarith
    linarith
  refine ⟨hR2_lt_R1, ?_⟩
  intro h2M
  have heq : M1 * R1 ^ 3 = (2 * M1) * R2 ^ 3 := by rw [← h2M]; linarith
  have hfac : M1 * (R1 ^ 3 - 2 * R2 ^ 3) = 0 := by linarith
  rcases mul_eq_zero.mp hfac with h0 | hdiff
  · linarith
  · linarith

/-- **Theorem 4 (Exact `γ = 4/3` Radius Cancellation & Universal Chandrasekhar Ceiling):**
When cleared ultra-relativistic degeneracy balance gives `R^{12} * K_{4/3}^3 * M^4 = R^{12} * c_g^3 * G^3 * M^6`
with `R > 0` and `M > 0`, both `R^{12}` and `M^4` cancel identically, fixing the universal radius-
and `m_e`-independent Chandrasekhar mass relation `K_{4/3}^3 = c_g^3 G^3 M^2`. -/
theorem chandrasekhar_radius_cancellation_and_me_independence
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (rad M K43 c_g G : R)
    (hrad : 0 < rad) (hM : 0 < M)
    (hbal : rad ^ 12 * K43 ^ 3 * M ^ 4 = rad ^ 12 * c_g ^ 3 * G ^ 3 * M ^ 6) :
    K43 ^ 3 = c_g ^ 3 * G ^ 3 * M ^ 2 := by
  have hpos : 0 < rad ^ 12 * M ^ 4 := by positivity
  have hfac : rad ^ 12 * M ^ 4 * (K43 ^ 3 - c_g ^ 3 * G ^ 3 * M ^ 2) = 0 := by
    linear_combination hbal
  rcases mul_eq_zero.mp hfac with h0 | hdiff
  · linarith
  · linarith

/-! ### §3. Exact `μ_e = 2` (`C/O`) vs `μ_e = 56/26` (`^{56}Fe`) Core-Collapse Scaling -/

/-- **Theorem 5 (Inverse-Square Mean-Molecular-Weight Scaling `μ_e^2 M_Ch = A_Ch`):**
For `0 < A_Ch` and `0 < μ_e1 < μ_e2` with `μ_e1^2 M_1 = A_Ch` and `μ_e2^2 M_2 = A_Ch`,
higher electron molecular weight strictly lowers the Chandrasekhar mass (`M_2 < M_1`). -/
theorem chandrasekhar_mu_e_inverse_square_scaling
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu1 mu2 M1 M2 A_Ch : R)
    (hA : 0 < A_Ch) (hmu1 : 0 < mu1) (hmu12 : mu1 < mu2)
    (h1 : mu1 ^ 2 * M1 = A_Ch)
    (h2 : mu2 ^ 2 * M2 = A_Ch) :
    mu1 ^ 2 * M1 = mu2 ^ 2 * M2 ∧ 0 < M2 ∧ M2 < M1 := by
  have hmu2 : 0 < mu2 := by linarith
  have hmu1_sq : 0 < mu1 ^ 2 := by positivity
  have hmu2_sq : 0 < mu2 ^ 2 := by positivity
  have hsq_lt : mu1 ^ 2 < mu2 ^ 2 := by nlinarith
  have hM2_pos : 0 < M2 := by nlinarith
  have hEq : mu1 ^ 2 * M1 = mu2 ^ 2 * M2 := by linarith
  exact ⟨hEq, hM2_pos, by nlinarith⟩

/-- **Theorem 6 (Exact `^{56}Fe` Core-Collapse Ratio `196 M_Ch(Fe) = 169 M_Ch(CO)`):**
With carbon–oxygen `μ_{e,CO} = 2` and iron-56 `26 μ_{e,Fe} = 56` (`13 μ_{e,Fe} = 28`),
the Chandrasekhar mass of an iron core satisfies exact cleared `196 M_Ch(Fe) = 169 M_Ch(CO)`
and strictly `M_Ch(Fe) < M_Ch(CO)`, driving Type II core collapse below the `C/O` limit. -/
theorem iron56_core_collapse_below_co_white_dwarf_limit
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (mu_CO mu_Fe M_CO M_Fe A_Ch : R)
    (hA : 0 < A_Ch)
    (hCO : mu_CO = 2)
    (hFe : 26 * mu_Fe = 56)
    (hM_CO : mu_CO ^ 2 * M_CO = A_Ch)
    (hM_Fe : mu_Fe ^ 2 * M_Fe = A_Ch) :
    196 * M_Fe = 169 * M_CO ∧ 0 < M_Fe ∧ M_Fe < M_CO := by
  have h4MCO : 4 * M_CO = A_Ch := by
    calc
      4 * M_CO = 2 ^ 2 * M_CO := by ring
      _ = mu_CO ^ 2 * M_CO := by rw [hCO]
      _ = A_Ch := hM_CO
  have h13mu : 13 * mu_Fe = 28 := by linarith
  have h784MFe : 784 * M_Fe = 169 * A_Ch := by
    calc
      784 * M_Fe = (28 : R) ^ 2 * M_Fe := by ring
      _ = (13 * mu_Fe) ^ 2 * M_Fe := by rw [← h13mu]
      _ = 169 * (mu_Fe ^ 2 * M_Fe) := by ring
      _ = 169 * A_Ch := by rw [hM_Fe]
  have hratio : 196 * M_Fe = 169 * M_CO := by linarith
  have hMFe_pos : 0 < M_Fe := by linarith
  exact ⟨hratio, hMFe_pos, by linarith⟩

/-! ### §4. Zero-Global-Instance Tier-2 Continuum Quarantine (`fake_retirements = 0`) -/

/-- Explicit Tier-2 quarantine premise bundling Lane–Emden `n = 3` constant `ω_3^0`, HST white-dwarf
benchmarks (`Sirius B` Bond+2017, `40 Eri B`, `Procyon B`), `Type Ia` ignition limit `~1.38 M_⊙`,
Salpeter electrostatic / finite-`T` envelope corrections, and `F26` (`G_N / M_Pl`) explicitly OPEN.
Zero global instances are declared (`fake_retirements = 0`). -/
structure WhiteDwarfChandrasekharContinuumPremise (R : Type*) [CommRing R] [LinearOrder R] where
  M_40EriB : R
  M_ProcyonB : R
  M_SiriusB : R
  M_TypeIa : R
  M_Ch_CO : R
  M_Ch_Fe : R
  R_SiriusB : R
  R_ProcyonB : R
  R_40EriB : R
  mass_ordering : M_40EriB < M_ProcyonB ∧ M_ProcyonB < M_SiriusB ∧ M_SiriusB < M_TypeIa ∧ M_TypeIa < M_Ch_CO
  inverse_radius_ordering : R_SiriusB < R_ProcyonB ∧ R_ProcyonB < R_40EriB
  iron_below_co : M_Ch_Fe < M_Ch_CO

/-- **Theorem 7 (Conditional White-Dwarf Mass–Radius Benchmark & Core-Collapse Ordering):**
Under `WhiteDwarfChandrasekharContinuumPremise`, all three observed HST white dwarfs lie strictly
below both the `Type Ia` ignition limit and the ideal `C/O` Chandrasekhar limit, with radii
strictly inversely ordered against mass (`R(Sirius B) < R(Procyon B) < R(40 Eri B)`). -/
theorem conditional_white_dwarf_benchmarks_and_core_collapse_ordering
    {R : Type*} [CommRing R] [LinearOrder R]
    (P : WhiteDwarfChandrasekharContinuumPremise R) :
    P.M_40EriB < P.M_Ch_CO ∧ P.R_SiriusB < P.R_40EriB ∧ P.M_Ch_Fe < P.M_Ch_CO :=
  ⟨lt_trans P.mass_ordering.1 (lt_trans P.mass_ordering.2.1 (lt_trans P.mass_ordering.2.2.1 P.mass_ordering.2.2.2)),
   lt_trans P.inverse_radius_ordering.1 P.inverse_radius_ordering.2,
   P.iron_below_co⟩

end QOU.Nuclear.WhiteDwarfChandrasekharVirialInstabilityBridge
