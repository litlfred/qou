/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Nuclear Magnetic Dipole Moments (`Schmidt Lines` & Mirror-Pair `Sachs Isoscalar Sum Rule`), `g_s` Spin-Quenching vs. Arima–Horie Core Polarization, & Intrinsic Electric Quadrupole Moments (`Q_0`)

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero analytic reals or division fields, zero linear maps or modules,
zero placeholders, zero custom axioms, zero global instances, zero empirical literals) connecting
QOU's free nucleon moments (`#21837`), zero-fit charge radii (`#21923`), and quadrupole
deformations (`#21955`):

1. **§1 — Exact Schmidt-Line Formulas, Mirror-Pair Sachs Isoscalar Sum Rule, & Spin Quenching:**
   - Proves exact cleared spin-aligned (`j = l + 1/2`: `2 μ_S = 2 l g_l + g_s`) and
     spin-anti-aligned (`j = l - 1/2`: `2 (j + 1) μ_S = j ((2 l + 2) g_l - g_s)`) Schmidt moments.
   - Proves the exact **Sachs Isoscalar Mirror Sum Rule** for any `T = 1/2` mirror pair
     (`g_lp + g_ln = 1`), showing that `μ_p + μ_n` depends ONLY on `g_sp + g_sn` and is **100%
     invariant under arbitrary equal-and-opposite isovector meson-exchange currents** `(±δg_l, ±δg_s)`.
   - Proves the exact opposite-sign response to Arima–Horie spin quenching (`g_s^eff < g_s`):
     spin quenching pulls aligned `j = l + 1/2` proton moments **downward** while pushing
     anti-aligned `j = l - 1/2` proton moments (`^{39}K`, `^{209}Bi`) **upward**!

2. **§2 — Exact Electric Quadrupole Moment Projection (`Q_s ↔ Q_0`) & Quadratic `β_2` Scaling:**
   - Proves the exact cleared Bohr–Mottelson projection `(I + 1)(2 I + 3) Q_s = (3 K^2 - I(I + 1)) Q_0`,
     exact vanishing `Q_s = 0` for `I = 0` and `I = 1/2` (`2 I = 1, 4 K^2 = 1`), and strict bandhead
     positivity `0 < Q_s < Q_0` for prolate `Q_0 > 0` and `I = K > 1/2`.
   - Proves the exact cleared quadratic intrinsic quadrupole scaling
     `100 s5pi Q_0 = 3 Z R_0^2 β_2 (100 + 36 β_2)` (`s5pi^2 = 5 π`), strict positivity for prolate
     `β_2 > 0`, and strict second-order prolate enhancement over the linear approximation.

3. **§3 — Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone:**
   - Explicit non-class quarantine premise structures for Stone (2019/2021) INDC nuclear moments,
     Arima–Horie core polarization / meson-exchange shifts, and Pritychenko (2016) `B(E2)`
     deformations, wired into `nuclear_magnetic_moments_schmidt_sachs_and_quadrupole_bridge`.

-- Ref: [schmidt1937] T. Schmidt, Z. Phys. 106 (1937) 358–361
-- Ref: [sachs1946] R. G. Sachs, Phys. Rev. 69 (1946) 611–615
-- Ref: [arima-horie1954] A. Arima, H. Horie, Prog. Theor. Phys. 11 (1954) 509–511; 12 (1954) 623–641
-- Ref: [bohr-mottelson1975] A. Bohr, B. R. Mottelson, Nuclear Structure Vols. I–II (1969/1975)
-- Ref: [towner1987] I. S. Towner, Phys. Rep. 155 (1987) 263–377
-- Ref: [pritychenko2016] B. Pritychenko et al., At. Data Nucl. Data Tables 107 (2016) 1–139
-- Ref: [stone2019] N. J. Stone, INDC(NDS)-0794 (2019) & INDC(NDS)-0833 (2021)
-/

set_option autoImplicit false

namespace QOU.Nuclear.NuclearMagneticMomentsSchmidtSachsAndQuadrupoleBridge

/-! ## §1. Exact Schmidt-Line Formulas, Sachs Mirror Sum Rule, & Spin Quenching -/

section SchmidtAndSachs

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Spin-Aligned (`j = l + 1/2`) Sachs Isoscalar Mirror Sum Rule (`[CommRing R]`):**
For any `T = 1/2` mirror pair in the same `j = l + 1/2` orbital (`2 j = 2 l + 1`) with
`2 μ_p = 2 l g_lp + g_sp`, `2 μ_n = 2 l g_ln + g_sn`, and nucleon charge sum `g_lp + g_ln = 1`:
1. `2 (μ_p + μ_n) = 2 l + (g_sp + g_sn) = (2 j - 1) + (g_sp + g_sn)`,
2. **Exact Isovector Current Cancellation:** Any equal-and-opposite isovector orbital/spin MEC
   shift `(g_lp + δg_l, g_ln - δg_l)` and `(g_sp + δg_s, g_sn - δg_s)` preserves `2 (μ_p + μ_n)`
   identically! -/
theorem schmidt_aligned_sachs_mirror_sum_and_isovector_invariance
    (l j g_lp g_ln g_sp g_sn δg_l δg_s μ_p μ_n μ_p' μ_n' : R)
    (hj : 2 * j = 2 * l + 1)
    (hgl : g_lp + g_ln = 1)
    (hp : 2 * μ_p = 2 * l * g_lp + g_sp)
    (hn : 2 * μ_n = 2 * l * g_ln + g_sn)
    (hp' : 2 * μ_p' = 2 * l * (g_lp + δg_l) + (g_sp + δg_s))
    (hn' : 2 * μ_n' = 2 * l * (g_ln - δg_l) + (g_sn - δg_s)) :
    2 * (μ_p + μ_n) = 2 * l + (g_sp + g_sn) ∧
    2 * (μ_p + μ_n) = (2 * j - 1) + (g_sp + g_sn) ∧
    2 * (μ_p' + μ_n') = 2 * (μ_p + μ_n) := by
  have h1 : 2 * (μ_p + μ_n) = 2 * l + (g_sp + g_sn) := by
    linear_combination hp + hn + 2 * l * hgl
  have h2 : 2 * (μ_p + μ_n) = (2 * j - 1) + (g_sp + g_sn) := by
    linear_combination h1 - hj
  have h3 : 2 * (μ_p' + μ_n') = 2 * (μ_p + μ_n) := by
    linear_combination hp' + hn' - hp - hn
  exact ⟨h1, h2, h3⟩

/-- **Exact Cleared Spin-Anti-Aligned (`j = l - 1/2`) Sachs Isoscalar Mirror Sum Rule (`[CommRing R]`):**
For any `T = 1/2` mirror pair in the same `j = l - 1/2` orbital (`2 j = 2 l - 1`, so `2 l + 2 = 2 j + 3`)
with `2 (j + 1) μ_p = j ((2 l + 2) g_lp - g_sp)`, `2 (j + 1) μ_n = j ((2 l + 2) g_ln - g_sn)`,
and `g_lp + g_ln = 1`:
1. `2 (j + 1) (μ_p + μ_n) = j ((2 l + 2) - (g_sp + g_sn)) = j ((2 j + 3) - (g_sp + g_sn))`,
2. **Exact Isovector Current Cancellation:** Equal-and-opposite isovector MEC shifts `(±δg_l, ±δg_s)`
   preserve `2 (j + 1) (μ_p + μ_n)` identically! -/
theorem schmidt_antialigned_sachs_mirror_sum_and_isovector_invariance
    (l j g_lp g_ln g_sp g_sn δg_l δg_s μ_p μ_n μ_p' μ_n' : R)
    (hj : 2 * j = 2 * l - 1)
    (hgl : g_lp + g_ln = 1)
    (hp : 2 * (j + 1) * μ_p = j * ((2 * l + 2) * g_lp - g_sp))
    (hn : 2 * (j + 1) * μ_n = j * ((2 * l + 2) * g_ln - g_sn))
    (hp' : 2 * (j + 1) * μ_p' = j * ((2 * l + 2) * (g_lp + δg_l) - (g_sp + δg_s)))
    (hn' : 2 * (j + 1) * μ_n' = j * ((2 * l + 2) * (g_ln - δg_l) - (g_sn - δg_s))) :
    2 * (j + 1) * (μ_p + μ_n) = j * ((2 * l + 2) - (g_sp + g_sn)) ∧
    2 * (j + 1) * (μ_p + μ_n) = j * ((2 * j + 3) - (g_sp + g_sn)) ∧
    2 * (j + 1) * (μ_p' + μ_n') = 2 * (j + 1) * (μ_p + μ_n) := by
  have h1 : 2 * (j + 1) * (μ_p + μ_n) = j * ((2 * l + 2) - (g_sp + g_sn)) := by
    linear_combination hp + hn + j * (2 * l + 2) * hgl
  have h2 : 2 * (j + 1) * (μ_p + μ_n) = j * ((2 * j + 3) - (g_sp + g_sn)) := by
    linear_combination h1 - j * hj
  have h3 : 2 * (j + 1) * (μ_p' + μ_n') = 2 * (j + 1) * (μ_p + μ_n) := by
    linear_combination hp' + hn' - hp - hn
  exact ⟨h1, h2, h3⟩

section SchmidtOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Opposite-Sign Arima–Horie Spin-Quenching Theorem (`[IsStrictOrderedRing R]`):**
Reducing the proton spin g-factor by core polarization (`g_s_eff < g_s_bare`):
1. Pulls spin-aligned (`j = l + 1/2`) proton moments strictly **downward** (`μ_al_eff < μ_al_bare`),
2. Pushes spin-anti-aligned (`j = l - 1/2`, e.g. `^{39}K`, `^{209}Bi`) proton moments strictly
   **upward** (`μ_an_bare < μ_an_eff`) for `j > 0`, because `-g_s` enters with a minus sign! -/
theorem arima_horie_spin_quenching_opposite_sign_response
    (l j g_l g_s_bare g_s_eff μ_al_bare μ_al_eff μ_an_bare μ_an_eff : R)
    (hj : 0 < j) (hq : g_s_eff < g_s_bare)
    (hAl_b : 2 * μ_al_bare = 2 * l * g_l + g_s_bare)
    (hAl_e : 2 * μ_al_eff = 2 * l * g_l + g_s_eff)
    (hAn_b : 2 * (j + 1) * μ_an_bare = j * ((2 * l + 2) * g_l - g_s_bare))
    (hAn_e : 2 * (j + 1) * μ_an_eff = j * ((2 * l + 2) * g_l - g_s_eff)) :
    μ_al_eff < μ_al_bare ∧ μ_an_bare < μ_an_eff := by
  have h1 : 2 * (μ_al_bare - μ_al_eff) = g_s_bare - g_s_eff := by linear_combination hAl_b - hAl_e
  have hlt1 : μ_al_eff < μ_al_bare := by linarith
  have h2 : 2 * (j + 1) * (μ_an_eff - μ_an_bare) = j * (g_s_bare - g_s_eff) := by
    linear_combination hAn_e - hAn_b
  have hrhs : 0 < j * (g_s_bare - g_s_eff) := mul_pos hj (by linarith)
  have hden : 0 < 2 * (j + 1) := by linarith
  have hlt2 : μ_an_bare < μ_an_eff := by nlinarith
  exact ⟨hlt1, hlt2⟩

end SchmidtOrdered

end SchmidtAndSachs

/-! ## §2. Exact Electric Quadrupole Projection (`Q_s ↔ Q_0`) & Quadratic `β_2` Scaling -/

section QuadrupoleMoments

variable {R : Type*} [CommRing R]

/-- **Exact Cleared Bohr–Mottelson Spectroscopic Quadrupole Projection (`[CommRing R]`):**
Given `(I + 1) (2 I + 3) Q_s = (3 K^2 - I (I + 1)) Q_0`:
1. At `I = 0, K = 0`: `3 * Q_s = 0` (spin-0 spectroscopic quadrupole vanishes identically),
2. At `I = 1/2, K = ±1/2` (`2 I = 1, 4 K^2 = 1`): `4 * (I + 1) * (2 I + 3) * Q_s = 0`
   (spin-1/2 spectroscopic quadrupole vanishes identically),
3. At bandhead `K = I`: `(I + 1) (2 I + 3) Q_s = I (2 I - 1) Q_0`. -/
theorem quadrupole_bohr_mottelson_projection_cleared
    (I K Q_0 Q_s : R)
    (hProj : (I + 1) * (2 * I + 3) * Q_s = (3 * K ^ 2 - I * (I + 1)) * Q_0) :
    (I = 0 → K = 0 → 3 * Q_s = 0) ∧
    (2 * I = 1 → 4 * K ^ 2 = 1 → 4 * (I + 1) * (2 * I + 3) * Q_s = 0) ∧
    (K = I → (I + 1) * (2 * I + 3) * Q_s = I * (2 * I - 1) * Q_0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro hI hK
    subst hI
    subst hK
    linear_combination hProj
  · intro h2I h4K
    linear_combination
      4 * hProj
      + 3 * Q_0 * h4K
      - (2 * I + 3) * Q_0 * h2I
  · intro hKI
    subst hKI
    linear_combination hProj

/-- **Exact Cleared Quadratic Intrinsic Quadrupole Scaling (`[CommRing R]`):**
Given `s5pi^2 = 5 * pi_c` and `100 * s5pi * Q_0 = 3 * Z * R_0^2 * β_2 * (100 + 36 * β_2)`
(representing `Q_0 = (3 / √(5π)) Z R_0^2 β_2 (1 + 0.36 β_2)`), proves the exact squared
polynomial identity `50000 * pi_c * Q_0^2 = 9 * Z^2 * R_0^4 * β_2^2 * (100 + 36 * β_2)^2`. -/
theorem quadrupole_intrinsic_quadratic_scaling_cleared
    (pi_c s5pi Z R_0 β_2 Q_0 : R)
    (hS : s5pi ^ 2 = 5 * pi_c)
    (hQ : 100 * s5pi * Q_0 = 3 * Z * R_0 ^ 2 * β_2 * (100 + 36 * β_2)) :
    50000 * pi_c * Q_0 ^ 2 = 9 * Z ^ 2 * R_0 ^ 4 * β_2 ^ 2 * (100 + 36 * β_2) ^ 2 := by
  linear_combination
    -10000 * Q_0 ^ 2 * hS
    + (100 * s5pi * Q_0 + 3 * Z * R_0 ^ 2 * β_2 * (100 + 36 * β_2)) * hQ

section QuadrupoleOrdered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Bandhead Positivity (`0 < Q_s < Q_0` for `I = K > 1/2`, Prolate `Q_0 > 0`) &
Exact `I = 0, 1/2` Vanishing (`[IsStrictOrderedRing R]`):** -/
theorem quadrupole_bandhead_bounds_and_low_spin_vanishing
    (I K Q_0 Q_s : R)
    (hProj : (I + 1) * (2 * I + 3) * Q_s = (3 * K ^ 2 - I * (I + 1)) * Q_0) :
    (I = 0 → K = 0 → Q_s = 0) ∧
    (2 * I = 1 → 4 * K ^ 2 = 1 → Q_s = 0) ∧
    (K = I → 1 < 2 * I → 0 < Q_0 → 0 < Q_s ∧ Q_s < Q_0) := by
  have hcl := quadrupole_bohr_mottelson_projection_cleared I K Q_0 Q_s hProj
  refine ⟨?_, ?_, ?_⟩
  · intro hI hK
    have hz := hcl.1 hI hK
    linarith
  · intro h2I h4K
    have hz := hcl.2.1 h2I h4K
    have hfac : 4 * (I + 1) * (2 * I + 3) = 24 := by linear_combination (4 * I + 12) * h2I
    nlinarith
  · intro hKI h2Igt hQ0
    have hbh := hcl.2.2 hKI
    have hIpos : 0 < I := by linarith
    have hnum : 0 < I * (2 * I - 1) * Q_0 := mul_pos (mul_pos hIpos (by linarith)) hQ0
    have hden : 0 < (I + 1) * (2 * I + 3) := mul_pos (by linarith) (by linarith)
    have hQs_pos : 0 < Q_s := by nlinarith
    have hgap : (I + 1) * (2 * I + 3) - I * (2 * I - 1) = 6 * I + 3 := by ring
    have hgap_pos : 0 < (6 * I + 3) * Q_0 := mul_pos (by linarith) hQ0
    have hQs_lt : Q_s < Q_0 := by nlinarith
    exact ⟨hQs_pos, hQs_lt⟩

/-- **Strict Prolate Positivity & Second-Order Enhancement of `Q_0(β_2)`:**
For `s5pi > 0`, `Z > 0`, `R_0 > 0`, and prolate deformation `β_2 > 0`,
`0 < Q_0` and `300 * Z * R_0^2 * β_2 < 100 * s5pi * Q_0` strictly. -/
theorem quadrupole_prolate_strict_positivity_and_enhancement
    (s5pi Z R_0 β_2 Q_0 : R)
    (hs : 0 < s5pi) (hZ : 0 < Z) (hR : 0 < R_0) (hβ : 0 < β_2)
    (hQ : 100 * s5pi * Q_0 = 3 * Z * R_0 ^ 2 * β_2 * (100 + 36 * β_2)) :
    0 < Q_0 ∧ 300 * Z * R_0 ^ 2 * β_2 < 100 * s5pi * Q_0 := by
  have hZR2 : 0 < Z * R_0 ^ 2 := mul_pos hZ (sq_pos_of_pos hR)
  have hlin : 0 < Z * R_0 ^ 2 * β_2 := mul_pos hZR2 hβ
  have hquad : 0 < 108 * Z * R_0 ^ 2 * β_2 ^ 2 := mul_pos (by linarith) (sq_pos_of_pos hβ)
  have hQ_pos : 0 < Q_0 := by nlinarith
  have henh : 300 * Z * R_0 ^ 2 * β_2 < 100 * s5pi * Q_0 := by nlinarith
  exact ⟨hQ_pos, henh⟩

end QuadrupoleOrdered

end QuadrupoleMoments

/-! ## §3. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) & Capstone -/

section Tier2QuarantineAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Tier-2 Quarantine Premise — Stone (2019/2021) INDC Nuclear Moments Compilation Boundary:**
Carries external published nuclear magnetic moment `μ_exp` and quadrupole moment `Q_exp` targets
without global instances, axioms, or embedded empirical literals. -/
structure Stone2019NuclearMomentsPremise (R : Type*) [CommRing R] [LinearOrder R] where
  μ_exp_p : R
  μ_exp_n : R
  Q_s_exp : R
  hQs_pos : 0 < Q_s_exp

/-- **Tier-2 Quarantine Premise — Arima–Horie Core-Polarization & Meson-Exchange Boundary:**
Carries the effective spin quenching `g_s_eff < g_s_bare` and isovector orbital/spin MEC shifts
`(δg_l, δg_s)` explicitly as a premise structure (never fitted). -/
structure ArimaHorieCorePolarizationPremise (R : Type*) [CommRing R] [LinearOrder R] where
  g_s_bare : R
  g_s_eff : R
  δg_l : R
  δg_s : R
  hQuench : g_s_eff < g_s_bare

/-- **Tier-2 Quarantine Premise — Pritychenko et al. (2016) `B(E2)` Quadrupole Deformation Boundary:**
Carries the external published prolate deformation `β_2 > 0` for a deformed benchmark nucleus
(never fitted to `Q_0`). -/
structure Pritychenko2016DeformationPremise (R : Type*) [CommRing R] [LinearOrder R] where
  β_2 : R
  hβ_pos : 0 < β_2

/-- **Unified Nuclear Magnetic Moments (`Schmidt`/`Sachs`), Arima–Horie Quenching, & Quadrupole Capstone:**
Combines all Stage-T2 bridges under explicit zero-global-instance Tier-2 quarantine premises:
1. Exact Sachs isoscalar mirror sum rule (`2 (μ_p + μ_n) = (2 j - 1) + (g_sp + g_sn)`) & exact
   isovector MEC invariance (`2 (μ_p' + μ_n') = 2 (μ_p + μ_n)`);
2. Opposite-sign Arima–Horie spin-quenching response (`μ_al_eff < μ_al_bare` vs `μ_an_bare < μ_an_eff`);
3. Exact Bohr–Mottelson bandhead positivity (`0 < Q_s < Q_0`) & prolate quadratic enhancement (`0 < Q_0`). -/
theorem nuclear_magnetic_moments_schmidt_sachs_and_quadrupole_bridge
    {l j j_an g_lp g_ln g_sn μ_p μ_n μ_p' μ_n' μ_al_eff μ_an_bare μ_an_eff
     pi_c s5pi Z R_0 I Q_0 Q_s : R}
    (stone : Stone2019NuclearMomentsPremise R)
    (ah : ArimaHorieCorePolarizationPremise R)
    (prit : Pritychenko2016DeformationPremise R)
    (hj_an : 0 < j_an) (hs : 0 < s5pi) (hZ : 0 < Z) (hR : 0 < R_0) (h2Igt : 1 < 2 * I)
    (hj : 2 * j = 2 * l + 1) (hgl : g_lp + g_ln = 1)
    (hp : 2 * μ_p = 2 * l * g_lp + ah.g_s_bare)
    (hn : 2 * μ_n = 2 * l * g_ln + g_sn)
    (hp' : 2 * μ_p' = 2 * l * (g_lp + ah.δg_l) + (ah.g_s_bare + ah.δg_s))
    (hn' : 2 * μ_n' = 2 * l * (g_ln - ah.δg_l) + (g_sn - ah.δg_s))
    (hAl_e : 2 * μ_al_eff = 2 * l * g_lp + ah.g_s_eff)
    (hAn_b : 2 * (j_an + 1) * μ_an_bare = j_an * ((2 * l + 2) * g_lp - ah.g_s_bare))
    (hAn_e : 2 * (j_an + 1) * μ_an_eff = j_an * ((2 * l + 2) * g_lp - ah.g_s_eff))
    (hS : s5pi ^ 2 = 5 * pi_c)
    (hQ0 : 100 * s5pi * Q_0 = 3 * Z * R_0 ^ 2 * prit.β_2 * (100 + 36 * prit.β_2))
    (hProj : (I + 1) * (2 * I + 3) * Q_s = (3 * I ^ 2 - I * (I + 1)) * Q_0) :
    (2 * (μ_p + μ_n) = (2 * j - 1) + (ah.g_s_bare + g_sn) ∧
      2 * (μ_p' + μ_n') = 2 * (μ_p + μ_n)) ∧
    (μ_al_eff < μ_p ∧ μ_an_bare < μ_an_eff) ∧
    (50000 * pi_c * Q_0 ^ 2 = 9 * Z ^ 2 * R_0 ^ 4 * prit.β_2 ^ 2 * (100 + 36 * prit.β_2) ^ 2) ∧
    (0 < Q_0 ∧ 0 < Q_s ∧ Q_s < Q_0) ∧
    0 < stone.Q_s_exp := by
  have h1 := schmidt_aligned_sachs_mirror_sum_and_isovector_invariance
    l j g_lp g_ln ah.g_s_bare g_sn ah.δg_l ah.δg_s μ_p μ_n μ_p' μ_n' hj hgl hp hn hp' hn'
  have h2 := arima_horie_spin_quenching_opposite_sign_response
    l j_an g_lp ah.g_s_bare ah.g_s_eff μ_p μ_al_eff μ_an_bare μ_an_eff
    hj_an ah.hQuench hp hAl_e hAn_b hAn_e
  have h3 := quadrupole_intrinsic_quadratic_scaling_cleared pi_c s5pi Z R_0 prit.β_2 Q_0 hS hQ0
  have h4a := (quadrupole_prolate_strict_positivity_and_enhancement s5pi Z R_0 prit.β_2 Q_0 hs hZ hR prit.hβ_pos hQ0).1
  have h4b := (quadrupole_bandhead_bounds_and_low_spin_vanishing I I Q_0 Q_s hProj).2.2 rfl h2Igt h4a
  exact ⟨⟨h1.2.1, h1.2.2⟩, h2, h3, ⟨h4a, h4b.1, h4b.2⟩, stone.hQs_pos⟩

end Tier2QuarantineAndCapstone

end QOU.Nuclear.NuclearMagneticMomentsSchmidtSachsAndQuadrupoleBridge
