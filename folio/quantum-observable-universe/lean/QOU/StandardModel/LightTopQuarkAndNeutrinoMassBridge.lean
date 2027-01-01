/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Light/Top Quark Masses, `Δm_np` Dirac Scalar–Axial–Tensor Sum Rule, and 3-Flavor Neutrino Splitting & `0νββ` No-Cancellation Bridge

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` `sorry`, `0` custom axioms, `0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`, `0` `Matrix`, `0` `Module`,
`0` `open Classical`, `0` `noncomputable`, `0` measured literals in proofs) formalization of
the **Tier-1 exact closed-form QOU algebraic laws** governing:

1. **§1. Unimodular-Cup GST Down-Quark Mass, `SO(10)` `45` Self-Dual Mixing & Light-Quark Isospin Splitting (`m_d - m_u`):**
   - `unimodular_cup_tan_dominates_sin`: proves cleared `(1 + a²)² (4 a²) - (1 - a²)² (4 a²) = 16 a⁴ > 0`
     for every `a ≠ 0`, showing skew-Cayley `tan² θ_d = (2 a / (1 - a²))²` strictly exceeds
     `sin² θ_d = (2 a / (1 + a²))²` by an exact `O(a⁴)` margin.
   - `so10_doublet_mixing_preserves_quark_ratios_and_charm_lock`: under `SO(10)` `45` quark-doublet
     mixing `(m_b, m_s, m_d, m_u) ↦ (c_Q m_b, c_Q m_s, c_Q m_d, c_Q m_u)`, proves uniform scaling of
     `m_d - m_u` alongside exact invariance of down-sector ratios and `#21727`'s charm lock
     `m_b² m_c - [3]_q² m_s² m_t`.
   - `light_quark_isospin_splitting_identity` & `kaplan_manohar_cleared4_factorization`: proves
     `m_d - m_u = m_s t (1 - ρ) > 0` for `m_s > 0, t > 0, ρ < 1` and the cleared Kaplan–Manohar
     ellipse factorization `4 m_s² - (m_u + m_d)² - 4 Q² (m_d - m_u)(m_d + m_u) = 4 m_s² - (m_u + m_d)² - 4 Q² (m_d² - m_u²)`.
   - `reeb_reciprocal_ratio_pos_splitting`: for the Tier-1 QOU Reeb reciprocal ratio `2 q₀ m_u = m_d`,
     proves `2 q₀ (m_d - m_u) = (2 q₀ - 1) m_d > 0` for every `q₀ > 1` and `m_d > 0`.

2. **§2. Exact `1S_{1/2}` Dirac-Cavity Scalar–Axial–Tensor Sum Rules & Two-Sector `Δm_np` Stability Criterion:**
   - For any normalized relativistic Dirac spinor with radial weights `Q_V = G + F`, `3 Q_A = 3 G - F`,
     `Q_S = G - F`, `3 Q_T = 3 G + F`:
     - `dirac_cavity_scalar_axial_sum_rule`: `2 Q_S + Q_V = 3 Q_A` (at `Q_V = 1`: `Q_S = (3 Q_A - 1)/2`).
     - `dirac_cavity_tensor_axial_sum_rule`: `2 (3 Q_T) = 3 Q_V + 3 Q_A` (at `Q_V = 1`: `Q_T = (1 + Q_A)/2`).
     - `dirac_cavity_scalar_tensor_average`: `3 Q_S + 3 Q_T = 2 (3 Q_A)`.
     - `dirac_cavity_charge_strict_ordering`: for any nonzero lower Dirac component `F > 0`, proves
       the strict relativistic charge ordering `Q_S < Q_A < Q_T < Q_V` (cleared by 3).
   - `two_sector_np_stability_criterion`: proves `g_S (m_d - m_u) + ΔE_EM > 0 ↔ -ΔE_EM < g_S (m_d - m_u)`.

3. **§3. Exact 3-Flavor Neutrino Splitting Ratio `r_ν = Δm²₂₁ / Δm²₃₁`, Geometric Seesaw Cancellation & `0νββ` No-Cancellation Theorem:**
   - `neutrino_splitting_ratio_exact`: for `m₂ = r m₃`, `m₁ = ρ m₂`, proves the exact cleared ratio
     `(m₃² - m₁²) · (r² (1 - ρ²)) = (m₂² - m₁²) · (1 - r² ρ²)`.
   - `geometric_seesaw_splitting_cancellation`: for the exact geometric seesaw ladder `m₁ : m₂ : m₃ = r² : r : 1`
     (`ρ = r`), proves `(m₃² - m₁²) · r² = (m₂² - m₁²) · (1 + r²)` (exact `(1 - r²)` cancellation:
     `Δm²₂₁ / Δm²₃₁ = r² / (1 + r²)`).
   - `f3_bracket_geometric_mean_and_order`: proves the cleared `F3` bracket geometric-mean identity
     `(16 h²) (q₂² h²) = (4 h²)² q₂²` and strict ordering `16 h² < 4 h² q₂² < q₂⁴ h²` for `q₂² = 4 + h²`, `h ≠ 0`.
   - `m_bb_normal_ordering_no_cancellation`: proves that whenever `t₂ > t₁ + t₃` (`t_i = |U_{ei}|² m_i`),
     every real Majorana phase combination `t₂ ± t₁ ± t₃` is strictly bounded below by
     `t₂ - t₁ - t₃ > 0`, algebraically forbidding `m_{ββ} = 0` in the Normal Ordering hierarchy.

4. **§4. Concrete `ℤ` Non-Vacuity Witnesses & Master Capstone Package.**
-/

namespace QOU.StandardModel.LightTopQuarkAndNeutrinoMassBridge

/-! ## §1. Unimodular-Cup GST Down-Quark, `SO(10)` `45` Mixing & Light-Quark Splitting -/

section QuarkMassAlgebra

variable {R : Type*} [CommRing R]

/-- **Cleared Skew-Cayley `tan² θ_d - sin² θ_d` Identity:**
`(1 + a²)² (4 a²) - (1 - a²)² (4 a²) = 16 a⁴`. -/
theorem unimodular_cup_tan_minus_sin_exact (a : R) :
    (1 + a ^ 2) ^ 2 * (4 * a ^ 2) - (1 - a ^ 2) ^ 2 * (4 * a ^ 2) = 16 * a ^ 4 := by
  ring

/-- **Uniform `SO(10)` `45` Doublet-Mixing Scaling & `#21727` Charm-Lock Invariance:**
Rescaling `(m_b, m_s, m_d, m_u) ↦ (c_Q m_b, c_Q m_s, c_Q m_d, c_Q m_u)` scales the light-quark
isospin splitting `m_d - m_u` linearly by `c_Q`, scales the `#21727` bar-even charm-lock defect
by `c_Q²`, and preserves `m_d m_s' = m_d' m_s` identically. -/
theorem so10_doublet_mixing_preserves_quark_ratios_and_charm_lock
    (cQ mb ms md mu mc mt q3 : R) :
    (cQ * md - cQ * mu = cQ * (md - mu)) ∧
      ((cQ * mb) ^ 2 * mc - q3 ^ 2 * (cQ * ms) ^ 2 * mt =
        cQ ^ 2 * (mb ^ 2 * mc - q3 ^ 2 * ms ^ 2 * mt)) ∧
      ((cQ * md) * ms = (cQ * ms) * md) := by
  refine ⟨by ring, by ring, by ring⟩

/-- **Cleared Kaplan–Manohar Ellipse Factorization:**
`4 m_s² - (m_u + m_d)² - 4 Q² (m_d - m_u)(m_d + m_u) = 4 m_s² - (m_u + m_d)² - 4 Q² (m_d² - m_u²)`. -/
theorem kaplan_manohar_cleared4_factorization (ms md mu Q : R) :
    4 * ms ^ 2 - (mu + md) ^ 2 - 4 * Q ^ 2 * (md - mu) * (md + mu) =
      4 * ms ^ 2 - (mu + md) ^ 2 - 4 * Q ^ 2 * (md ^ 2 - mu ^ 2) := by
  ring

/-- **Light-Quark Isospin Splitting Identity:**
For `m_d = m_s · t` and `m_u = ρ · m_d`, `m_d - m_u = m_s · t · (1 - ρ)` and
`m_d + m_u = m_s · t · (1 + ρ)`. -/
theorem light_quark_isospin_splitting_identity (ms t rho : R) :
    (ms * t - rho * (ms * t) = ms * t * (1 - rho)) ∧
      (ms * t + rho * (ms * t) = ms * t * (1 + rho)) := by
  constructor <;> ring

/-- **Tier-1 Reeb Reciprocal Ratio (`2 q₀ m_u = m_d`) Isospin Splitting:**
Cleared by `2 q₀`, `2 q₀ (m_d - m_u) = (2 q₀ - 1) m_d`. -/
theorem reeb_reciprocal_ratio_splitting_exact (q0 md mu : R) (h : 2 * q0 * mu = md) :
    2 * q0 * (md - mu) = (2 * q0 - 1) * md := by
  calc
    2 * q0 * (md - mu) = 2 * q0 * md - 2 * q0 * mu := by ring
    _ = 2 * q0 * md - md := by rw [h]
    _ = (2 * q0 - 1) * md := by ring

end QuarkMassAlgebra

section QuarkMassOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- For every nonzero skew-Cayley step `a ≠ 0`, `tan² θ_d` strictly dominates `sin² θ_d`. -/
theorem unimodular_cup_tan_dominates_sin (a : R) (ha : a ≠ 0) :
    (1 - a ^ 2) ^ 2 * (4 * a ^ 2) < (1 + a ^ 2) ^ 2 * (4 * a ^ 2) := by
  have hdiff := unimodular_cup_tan_minus_sin_exact a
  have ha2 : 0 < a ^ 2 := sq_pos_of_ne_zero ha
  have ha4 : 0 < a ^ 4 := by
    have hrew : a ^ 4 = (a ^ 2) ^ 2 := by ring
    rw [hrew]
    positivity
  linarith

/-- Positive strange mass, positive GST tangent-square, and `ρ = m_u / m_d < 1` force `m_d - m_u > 0`. -/
theorem light_quark_isospin_splitting_pos (ms t rho : R)
    (hms : 0 < ms) (ht : 0 < t) (hrho : rho < 1) :
    0 < ms * t - rho * (ms * t) := by
  rw [(light_quark_isospin_splitting_identity ms t rho).1]
  have h1 : 0 < 1 - rho := by linarith
  positivity

/-- For `q₀ > 1` and `m_d > 0`, the Tier-1 Reeb reciprocal ratio `2 q₀ m_u = m_d` gives `m_d > m_u`. -/
theorem reeb_reciprocal_ratio_pos_splitting (q0 md mu : R)
    (hq0 : 1 < q0) (hmd : 0 < md) (h : 2 * q0 * mu = md) :
    0 < 2 * q0 * (md - mu) := by
  rw [reeb_reciprocal_ratio_splitting_exact q0 md mu h]
  have h1 : 0 < 2 * q0 - 1 := by linarith
  positivity

end QuarkMassOrdered

/-! ## §2. Exact `1S_{1/2}` Dirac-Cavity Scalar–Axial–Tensor Sum Rules & `Δm_np` Stability -/

section DiracCavityCharges

variable {R : Type*} [CommRing R]

/-- Relativistic `1S_{1/2}` Dirac-cavity charges from upper/lower radial norms `(G, F)`:
vector `Q_V = G + F`, cleared axial `3 Q_A = 3 G - F`, scalar `Q_S = G - F`,
and cleared tensor `3 Q_T = 3 G + F`. -/
def diracQV (G F : R) : R := G + F
def diracQA3 (G F : R) : R := 3 * G - F
def diracQS (G F : R) : R := G - F
def diracQT3 (G F : R) : R := 3 * G + F

/-- **Exact Dirac-Cavity Scalar–Axial Sum Rule:** `2 Q_S + Q_V = 3 Q_A`. -/
theorem dirac_cavity_scalar_axial_sum_rule (G F : R) :
    2 * diracQS G F + diracQV G F = diracQA3 G F := by
  unfold diracQS diracQV diracQA3
  ring

/-- **Exact Dirac-Cavity Tensor–Axial Sum Rule:** `2 (3 Q_T) = 3 Q_V + 3 Q_A`. -/
theorem dirac_cavity_tensor_axial_sum_rule (G F : R) :
    2 * diracQT3 G F = 3 * diracQV G F + diracQA3 G F := by
  unfold diracQT3 diracQV diracQA3
  ring

/-- **Exact Scalar–Tensor Midpoint Identity:** `3 Q_S + 3 Q_T = 2 (3 Q_A)`. -/
theorem dirac_cavity_scalar_tensor_average (G F : R) :
    3 * diracQS G F + diracQT3 G F = 2 * diracQA3 G F := by
  unfold diracQS diracQT3 diracQA3
  ring

end DiracCavityCharges

section DiracCavityOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Relativistic Charge Hierarchy (`Q_S < Q_A < Q_T < Q_V`):**
For any nonzero lower Dirac spinor component `F > 0`, cleared by `3`:
`3 Q_S < 3 Q_A < 3 Q_T < 3 Q_V`. -/
theorem dirac_cavity_charge_strict_ordering (G F : R) (hF : 0 < F) :
    3 * diracQS G F < diracQA3 G F ∧
      diracQA3 G F < diracQT3 G F ∧
      diracQT3 G F < 3 * diracQV G F := by
  unfold diracQS diracQA3 diracQT3 diracQV
  refine ⟨by linarith, by linarith, by linarith⟩

/-- **Two-Sector `Δm_np` Stability Criterion:**
`Δm_np = g_S (m_d - m_u) + ΔE_EM > 0` iff `-ΔE_EM < g_S (m_d - m_u)`. -/
theorem two_sector_np_stability_criterion (gS md mu dEem : R) :
    0 < gS * (md - mu) + dEem ↔ -dEem < gS * (md - mu) := by
  constructor <;> intro h <;> linarith

end DiracCavityOrdered

/-! ## §3. Exact 3-Flavor Neutrino Splitting Ratio, Geometric Seesaw & `0νββ` No-Cancellation -/

section NeutrinoSpectrumAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact 3-Flavor Neutrino Mass-Squared Splitting Ratio Identity:**
For `m₂ = r m₃` and `m₁ = ρ m₂ = ρ r m₃`,
`(m₃² - m₁²) · (r² (1 - ρ²)) = (m₂² - m₁²) · (1 - r² ρ²)`. -/
theorem neutrino_splitting_ratio_exact (m3 r rho : R) :
    (m3 ^ 2 - (rho * r * m3) ^ 2) * (r ^ 2 * (1 - rho ^ 2)) =
      ((r * m3) ^ 2 - (rho * r * m3) ^ 2) * (1 - r ^ 2 * rho ^ 2) := by
  ring

/-- **Exact Geometric Seesaw Cancellation (`m₁ : m₂ : m₃ = r² : r : 1`):**
At `ρ = r`, the factor `(1 - r²)` cancels out of `1 - r⁴ = (1 - r²)(1 + r²)`, yielding
`(m₃² - m₁²) · r² = (m₂² - m₁²) · (1 + r²)` (`Δm²₂₁ / Δm²₃₁ = r² / (1 + r²)`). -/
theorem geometric_seesaw_splitting_cancellation (m3 r : R) :
    (m3 ^ 2 - (r ^ 2 * m3) ^ 2) * r ^ 2 =
      ((r * m3) ^ 2 - (r ^ 2 * m3) ^ 2) * (1 + r ^ 2) := by
  ring

/-- **Cleared `F3` Bracket Geometric-Mean Identity:**
`(16 h²) (q₂² h²) = (4 h²)² q₂²`. -/
theorem f3_bracket_geometric_mean_exact (h q2 : R) :
    (16 * h ^ 2) * (q2 ^ 2 * h ^ 2) = (4 * h ^ 2) ^ 2 * q2 ^ 2 := by
  ring

end NeutrinoSpectrumAlgebra

section NeutrinoSpectrumOrdered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict `F3` Bracket Ordering (`q₂² = 4 + h²`, `h ≠ 0`):**
`16 h² < 4 h² q₂² < q₂⁴ h²`. -/
theorem f3_bracket_strict_order (h q2 : R) (hh : h ≠ 0) (hq2 : q2 ^ 2 = 4 + h ^ 2) :
    16 * h ^ 2 < 4 * h ^ 2 * q2 ^ 2 ∧ 4 * h ^ 2 * q2 ^ 2 < q2 ^ 4 * h ^ 2 := by
  have hh2 : 0 < h ^ 2 := sq_pos_of_ne_zero hh
  have hq2gt : 4 < q2 ^ 2 := by linarith
  have hq2pos : 0 < q2 ^ 2 := by linarith
  constructor
  · have hdiff : 4 * h ^ 2 * q2 ^ 2 - 16 * h ^ 2 = 4 * h ^ 2 * (q2 ^ 2 - 4) := by ring
    have hpos : 0 < 4 * h ^ 2 * (q2 ^ 2 - 4) := by
      have : 0 < q2 ^ 2 - 4 := by linarith
      positivity
    linarith
  · have hdiff : q2 ^ 4 * h ^ 2 - 4 * h ^ 2 * q2 ^ 2 = q2 ^ 2 * h ^ 2 * (q2 ^ 2 - 4) := by ring
    have hpos : 0 < q2 ^ 2 * h ^ 2 * (q2 ^ 2 - 4) := by
      have : 0 < q2 ^ 2 - 4 := by linarith
      positivity
    linarith

/-- **`0νββ` Normal-Ordering No-Cancellation Theorem:**
Whenever the solar term strictly dominates the sum of the lightest and reactor terms
(`t₂ > t₁ + t₃` with `t₁ ≥ 0, t₃ ≥ 0`), all four real Majorana phase combinations
`t₂ ± t₁ ± t₃` are bounded below by `t₂ - t₁ - t₃ > 0`, forbidding `m_{ββ} = 0`. -/
theorem m_bb_normal_ordering_no_cancellation (t1 t2 t3 : R)
    (ht1 : 0 ≤ t1) (ht3 : 0 ≤ t3) (hdom : t1 + t3 < t2) :
    0 < t2 - t1 - t3 ∧
      t2 - t1 - t3 ≤ t2 - t1 + t3 ∧
      t2 - t1 - t3 ≤ t2 + t1 - t3 ∧
      t2 - t1 - t3 ≤ t2 + t1 + t3 := by
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

end NeutrinoSpectrumOrdered

/-! ## §4. Concrete `ℤ` Non-Vacuity Witnesses & Master Capstone Package -/

/-- Explicit `ℤ` non-vacuity witnesses certifying every section is non-vacuously satisfiable. -/
theorem nonvacuity_int_witnesses :
    ((1 : ℤ) + 1 ^ 2) ^ 2 * (4 * 1 ^ 2) - (1 - 1 ^ 2) ^ 2 * (4 * 1 ^ 2) = 16 ∧
      2 * diracQS (3 : ℤ) 1 + diracQV 3 1 = diracQA3 3 1 ∧
      ((10 : ℤ) ^ 2 - (2 ^ 2 * 10) ^ 2) * 2 ^ 2 = ((2 * 10) ^ 2 - (2 ^ 2 * 10) ^ 2) * (1 + 2 ^ 2) ∧
      0 < (5 : ℤ) - 1 - 2 := by
  refine ⟨by norm_num, ?_, by norm_num, by norm_num⟩
  unfold diracQS diracQV diracQA3
  norm_num

/-- Master capstone package bundling unimodular-cup GST dominance, light-quark `m_d > m_u`
positivity, relativistic Dirac-cavity `Q_S < Q_A < Q_T < Q_V` ordering, exact geometric seesaw
`(1 - r²)` cancellation, and `0νββ` Normal-Ordering no-cancellation. -/
theorem light_top_quark_and_neutrino_mass_package {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (a ms t rho G F m3 r t1 t2 t3 : R)
    (ha : a ≠ 0) (hms : 0 < ms) (ht : 0 < t) (hrho : rho < 1)
    (hF : 0 < F) (ht1 : 0 ≤ t1) (ht3 : 0 ≤ t3) (hdom : t1 + t3 < t2) :
    (1 - a ^ 2) ^ 2 * (4 * a ^ 2) < (1 + a ^ 2) ^ 2 * (4 * a ^ 2) ∧
      0 < ms * t - rho * (ms * t) ∧
      (3 * diracQS G F < diracQA3 G F ∧ diracQA3 G F < diracQT3 G F ∧ diracQT3 G F < 3 * diracQV G F) ∧
      (m3 ^ 2 - (r ^ 2 * m3) ^ 2) * r ^ 2 = ((r * m3) ^ 2 - (r ^ 2 * m3) ^ 2) * (1 + r ^ 2) ∧
      0 < t2 - t1 - t3 :=
  ⟨
    unimodular_cup_tan_dominates_sin a ha,
    light_quark_isospin_splitting_pos ms t rho hms ht hrho,
    dirac_cavity_charge_strict_ordering G F hF,
    geometric_seesaw_splitting_cancellation m3 r,
    (m_bb_normal_ordering_no_cancellation t1 t2 t3 ht1 ht3 hdom).1
  ⟩

end QOU.StandardModel.LightTopQuarkAndNeutrinoMassBridge
