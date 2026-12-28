import Mathlib.Data.Real.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import QOU.Transcendental.MassTheory.VolumeIrrationalityStatements.CatalanConstantSeriesPos

/-!
# Wedderburn Mass Formula — Algebraic Weights, Constants, and Parameterized Mass Split

Algebraic / rational core of the three-invariant Wedderburn atomic mass formula:

* Closed-form baryon-level (`n = 3`) Wedderburn–Markov weights `w_sym = w_alt = 1 / [3]_q!` and
  `w_std = [2]_q² / [3]_q!`, their positivity for `q > 0`, and their sum identity.
* Rest masses `m_p`, `m_n`, `m_e` (arguments, no measured value stored), Catalan's constant
  `catalan_G` (an alias of the series `QOU.Transcendental.Volumes.catalanConstant`), and
  `alpha_bind = m_e * 8 * catalan_G`.
* Typeclass `HasHoefsmitData Z N`, `V_full`, and parameterized `bindingTermWith` /
  `wedderburnMassWith` for any extensive logarithm functional `logFn : ℝ → ℝ`.

The `Real.log` specialization (`bindingTerm`, `wedderburnMass`, `wedderburnMass_split`,
`wedderburnMass_succ_Z`, `wedderburnMass_succ_N`) lives in
`QOU.Transcendental.Confinement.WedderburnMassFormulaReal` (`epic qou-dk7p`).

## References
- [leitner2026] particle-interactions/wedderburn-mass-formula
- [wedderburn1908] https://doi.org/10.1112/plms/s2-6.1.77
- [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2
- [codata2022] https://doi.org/10.1103/RevModPhys.97.025002
-/

set_option autoImplicit false

namespace QOU.Interactions

open scoped BigOperators

/-! ## Physical constants (numerical defs, not opaques) -/

/-- The three rest masses that enter a neutral-atom mass. They are arguments of the formula: no
measured value is stored here. -/
structure RestMasses where
  /-- Proton rest mass. -/
  m_p : ℝ
  /-- Neutron rest mass. -/
  m_n : ℝ
  /-- Electron rest mass. -/
  m_e : ℝ

/-- Catalan's constant `G = ∑_{n ≥ 0} (-1)^n / (2n+1)^2`: a definitional alias of the one
series definition `QOU.Transcendental.Volumes.catalanConstant` (no decimal carrier). -/
-- Ref: [oeis-A006752] Decimal expansion of Catalan's constant — see folio/schema/references.ts
noncomputable def catalan_G : ℝ := QOU.Transcendental.Volumes.catalanConstant

/-- Binding scale `α = m_e · 8 G`. -/
noncomputable def alpha_bind (m_e : ℝ) : ℝ := m_e * 8 * catalan_G

/-! ## Hoefsmit-derived data (typeclass-supplied per `(Z, N)`) -/

/-- **Hoefsmit seminormal data — class-supplied per `(Z, N)`.** -/
class HasHoefsmitData (Z N : ℕ) where
  /-- Number of NF generators contributing to the binding term. -/
  numGenerators : ℕ
  /-- Standard-rep traced volume `V̂ᵢ^std = z·aᵢ + bᵢ`. -/
  V_std : ℕ → ℝ → ℝ
  /-- Symmetric eigenvalue product `λᵢ^sym = ∏ⱼ (cⱼ q + dⱼ)`. -/
  lambda_sym : ℕ → ℝ → ℝ
  /-- Alternating eigenvalue product `λᵢ^alt = ∏ⱼ (-cⱼ q⁻¹ + dⱼ)`. -/
  lambda_alt : ℕ → ℝ → ℝ

/-- Number of NF generators (accessor). -/
def numGenerators (Z N : ℕ) [h : HasHoefsmitData Z N] : ℕ := h.numGenerators

/-- Standard-rep traced volume (accessor). -/
def V_std (Z N : ℕ) [h : HasHoefsmitData Z N] : ℕ → ℝ → ℝ := h.V_std

/-- Symmetric eigenvalue product (accessor). -/
def lambda_sym (Z N : ℕ) [h : HasHoefsmitData Z N] : ℕ → ℝ → ℝ := h.lambda_sym

/-- Alternating eigenvalue product (accessor). -/
def lambda_alt (Z N : ℕ) [h : HasHoefsmitData Z N] : ℕ → ℝ → ℝ := h.lambda_alt

/-- **Vacuum Hoefsmit data** at `(Z, N) = (0, 0)`. -/
instance hasHoefsmitData_vacuum : HasHoefsmitData 0 0 where
  numGenerators := 0
  V_std := fun _ _ => 0
  lambda_sym := fun _ _ => 1
  lambda_alt := fun _ _ => 1

/-! ## Closed-form Wedderburn weights -/

/-- The `q`-integer `[2]_q = 1 + q`. -/
noncomputable def q_int_2 (q : ℝ) : ℝ := 1 + q

/-- The `q`-integer `[3]_q = 1 + q + q²`. -/
noncomputable def q_int_3 (q : ℝ) : ℝ := 1 + q + q^2

/-- The `q`-factorial `[3]_q! = (1 + q + q²)(1 + q)`. -/
noncomputable def q_fact_3 (q : ℝ) : ℝ := q_int_3 q * q_int_2 q

/-- Symmetric Wedderburn weight `w_sym = 1 / [3]_q!`. -/
noncomputable def w_sym (q : ℝ) : ℝ := 1 / q_fact_3 q

/-- Alternating Wedderburn weight `w_alt = 1 / [3]_q!`. -/
noncomputable def w_alt (q : ℝ) : ℝ := 1 / q_fact_3 q

/-- Standard Wedderburn weight `w_std = [2]_q² / [3]_q!`. -/
noncomputable def w_std (q : ℝ) : ℝ := (q_int_2 q)^2 / q_fact_3 q

/-! ## Positivity lemmas for the weights -/

/-- For `q > 0`, `[2]_q = 1 + q > 0`. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem q_int_2_pos {q : ℝ} (hq : 0 < q) : 0 < q_int_2 q := by
  unfold q_int_2; linarith

/-- For `q > 0`, `[3]_q = 1 + q + q² > 0`. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem q_int_3_pos {q : ℝ} (hq : 0 < q) : 0 < q_int_3 q := by
  unfold q_int_3
  have hq2 : 0 ≤ q^2 := sq_nonneg q
  linarith

/-- For `q > 0`, `[3]_q! = (1 + q + q²)(1 + q) > 0`. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem q_fact_3_pos {q : ℝ} (hq : 0 < q) : 0 < q_fact_3 q := by
  unfold q_fact_3
  exact mul_pos (q_int_3_pos hq) (q_int_2_pos hq)

/-- For `q > 0`, `[3]_q! ≠ 0`. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem q_fact_3_ne_zero {q : ℝ} (hq : 0 < q) : q_fact_3 q ≠ 0 :=
  ne_of_gt (q_fact_3_pos hq)

/-- For `q > 0`, the symmetric weight is strictly positive. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem w_sym_pos {q : ℝ} (hq : 0 < q) : 0 < w_sym q := by
  unfold w_sym
  exact one_div_pos.mpr (q_fact_3_pos hq)

/-- For `q > 0`, the alternating weight is strictly positive. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem w_alt_pos {q : ℝ} (hq : 0 < q) : 0 < w_alt q := by
  unfold w_alt
  exact one_div_pos.mpr (q_fact_3_pos hq)

/-- For `q > 0`, the standard weight is strictly positive. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem w_std_pos {q : ℝ} (hq : 0 < q) : 0 < w_std q := by
  unfold w_std
  have h2 : 0 < (q_int_2 q)^2 := by
    have := q_int_2_pos hq
    positivity
  exact div_pos h2 (q_fact_3_pos hq)

/-- The symmetric and alternating weights are equal (`1/[3]_q!`). -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem w_sym_eq_w_alt (q : ℝ) : w_sym q = w_alt q := by
  unfold w_sym w_alt; rfl

/-! ## Traced volume & parameterized mass split -/

/-- Full Wedderburn-weighted traced volume per generator `i`:
    `V̂ᵢ^full = w_sym · λᵢ^sym + w_std · V̂ᵢ^std + w_alt · λᵢ^alt`. -/
noncomputable def V_full (Z N : ℕ) [HasHoefsmitData Z N] (i : ℕ) (q : ℝ) : ℝ :=
  w_sym q * lambda_sym Z N i q
  + w_std q * V_std Z N i q
  + w_alt q * lambda_alt Z N i q

/-- Parameterized Wedderburn binding term `α · Σᵢ logFn |V̂ᵢ^full|` for an abstract logarithm map
`logFn : ℝ → ℝ`. -/
noncomputable def bindingTermWith (logFn : ℝ → ℝ) (m_e : ℝ) (Z N : ℕ) [HasHoefsmitData Z N]
    (q : ℝ) : ℝ :=
  alpha_bind m_e *
    ∑ i ∈ Finset.range (numGenerators Z N), logFn |V_full Z N i q|

/-- Parameterized Wedderburn neutral-atom mass. -/
noncomputable def wedderburnMassWith (logFn : ℝ → ℝ) (μ : RestMasses) (Z N : ℕ)
    [HasHoefsmitData Z N] (q : ℝ) : ℝ :=
  (Z : ℝ) * μ.m_p + (N : ℝ) * μ.m_n + (Z : ℝ) * μ.m_e + bindingTermWith logFn μ.m_e Z N q

theorem wedderburnMassWith_split (logFn : ℝ → ℝ) (μ : RestMasses) (Z N : ℕ)
    [HasHoefsmitData Z N] (q : ℝ) :
    wedderburnMassWith logFn μ Z N q
      = (Z : ℝ) * μ.m_p + (N : ℝ) * μ.m_n + (Z : ℝ) * μ.m_e
        + bindingTermWith logFn μ.m_e Z N q :=
  rfl

theorem wedderburnMassWith_succ_Z (logFn : ℝ → ℝ) (μ : RestMasses) (Z N : ℕ)
    [HasHoefsmitData Z N] [HasHoefsmitData (Z + 1) N] (q : ℝ) :
    wedderburnMassWith logFn μ (Z + 1) N q - wedderburnMassWith logFn μ Z N q
      = μ.m_p + μ.m_e
        + (bindingTermWith logFn μ.m_e (Z + 1) N q - bindingTermWith logFn μ.m_e Z N q) := by
  unfold wedderburnMassWith
  push_cast
  ring

theorem wedderburnMassWith_succ_N (logFn : ℝ → ℝ) (μ : RestMasses) (Z N : ℕ)
    [HasHoefsmitData Z N] [HasHoefsmitData Z (N + 1)] (q : ℝ) :
    wedderburnMassWith logFn μ Z (N + 1) q - wedderburnMassWith logFn μ Z N q
      = μ.m_n
        + (bindingTermWith logFn μ.m_e Z (N + 1) q - bindingTermWith logFn μ.m_e Z N q) := by
  unfold wedderburnMassWith
  push_cast
  ring

/-! ## Algebraic weight identities & constant positivity -/

/-- **Wedderburn weight identity at the baryon level.**
    `w_sym + w_std + w_alt = (2 + [2]_q²) / [3]_q!`. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem wedderburn_weights_sum (q : ℝ) (hq : q_fact_3 q ≠ 0) :
    w_sym q + w_std q + w_alt q
      = (2 + (q_int_2 q)^2) / q_fact_3 q := by
  unfold w_sym w_std w_alt
  rw [← add_div, ← add_div]
  congr 1
  ring

/-- **Wedderburn weights are strictly positive at any `q > 0`.** -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem wedderburn_weights_sum_pos {q : ℝ} (hq : 0 < q) :
    0 < w_sym q + w_std q + w_alt q := by
  have h1 := w_sym_pos hq
  have h2 := w_std_pos hq
  have h3 := w_alt_pos hq
  linarith

/-- Equal `q` gives equal Wedderburn weights. This is congruence only. That no
    parameter other than `q` enters is read off the definitions of `w_sym`,
    `w_std` and `w_alt`, which take `q` as their single argument. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem wedderburn_weights_q_only (q₁ q₂ : ℝ) (hq : q₁ = q₂) :
    (w_sym q₁, w_std q₁, w_alt q₁) = (w_sym q₂, w_std q₂, w_alt q₂) := by
  rw [hq]

/-- Catalan's constant is positive. The analytic argument (an even partial sum of the
alternating series is a lower bound) lives behind the boundary, in
`QOU.Transcendental.Volumes.catalanConstant_pos`. -/
-- Ref: [oeis-A006752]
theorem catalan_G_pos : 0 < catalan_G :=
  QOU.Transcendental.Volumes.catalanConstant_pos

/-- The binding scale is positive when the electron mass is. -/
-- Ref: [leitner2026] particle-interactions/wedderburn-mass-formula
theorem alpha_bind_pos {m_e : ℝ} (hme : 0 < m_e) : 0 < alpha_bind m_e := by
  unfold alpha_bind
  have hG : 0 < catalan_G := catalan_G_pos
  positivity

end QOU.Interactions
