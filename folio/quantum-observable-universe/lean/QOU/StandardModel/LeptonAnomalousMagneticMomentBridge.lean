import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Non-Circular Lepton Anomalous Magnetic Moments (`a_e`, `a_μ`, `a_τ`) — Stage-`T2` QED Perturbative Structure, QOU `α(q_0)` Propagation, & `a_μ^{HVP}` / `a_μ^{EW}` / Sweedler UV Bridge

Pure Stage-`T2` ring-first module (zero `sorry`, zero custom axioms, zero `Matrix`, zero `[Field]`,
zero `ℝ`/`ℂ`/`ℚ`, zero `Classical`, zero `by_contra`, zero `grind`, zero empirical literals, zero
global instances) proving the exact algebraic structure connecting QOU's zero-fit `α_EM(q_0)`,
custodial electroweak parameters `(v_EW, G_F, sin²θ_W)`, and Sweedler UV spectrum
`(M_{H_2}^{(2)}, M_{4C}^{(7)})` to the lepton anomalous magnetic moments `a_e`, `a_μ`, and `a_τ`:

1. **Universal QED Lepton-Flavor Equality & Exact Flavor Splitting**
   (`universal_qed_lepton_equality_and_flavor_splitting`):
   Over every `[CommRing R]`, the mass-independent QED core `aQEDUniv(x) = C_1 x + C_2 x^2 + C_3 x^3 + C_4 x^4`
   cancels identically in `a_μ - a_e`, `a_τ - a_μ`, and `a_τ - a_e`, leaving only flavor-dependent
   vacuum polarization, HVP, HLbL, EW, and heavy-UV terms scaling quadratically as `m_ℓ^2`.

2. **Exact Finite Difference, Tangent Elasticity, & Sub-Unit `α(q_0) → a_e` Contraction**
   (`qed_polynomial_exact_finite_difference_and_sub_unit_elasticity`):
   Over every `[CommRing R]`, proves exact cleared finite-difference and elasticity identities
   `x * aQEDUniv' - aQEDUniv = x^2 * (C_2 + 2 C_3 x + 3 C_4 x^2)`. Whenever `C_2 + 2 C_3 x + 3 C_4 x^2 < 0`,
   the logarithmic sensitivity satisfies `∂(ln a_e)/∂(ln α) < 1` strictly, contracting relative
   shifts in `α` onto strictly smaller relative shifts in `a_e`.

3. **Sub-unit elasticity on an interval** (`qed_sub_unit_elasticity_on_interval`):
   If `0 ≤ C_3`, `C_4 ≤ 0` and `C_2 + 2 C_3 x < 0` at one `x > 0`, then `y * aQEDUniv' < aQEDUniv`
   at every `0 < y ≤ x`. No numerical value of a coefficient or of `α` enters.

4. **Cleared 1-Loop Electroweak `a_ℓ^{EW, 1L}` Identity, Custodial Minimum, & F5 GQW Coupling**
   (`electroweak_one_loop_cleared_identity_and_custodial_minimum`):
   Proves `24 π^2 √2 a_ℓ^{EW,1L} = G_F m_ℓ^2 (5 + (1 - 4 s_W^2)^2)` and, eliminating `(G_F, √2)`
   via `G_F √2 v_EW^2 = 1` and `(√2)^2 = 2`, the square-root-free identity
   `48 π^2 v_EW^2 a_ℓ^{EW,1L} = m_ℓ^2 (5 + (1 - 4 s_W^2)^2)`. Proves the custodial minimum
   `5 ≤ 5 + (1 - 4 s_W^2)^2` (attained uniquely at `4 s_W^2 = 1`), upper bound `< 6` for
   `0 < s_W^2 < 1/2`, exact lepton `m_ℓ^2` scaling, and F5 GQW substitution
   `6 A_Z (1 - 4 s_W^2) = 109 t_F - 3 A_Z`.

5. **Two-sided bound for the 1-loop electroweak term** (`electroweak_one_loop_two_sided_bound`):
   `5 m^2 ≤ 48 π^2 v_EW^2 a^{EW,1L} < 6 m^2` for every `0 < s_W^2 < 1/2`.

6. **Leading HVP quadratic flavor hierarchy** (`hvp_hadronic_scaling_and_flavor_hierarchy_law`):
   `N m_e < m_μ` implies `N^2 a_e^{HVP} < a_μ^{HVP}`, for every `N ≥ 0`.

7. **Sweedler UV suppression** (`sweedler_heavy_bsm_suppression_mh2_and_m4c`):
   For every `q > 1` with `s_0 = q^2 - 1`, `M_{H_2} s_0^2 = M_Z` and `M_{4C} s_0^7 = M_Z`:
   `M_{4C} s_0^5 = M_{H_2}`, `Δa^{4C} = s_0^{10} Δa^{H_2}`, `M_Z^2 Δa^{H_2} = s_0^4 C m^2` and
   `M_Z^2 Δa^{4C} = s_0^{14} C m^2`; if `s_0 < 1` then `M_Z < M_{H_2} < M_{4C}`.

8. **3-generation quadratic ladder** (`lepton_flavor_tau_scaling_and_uv_sensitivity_ratio`):
   `N_1 m_e < m_μ` and `N_2 m_μ < m_τ` give `N_1^2 Δ_e < Δ_μ`, `N_2^2 Δ_μ < Δ_τ` and
   `(N_1 N_2)^2 Δ_e < Δ_τ`.

9. **`§3b-cond` premise bundle** (`LeptonAnomalousMagneticMomentPremise`, zero global instances)
   and its joint consequences (`lepton_anomalous_magnetic_moment_capstone`).

10. **The premise is inhabited** (`leptonAnomalousMagneticMomentPremise_nonempty`) over every ordered
    commutative ring containing `1/2`, a square root of `2`, and some `q` with `1 < q`, `q^2 < 2`.

No theorem below takes a hypothesis read off the numerical value of `q_0`, of `α`, or of a measured
mass. The evaluations at the input `q_0` are in the audit note.
-/

set_option autoImplicit false

namespace QOU.StandardModel.LeptonAnomalousMagneticMomentBridge

/-! ## Section 1: Pure `[CommRing R]` QED Polynomial Core, Flavor Splitting, & Electroweak Algebra -/

section RingAlgebra

variable {R : Type*} [CommRing R]

/-- Mass-independent 4-loop QED polynomial core `a_ℓ^{univ}(x) = C_1 x + C_2 x^2 + C_3 x^3 + C_4 x^4`
in `x = α / π`. -/
def aQEDUniv (C1 C2 C3 C4 x : R) : R :=
  C1 * x + C2 * x ^ 2 + C3 * x ^ 3 + C4 * x ^ 4

/-- Formal derivative `a'_ℓ^{univ}(x) = C_1 + 2 C_2 x + 3 C_3 x^2 + 4 C_4 x^3`. -/
def aQEDUnivDeriv (C1 C2 C3 C4 x : R) : R :=
  C1 + 2 * C2 * x + 3 * C3 * x ^ 2 + 4 * C4 * x ^ 3

/-- Full lepton anomalous magnetic moment decomposition into universal QED core plus
flavor-dependent vacuum polarization, HVP, HLbL, EW, and heavy-BSM contributions. -/
def aLeptonTotal (aUniv dVP dHVP dHLbL dEW dBSM : R) : R :=
  aUniv + dVP + dHVP + dHLbL + dEW + dBSM

/-- 1-loop electroweak weak-mixing-angle polynomial factor `5 + (1 - 4 sin²θ_W)^2`
(cleared numerator of `5/3 + (1/3)(1 - 4 sin²θ_W)^2`). -/
def ewAngleFactor (s2 : R) : R :=
  5 + (1 - 4 * s2) ^ 2

/-- **Theorem 1 (Universal QED Lepton-Flavor Equality & Exact Flavor-Splitting Cancellation).**
Over EVERY `[CommRing R]`:
1. The universal QED core `aQEDUniv C1 C2 C3 C4 x` is identically equal across `e, μ, τ`, so it
   cancels identically in `a_μ - a_e`, `a_τ - a_μ`, and `a_τ - a_e`.
2. Any quadratic mass-scaled contribution `Δ_ℓ = κ * m_ℓ^2` obeys the exact cleared ratio laws
   `m_e^2 * Δ_μ = m_μ^2 * Δ_e`, `m_μ^2 * Δ_τ = m_τ^2 * Δ_μ`, and
   `(m_μ^2 - m_e^2) * Δ_e = m_e^2 * (Δ_μ - Δ_e)`. -/
theorem universal_qed_lepton_equality_and_flavor_splitting
    (C1 C2 C3 C4 x : R)
    (dVP_e dHVP_e dHLbL_e dEW_e dBSM_e : R)
    (dVP_mu dHVP_mu dHLbL_mu dEW_mu dBSM_mu : R)
    (dVP_tau dHVP_tau dHLbL_tau dEW_tau dBSM_tau : R)
    (κ m_e m_mu m_tau : R) :
    let aU := aQEDUniv C1 C2 C3 C4 x
    aLeptonTotal aU dVP_mu dHVP_mu dHLbL_mu dEW_mu dBSM_mu -
      aLeptonTotal aU dVP_e dHVP_e dHLbL_e dEW_e dBSM_e =
      (dVP_mu - dVP_e) + (dHVP_mu - dHVP_e) + (dHLbL_mu - dHLbL_e) +
      (dEW_mu - dEW_e) + (dBSM_mu - dBSM_e) ∧
    aLeptonTotal aU dVP_tau dHVP_tau dHLbL_tau dEW_tau dBSM_tau -
      aLeptonTotal aU dVP_mu dHVP_mu dHLbL_mu dEW_mu dBSM_mu =
      (dVP_tau - dVP_mu) + (dHVP_tau - dHVP_mu) + (dHLbL_tau - dHLbL_mu) +
      (dEW_tau - dEW_mu) + (dBSM_tau - dBSM_mu) ∧
    m_e ^ 2 * (κ * m_mu ^ 2) = m_mu ^ 2 * (κ * m_e ^ 2) ∧
    m_mu ^ 2 * (κ * m_tau ^ 2) = m_tau ^ 2 * (κ * m_mu ^ 2) ∧
    (m_mu ^ 2 - m_e ^ 2) * (κ * m_e ^ 2) = m_e ^ 2 * (κ * m_mu ^ 2 - κ * m_e ^ 2) := by
  dsimp only [aLeptonTotal]
  refine ⟨by ring, by ring, by ring, by ring, by ring⟩

/-- Exact cleared polynomial finite-difference & elasticity identities over `[CommRing R]`. -/
lemma qed_finite_difference_and_elasticity_identities (C1 C2 C3 C4 x dx : R) :
    aQEDUniv C1 C2 C3 C4 (x + dx) - aQEDUniv C1 C2 C3 C4 x =
      dx * (C1 + C2 * (2 * x + dx) + C3 * (3 * x ^ 2 + 3 * x * dx + dx ^ 2) +
        C4 * (4 * x ^ 3 + 6 * x ^ 2 * dx + 4 * x * dx ^ 2 + dx ^ 3)) ∧
    x * aQEDUnivDeriv C1 C2 C3 C4 x - aQEDUniv C1 C2 C3 C4 x =
      x ^ 2 * (C2 + 2 * C3 * x + 3 * C4 * x ^ 2) ∧
    x * (aQEDUniv C1 C2 C3 C4 (x + dx) - aQEDUniv C1 C2 C3 C4 x) -
      dx * aQEDUniv C1 C2 C3 C4 x =
      x * dx * (x + dx) *
        (C2 + C3 * (2 * x + dx) + C4 * (3 * x ^ 2 + 3 * x * dx + dx ^ 2)) := by
  unfold aQEDUniv aQEDUnivDeriv
  refine ⟨by ring, by ring, by ring⟩

/-- Exact cleared inverse-coupling propagation: if `x_1 * A_1 * π = 1` and `x_2 * A_2 * π = 1`,
then `A_1 * (x_1 - x_2) = x_2 * (A_2 - A_1)` and `A_2 * (x_1 - x_2) = x_1 * (A_2 - A_1)`. -/
lemma inverse_alpha_shift_cleared (x1 x2 A1 A2 pi_val : R)
    (h1 : x1 * A1 * pi_val = 1) (h2 : x2 * A2 * pi_val = 1) :
    (A1 * (x1 - x2) - x2 * (A2 - A1)) * pi_val = 0 ∧
    (A2 * (x1 - x2) - x1 * (A2 - A1)) * pi_val = 0 := by
  constructor
  · linear_combination h1 - h2
  · linear_combination h1 - h2

end RingAlgebra

/-! ## Section 2: Strictly Ordered `[CommRing R]` Elasticity, QED, EW, HVP & Sweedler Theorems -/

section OrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (Exact QED Sensitivity Jacobian, Sub-Unit Elasticity, & `α(q_0) → a_e` Contraction).**
Over EVERY strictly ordered `[CommRing R]`:
1. Tangent sub-unit elasticity: if `0 < x` and `C2 + 2 * C3 * x + 3 * C4 * x^2 < 0`, then
   `x * aQEDUnivDeriv C1 C2 C3 C4 x < aQEDUniv C1 C2 C3 C4 x` strictly (`∂(ln a_e)/∂(ln α) < 1`).
2. Secant sub-unit contraction: if `0 < x`, `0 < dx`, and
   `C2 + C3 * (2 * x + dx) + C4 * (3 * x^2 + 3 * x * dx + dx^2) < 0`, then
   `x * (aQEDUniv (x + dx) - aQEDUniv x) < dx * aQEDUniv x` strictly — so the relative shift in
   `a_e` is strictly smaller than the relative shift `dx / x = δα / α`!
3. Inverse-coupling propagation: if `x1 * A1 * pi_val = 1`, `x2 * A2 * pi_val = 1`, `0 < pi_val`,
   then `A1 * (x1 - x2) = x2 * (A2 - A1)` and `A2 * (x1 - x2) = x1 * (A2 - A1)`. -/
theorem qed_polynomial_exact_finite_difference_and_sub_unit_elasticity
    (C1 C2 C3 C4 x dx x1 x2 A1 A2 pi_val : R)
    (hx_pos : 0 < x) (hdx_pos : 0 < dx)
    (htan_neg : C2 + 2 * C3 * x + 3 * C4 * x ^ 2 < 0)
    (hsec_neg : C2 + C3 * (2 * x + dx) + C4 * (3 * x ^ 2 + 3 * x * dx + dx ^ 2) < 0)
    (hpi_pos : 0 < pi_val)
    (hinv1 : x1 * A1 * pi_val = 1) (hinv2 : x2 * A2 * pi_val = 1) :
    x * aQEDUnivDeriv C1 C2 C3 C4 x < aQEDUniv C1 C2 C3 C4 x ∧
    x * (aQEDUniv C1 C2 C3 C4 (x + dx) - aQEDUniv C1 C2 C3 C4 x) <
      dx * aQEDUniv C1 C2 C3 C4 x ∧
    A1 * (x1 - x2) = x2 * (A2 - A1) ∧
    A2 * (x1 - x2) = x1 * (A2 - A1) := by
  have hid := qed_finite_difference_and_elasticity_identities C1 C2 C3 C4 x dx
  have htan : x * aQEDUnivDeriv C1 C2 C3 C4 x < aQEDUniv C1 C2 C3 C4 x := by
    have hx2 : 0 < x ^ 2 := pow_pos hx_pos 2
    have hneg : x ^ 2 * (C2 + 2 * C3 * x + 3 * C4 * x ^ 2) < 0 :=
      mul_neg_of_pos_of_neg hx2 htan_neg
    linarith only [hid.2.1, hneg]
  have hsec : x * (aQEDUniv C1 C2 C3 C4 (x + dx) - aQEDUniv C1 C2 C3 C4 x) <
      dx * aQEDUniv C1 C2 C3 C4 x := by
    have hfac : 0 < x * dx * (x + dx) :=
      mul_pos (mul_pos hx_pos hdx_pos) (add_pos hx_pos hdx_pos)
    have hneg : x * dx * (x + dx) *
        (C2 + C3 * (2 * x + dx) + C4 * (3 * x ^ 2 + 3 * x * dx + dx ^ 2)) < 0 :=
      mul_neg_of_pos_of_neg hfac hsec_neg
    linarith only [hid.2.2, hneg]
  have hinv := inverse_alpha_shift_cleared x1 x2 A1 A2 pi_val hinv1 hinv2
  have hpi_ne : pi_val ≠ 0 := ne_of_gt hpi_pos
  have hprop1 : A1 * (x1 - x2) = x2 * (A2 - A1) := by
    rcases mul_eq_zero.mp hinv.1 with h0 | hpi0
    · exact sub_eq_zero.mp h0
    · exact absurd hpi0 hpi_ne
  have hprop2 : A2 * (x1 - x2) = x1 * (A2 - A1) := by
    rcases mul_eq_zero.mp hinv.2 with h0 | hpi0
    · exact sub_eq_zero.mp h0
    · exact absurd hpi0 hpi_ne
  exact ⟨htan, hsec, hprop1, hprop2⟩

/-- **Theorem 3 (Sub-unit elasticity on an interval).**
Suppose `0 < x`, `0 ≤ C3`, `C4 ≤ 0` and `C2 + 2 * C3 * x < 0`. Then for every `0 < y ≤ x` the
tangent condition `C2 + 2 * C3 * y + 3 * C4 * y^2 < 0` holds and `y * a'(y) < a(y)`, that is
`∂(ln a)/∂(ln α) < 1` wherever `a > 0`. -/
theorem qed_sub_unit_elasticity_on_interval
    (C1 C2 C3 C4 x : R)
    (hC3 : 0 ≤ C3) (hC4 : C4 ≤ 0) (hx : C2 + 2 * C3 * x < 0) :
    ∀ y : R, 0 < y → y ≤ x →
      C2 + 2 * C3 * y + 3 * C4 * y ^ 2 < 0 ∧
      y * aQEDUnivDeriv C1 C2 C3 C4 y < aQEDUniv C1 C2 C3 C4 y := by
  intro y hy hyx
  have hy2 : 0 < y ^ 2 := pow_pos hy 2
  have h1 : C3 * y ≤ C3 * x := mul_le_mul_of_nonneg_left hyx hC3
  have h2 : C4 * y ^ 2 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg hC4 (le_of_lt hy2)
  have htan : C2 + 2 * C3 * y + 3 * C4 * y ^ 2 < 0 := by linarith only [hx, h1, h2]
  have hid := (qed_finite_difference_and_elasticity_identities C1 C2 C3 C4 y 0).2.1
  have hneg := mul_neg_of_pos_of_neg hy2 htan
  exact ⟨htan, by linarith only [hid, hneg]⟩

/-- **Theorem 4 (Cleared 1-Loop Electroweak `a_ℓ^{EW, 1L}` Identity, Custodial Minimum,
Lepton-Flavor Scaling, & F5 GQW Coupling).**
Over EVERY strictly ordered `[CommRing R]`:
1. Eliminating `(G_F, √2)` via `G_F * sqrt2 * v_EW^2 = 1` and `sqrt2^2 = 2` turns
   `24 * pi2 * sqrt2 * aEW = G_F * m^2 * ewAngleFactor s2` into the square-root-free polynomial law
   `48 * pi2 * v_EW^2 * aEW = m^2 * ewAngleFactor s2`.
2. Custodial weak-angle minimum: `5 ≤ ewAngleFactor s2`, with `ewAngleFactor s2 = 5 ↔ 4 * s2 = 1`;
   and for `0 < s2` with `2 * s2 < 1`, `ewAngleFactor s2 < 6`.
3. Exact lepton-flavor `m_ℓ^2` scaling & hierarchy (`0 < aEW_e < aEW_μ < aEW_τ` for `0 < m_e < m_μ < m_τ`).
4. F5 GQW substitution: `24 * A_Z * s2 = 9 * A_Z - 109 * t_F` implies
   `6 * A_Z * (1 - 4 * s2) = 109 * t_F - 3 * A_Z`. -/
theorem electroweak_one_loop_cleared_identity_and_custodial_minimum
    (pi2 sqrt2 GF vEW s2 A_Z t_F m_e m_mu m_tau aEW_e aEW_mu aEW_tau : R)
    (hpi2_pos : 0 < pi2) (hv_pos : 0 < vEW)
    (hsqrt2_sq : sqrt2 ^ 2 = 2) (hGF_v : GF * sqrt2 * vEW ^ 2 = 1)
    (he : 24 * pi2 * sqrt2 * aEW_e = GF * m_e ^ 2 * ewAngleFactor s2)
    (hmu : 24 * pi2 * sqrt2 * aEW_mu = GF * m_mu ^ 2 * ewAngleFactor s2)
    (htau : 24 * pi2 * sqrt2 * aEW_tau = GF * m_tau ^ 2 * ewAngleFactor s2)
    (hs2_lo : 0 < s2) (hs2_hi : 2 * s2 < 1)
    (hGQW : 24 * A_Z * s2 = 9 * A_Z - 109 * t_F)
    (hme_pos : 0 < m_e) (he_mu : m_e < m_mu) (hmu_tau : m_mu < m_tau) :
    48 * pi2 * vEW ^ 2 * aEW_mu = m_mu ^ 2 * ewAngleFactor s2 ∧
    5 ≤ ewAngleFactor s2 ∧
    (ewAngleFactor s2 = 5 ↔ 4 * s2 = 1) ∧
    ewAngleFactor s2 < 6 ∧
    m_e ^ 2 * aEW_mu = m_mu ^ 2 * aEW_e ∧
    m_mu ^ 2 * aEW_tau = m_tau ^ 2 * aEW_mu ∧
    (0 < aEW_e ∧ aEW_e < aEW_mu ∧ aEW_mu < aEW_tau) ∧
    6 * A_Z * (1 - 4 * s2) = 109 * t_F - 3 * A_Z := by
  have hden_pos : 0 < 48 * pi2 * vEW ^ 2 :=
    mul_pos (mul_pos (by norm_num) hpi2_pos) (pow_pos hv_pos 2)
  have hden_ne : 48 * pi2 * vEW ^ 2 ≠ 0 := ne_of_gt hden_pos
  have hcancel_v : ∀ m a : R, 24 * pi2 * sqrt2 * a = GF * m ^ 2 * ewAngleFactor s2 →
      48 * pi2 * vEW ^ 2 * a = m ^ 2 * ewAngleFactor s2 := by
    intro m a ha
    have hmul : (48 * pi2 * vEW ^ 2 * a - m ^ 2 * ewAngleFactor s2) * 1 = 0 := by
      have hsq : GF * sqrt2 * (24 * pi2 * sqrt2 * a) = GF * sqrt2 * (GF * m ^ 2 * ewAngleFactor s2) :=
        congrArg (fun t => GF * sqrt2 * t) ha
      -- Multiply `ha` by `sqrt2 * vEW^2` directly!
      have h1 : sqrt2 * vEW ^ 2 * (24 * pi2 * sqrt2 * a) =
          sqrt2 * vEW ^ 2 * (GF * m ^ 2 * ewAngleFactor s2) :=
        congrArg (fun t => sqrt2 * vEW ^ 2 * t) ha
      linear_combination h1 - (24 * pi2 * vEW ^ 2 * a) * hsqrt2_sq +
        (m ^ 2 * ewAngleFactor s2) * hGF_v
    rw [mul_one] at hmul
    exact sub_eq_zero.mp hmul
  have hv_e := hcancel_v m_e aEW_e he
  have hv_mu := hcancel_v m_mu aEW_mu hmu
  have hv_tau := hcancel_v m_tau aEW_tau htau
  have hmin : 5 ≤ ewAngleFactor s2 := by
    unfold ewAngleFactor
    have hsq : 0 ≤ (1 - 4 * s2) ^ 2 := sq_nonneg (1 - 4 * s2)
    linarith only [hsq]
  have hmin_iff : ewAngleFactor s2 = 5 ↔ 4 * s2 = 1 := by
    unfold ewAngleFactor
    constructor
    · intro h
      have hsq0 : (1 - 4 * s2) ^ 2 = 0 := by linarith only [h]
      have h0 : 1 - 4 * s2 = 0 := by
        have hmul0 : (1 - 4 * s2) * (1 - 4 * s2) = 0 := by rw [← sq]; exact hsq0
        rcases mul_eq_zero.mp hmul0 with h1 | h1 <;> exact h1
      linarith only [h0]
    · intro h
      have h0 : 1 - 4 * s2 = 0 := by linarith only [h]
      rw [h0]; ring
  have hlt6 : ewAngleFactor s2 < 6 := by
    unfold ewAngleFactor
    have h1 : (1 - 4 * s2) ^ 2 < 1 := by
      have hdiff : 1 - (1 - 4 * s2) ^ 2 = 8 * s2 * (1 - 2 * s2) := by ring
      have hpos : 0 < 8 * s2 * (1 - 2 * s2) :=
        mul_pos (mul_pos (by norm_num) hs2_lo) (by linarith only [hs2_hi])
      linarith only [hdiff, hpos]
    linarith only [h1]
  have hrat_emu : m_e ^ 2 * aEW_mu = m_mu ^ 2 * aEW_e := by
    have h1 : (48 * pi2 * vEW ^ 2) * (m_e ^ 2 * aEW_mu - m_mu ^ 2 * aEW_e) = 0 := by
      linear_combination m_e ^ 2 * hv_mu - m_mu ^ 2 * hv_e
    rcases mul_eq_zero.mp h1 with hd | hz
    · exact absurd hd hden_ne
    · exact sub_eq_zero.mp hz
  have hrat_mutau : m_mu ^ 2 * aEW_tau = m_tau ^ 2 * aEW_mu := by
    have h1 : (48 * pi2 * vEW ^ 2) * (m_mu ^ 2 * aEW_tau - m_tau ^ 2 * aEW_mu) = 0 := by
      linear_combination m_mu ^ 2 * hv_tau - m_tau ^ 2 * hv_mu
    rcases mul_eq_zero.mp h1 with hd | hz
    · exact absurd hd hden_ne
    · exact sub_eq_zero.mp hz
  have hf_pos : 0 < ewAngleFactor s2 := by linarith only [hmin]
  have hae_pos : 0 < aEW_e := by
    have hprod : 0 < 48 * pi2 * vEW ^ 2 * aEW_e := by
      rw [hv_e]; exact mul_pos (pow_pos hme_pos 2) hf_pos
    exact pos_of_mul_pos_right hprod (le_of_lt hden_pos)
  have hmu_pos : 0 < m_mu := lt_trans hme_pos he_mu
  have htau_pos : 0 < m_tau := lt_trans hmu_pos hmu_tau
  have he_lt_mu : aEW_e < aEW_mu := by
    have hsq : m_e ^ 2 < m_mu ^ 2 := by
      have hd : m_mu ^ 2 - m_e ^ 2 = (m_mu - m_e) * (m_mu + m_e) := by ring
      have hp : 0 < (m_mu - m_e) * (m_mu + m_e) :=
        mul_pos (sub_pos.mpr he_mu) (add_pos hmu_pos hme_pos)
      linarith only [hd, hp]
    have h1 : 48 * pi2 * vEW ^ 2 * aEW_e < 48 * pi2 * vEW ^ 2 * aEW_mu := by
      rw [hv_e, hv_mu]; exact mul_lt_mul_of_pos_right hsq hf_pos
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hden_pos)
  have hmu_lt_tau : aEW_mu < aEW_tau := by
    have hsq : m_mu ^ 2 < m_tau ^ 2 := by
      have hd : m_tau ^ 2 - m_mu ^ 2 = (m_tau - m_mu) * (m_tau + m_mu) := by ring
      have hp : 0 < (m_tau - m_mu) * (m_tau + m_mu) :=
        mul_pos (sub_pos.mpr hmu_tau) (add_pos htau_pos hmu_pos)
      linarith only [hd, hp]
    have h1 : 48 * pi2 * vEW ^ 2 * aEW_mu < 48 * pi2 * vEW ^ 2 * aEW_tau := by
      rw [hv_mu, hv_tau]; exact mul_lt_mul_of_pos_right hsq hf_pos
    exact lt_of_mul_lt_mul_left h1 (le_of_lt hden_pos)
  have hgqw_sub : 6 * A_Z * (1 - 4 * s2) = 109 * t_F - 3 * A_Z := by
    linear_combination -hGQW
  exact ⟨hv_mu, hmin, hmin_iff, hlt6, hrat_emu, hrat_mutau,
    ⟨hae_pos, he_lt_mu, hmu_lt_tau⟩, hgqw_sub⟩

/-- **Theorem 5 (Two-sided bound for the 1-loop electroweak term).**
If `48 * π^2 * v_EW^2 * aEW = m^2 * ewAngleFactor s2` with `0 < m` and `0 < s2 < 1/2`, then
`5 * m^2 ≤ 48 * π^2 * v_EW^2 * aEW < 6 * m^2`; the lower bound is attained exactly at `4 * s2 = 1`. -/
theorem electroweak_one_loop_two_sided_bound
    (pi_val vEW m s2 aEW : R)
    (hm : 0 < m) (hs2_lo : 0 < s2) (hs2_hi : 2 * s2 < 1)
    (hEW : 48 * pi_val ^ 2 * vEW ^ 2 * aEW = m ^ 2 * ewAngleFactor s2) :
    5 * m ^ 2 ≤ 48 * pi_val ^ 2 * vEW ^ 2 * aEW ∧
    48 * pi_val ^ 2 * vEW ^ 2 * aEW < 6 * m ^ 2 ∧
    (48 * pi_val ^ 2 * vEW ^ 2 * aEW = 5 * m ^ 2 ↔ 4 * s2 = 1) := by
  have hm2 : 0 < m ^ 2 := pow_pos hm 2
  have e1 : m ^ 2 * ewAngleFactor s2 = 5 * m ^ 2 + m ^ 2 * (1 - 4 * s2) ^ 2 := by
    unfold ewAngleFactor; ring
  have e2 : 6 * m ^ 2 - m ^ 2 * ewAngleFactor s2 = m ^ 2 * (8 * s2 * (1 - 2 * s2)) := by
    unfold ewAngleFactor; ring
  have h1 : 0 ≤ m ^ 2 * (1 - 4 * s2) ^ 2 := mul_nonneg (le_of_lt hm2) (sq_nonneg _)
  have h2 : 0 < m ^ 2 * (8 * s2 * (1 - 2 * s2)) :=
    mul_pos hm2 (mul_pos (mul_pos (by norm_num) hs2_lo) (by linarith only [hs2_hi]))
  rw [hEW]
  refine ⟨by linarith only [e1, h1], by linarith only [e2, h2], fun h => ?_, fun h => ?_⟩
  · have h0 : m ^ 2 * (1 - 4 * s2) ^ 2 = 0 := by linarith only [e1, h]
    rcases mul_eq_zero.mp h0 with hz | hz
    · exact absurd hz (ne_of_gt hm2)
    · have : (1 - 4 * s2) * (1 - 4 * s2) = 0 := by rw [← sq]; exact hz
      rcases mul_eq_zero.mp this with h3 | h3 <;> linarith only [h3]
  · have h0 : 1 - 4 * s2 = 0 := by linarith only [h]
    rw [e1, h0]; ring

/-- **Theorem 6 (Leading HVP quadratic flavor hierarchy).**
Given the leading dispersion-kernel relation `m_e^2 * aHVP_μ = m_μ^2 * aHVP_e + m_e^2 * δ_K` with
`0 < m_e`, `0 < aHVP_e` and `0 ≤ δ_K`: for every `N ≥ 0` with `N * m_e < m_μ`,
`N^2 * aHVP_e < aHVP_μ`. -/
theorem hvp_hadronic_scaling_and_flavor_hierarchy_law
    (m_e m_mu aHVP_e aHVP_mu δ_K N : R)
    (hme_pos : 0 < m_e) (hN : 0 ≤ N) (hmu_gt : N * m_e < m_mu)
    (ha_e_pos : 0 < aHVP_e) (hδ_nn : 0 ≤ δ_K)
    (hKernel : m_e ^ 2 * aHVP_mu = m_mu ^ 2 * aHVP_e + m_e ^ 2 * δ_K) :
    N ^ 2 * aHVP_e < aHVP_mu := by
  have hme2_pos : 0 < m_e ^ 2 := pow_pos hme_pos 2
  have hsq : (N * m_e) ^ 2 < m_mu ^ 2 :=
    pow_lt_pow_left₀ hmu_gt (mul_nonneg hN (le_of_lt hme_pos)) (by decide)
  have h1 : (N * m_e) ^ 2 * aHVP_e < m_mu ^ 2 * aHVP_e := mul_lt_mul_of_pos_right hsq ha_e_pos
  have h2 : 0 ≤ m_e ^ 2 * δ_K := mul_nonneg (le_of_lt hme2_pos) hδ_nn
  have hrew : (N * m_e) ^ 2 * aHVP_e = m_e ^ 2 * (N ^ 2 * aHVP_e) := by ring
  have hmul : m_e ^ 2 * (N ^ 2 * aHVP_e) < m_e ^ 2 * aHVP_mu := by
    linarith only [hKernel, h1, h2, hrew]
  exact lt_of_mul_lt_mul_left hmul (le_of_lt hme2_pos)

/-- **Theorem 7 (Sweedler UV suppression of heavy contributions, for every `q > 1`).**
Let `s0 = q^2 - 1`, `0 < M_Z`, `M_{H_2} * s0^2 = M_Z`, `M_{4C} * s0^7 = M_Z`, and let two heavy
contributions share the loop coupling `C`: `M_{H_2}^2 * dH2 = C * m^2`, `M_{4C}^2 * d4C = C * m^2`.
1. `M_{4C} * s0^5 = M_{H_2}` and `d4C = s0^10 * dH2`;
2. in units of `M_Z`: `M_Z^2 * dH2 = s0^4 * (C * m^2)` and `M_Z^2 * d4C = s0^14 * (C * m^2)`;
3. if `s0 < 1` then `M_Z < M_{H_2} < M_{4C}`. -/
theorem sweedler_heavy_bsm_suppression_mh2_and_m4c
    (q s0 M_Z M_H2 M_4C m C dH2 d4C : R)
    (hs0_def : s0 = q ^ 2 - 1) (hq1 : 1 < q) (hMZ : 0 < M_Z)
    (hMH2 : M_H2 * s0 ^ 2 = M_Z) (hM4C : M_4C * s0 ^ 7 = M_Z)
    (hOp_H2 : M_H2 ^ 2 * dH2 = C * m ^ 2) (hOp_4C : M_4C ^ 2 * d4C = C * m ^ 2) :
    M_4C * s0 ^ 5 = M_H2 ∧
    d4C = s0 ^ 10 * dH2 ∧
    M_Z ^ 2 * dH2 = s0 ^ 4 * (C * m ^ 2) ∧
    M_Z ^ 2 * d4C = s0 ^ 14 * (C * m ^ 2) ∧
    (s0 < 1 → M_Z < M_H2 ∧ M_H2 < M_4C) := by
  have hs0_pos : 0 < s0 := by
    have e : s0 = (q - 1) * (q + 1) := by rw [hs0_def]; ring
    rw [e]; exact mul_pos (by linarith only [hq1]) (by linarith only [hq1])
  have pos_left : ∀ {a b : R}, 0 < b → 0 < a * b → 0 < a := fun hb hab =>
    pos_of_mul_pos_left hab (le_of_lt hb)
  have hH2_pos : 0 < M_H2 := pos_left (pow_pos hs0_pos 2) (by rw [hMH2]; exact hMZ)
  have h4C_pos : 0 < M_4C := pos_left (pow_pos hs0_pos 7) (by rw [hM4C]; exact hMZ)
  have hM_rel : M_4C * s0 ^ 5 = M_H2 := by
    have h1 : (M_4C * s0 ^ 5 - M_H2) * s0 ^ 2 = 0 := by linear_combination hM4C - hMH2
    rcases mul_eq_zero.mp h1 with hz | hs0z
    · exact sub_eq_zero.mp hz
    · exact absurd hs0z (ne_of_gt (pow_pos hs0_pos 2))
  have hd_rel : d4C = s0 ^ 10 * dH2 := by
    have h1 : M_4C ^ 2 * (d4C - s0 ^ 10 * dH2) = 0 := by
      have hsq : M_4C ^ 2 * s0 ^ 10 = M_H2 ^ 2 := by rw [← hM_rel]; ring
      linear_combination hOp_4C - hOp_H2 - dH2 * hsq
    rcases mul_eq_zero.mp h1 with hm0 | hz
    · exact absurd hm0 (ne_of_gt (pow_pos h4C_pos 2))
    · exact sub_eq_zero.mp hz
  have hz1 : M_Z ^ 2 * dH2 = s0 ^ 4 * (C * m ^ 2) := by
    rw [← hMH2]; linear_combination s0 ^ 4 * hOp_H2
  have hz2 : M_Z ^ 2 * d4C = s0 ^ 14 * (C * m ^ 2) := by
    rw [← hM4C]; linear_combination s0 ^ 14 * hOp_4C
  refine ⟨hM_rel, hd_rel, hz1, hz2, fun hlt => ⟨?_, ?_⟩⟩
  · have hp : s0 ^ 2 < 1 := by
      simpa using pow_lt_pow_left₀ hlt (le_of_lt hs0_pos) (by decide : (2 : ℕ) ≠ 0)
    have h := mul_lt_mul_of_pos_left hp hH2_pos
    rwa [hMH2, mul_one] at h
  · have hp : s0 ^ 5 < 1 := by
      simpa using pow_lt_pow_left₀ hlt (le_of_lt hs0_pos) (by decide : (5 : ℕ) ≠ 0)
    have h := mul_lt_mul_of_pos_left hp h4C_pos
    rwa [hM_rel, mul_one] at h

/-- **Theorem 8 (3-generation quadratic ladder).**
For `Δ_ℓ = κ * m_ℓ^2` with `0 < κ`, `0 < m_e`, and any `N₁ ≥ 0`, `N₂ > 0` with `N₁ * m_e < m_μ`
and `N₂ * m_μ < m_τ`: `N₁^2 Δ_e < Δ_μ`, `N₂^2 Δ_μ < Δ_τ` and `(N₁ * N₂)^2 Δ_e < Δ_τ`. -/
theorem lepton_flavor_tau_scaling_and_uv_sensitivity_ratio
    (κ m_e m_mu m_tau N₁ N₂ : R)
    (hκ_pos : 0 < κ) (hme_pos : 0 < m_e) (hN₁ : 0 ≤ N₁) (hN₂ : 0 < N₂)
    (hmu_gt : N₁ * m_e < m_mu) (htau_gt : N₂ * m_mu < m_tau) :
    N₁ ^ 2 * (κ * m_e ^ 2) < κ * m_mu ^ 2 ∧
    N₂ ^ 2 * (κ * m_mu ^ 2) < κ * m_tau ^ 2 ∧
    (N₁ * N₂) ^ 2 * (κ * m_e ^ 2) < κ * m_tau ^ 2 := by
  have h0 : 0 ≤ N₁ * m_e := mul_nonneg hN₁ (le_of_lt hme_pos)
  have hmu_pos : 0 < m_mu := lt_of_le_of_lt h0 hmu_gt
  have hsq1 : (N₁ * m_e) ^ 2 < m_mu ^ 2 := pow_lt_pow_left₀ hmu_gt h0 (by decide)
  have hsq2 : (N₂ * m_mu) ^ 2 < m_tau ^ 2 :=
    pow_lt_pow_left₀ htau_gt (le_of_lt (mul_pos hN₂ hmu_pos)) (by decide)
  have h1 : N₁ ^ 2 * (κ * m_e ^ 2) < κ * m_mu ^ 2 := by
    have h := mul_lt_mul_of_pos_left hsq1 hκ_pos
    linarith only [h]
  have h2 : N₂ ^ 2 * (κ * m_mu ^ 2) < κ * m_tau ^ 2 := by
    have h := mul_lt_mul_of_pos_left hsq2 hκ_pos
    linarith only [h]
  have h3 : (N₁ * N₂) ^ 2 * (κ * m_e ^ 2) < κ * m_tau ^ 2 := by
    have hmul := mul_lt_mul_of_pos_left h1 (pow_pos hN₂ 2)
    linarith only [hmul, h2]
  exact ⟨h1, h2, h3⟩

end OrderedRing

/-! ## Section 3: `§3b-cond` Premise Bundle, Joint Consequences & Non-Vacuity -/

/-- **`§3b-cond` continuum-matching premise bundle (zero global instances).**
Isolates the continuum inputs that the algebra above does not derive:
1. the QED coefficients `C_1..C_4` and the coupling `x = α/π`, through sign conditions only;
2. the hadronic input `a_ℓ^{HVP}`, through the leading kernel relation
   `m_e^2 a_μ^{HVP} = m_μ^2 a_e^{HVP} + m_e^2 δ_K`;
3. the 1-loop EW relation `24 π^2 √2 a_ℓ^{EW} = G_F m_ℓ^2 (5 + (1 - 4 s_W^2)^2)` and the heavy
   operators at `M_{H_2} = M_Z / s_0^2` and `M_{4C} = M_Z / s_0^7`. -/
structure LeptonAnomalousMagneticMomentPremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  s0 : R
  pi_val : R
  sqrt2 : R
  x : R
  C1 : R
  C2 : R
  C3 : R
  C4 : R
  GF : R
  vEW : R
  s2 : R
  M_Z : R
  M_H2 : R
  M_4C : R
  m_e : R
  m_mu : R
  m_tau : R
  aEW_e : R
  aEW_mu : R
  aEW_tau : R
  aHVP_e : R
  aHVP_mu : R
  δ_K : R
  C_bsm : R
  dH2 : R
  d4C : R
  hs0_def : s0 = q ^ 2 - 1
  hq1 : 1 < q
  hs0_lt : s0 < 1
  hpi : 0 < pi_val
  hsqrt2_sq : sqrt2 ^ 2 = 2
  hGF_v : GF * sqrt2 * vEW ^ 2 = 1
  hv : 0 < vEW
  hs2_lo : 0 < s2
  hs2_hi : 2 * s2 < 1
  hMZ : 0 < M_Z
  hMH2 : M_H2 * s0 ^ 2 = M_Z
  hM4C : M_4C * s0 ^ 7 = M_Z
  hme_pos : 0 < m_e
  hmu_e : m_e < m_mu
  htau_mu : m_mu < m_tau
  hC3 : 0 ≤ C3
  hC4 : C4 ≤ 0
  hx : 0 < x
  hC2 : C2 + 2 * C3 * x < 0
  hEW_e : 24 * pi_val ^ 2 * sqrt2 * aEW_e = GF * m_e ^ 2 * ewAngleFactor s2
  hEW_mu : 24 * pi_val ^ 2 * sqrt2 * aEW_mu = GF * m_mu ^ 2 * ewAngleFactor s2
  hEW_tau : 24 * pi_val ^ 2 * sqrt2 * aEW_tau = GF * m_tau ^ 2 * ewAngleFactor s2
  haHVP_e_pos : 0 < aHVP_e
  hδ_K_nn : 0 ≤ δ_K
  hHVP_kernel : m_e ^ 2 * aHVP_mu = m_mu ^ 2 * aHVP_e + m_e ^ 2 * δ_K
  hOp_H2 : M_H2 ^ 2 * dH2 = C_bsm * m_mu ^ 2
  hOp_4C : M_4C ^ 2 * d4C = C_bsm * m_mu ^ 2

/-- **Theorem 9 (Joint consequences of the lepton `g - 2` premise).**
For every `P : LeptonAnomalousMagneticMomentPremise R`: sub-unit QED elasticity at `x`; the
two-sided bound on the muon electroweak term; the ordering of the three electroweak terms;
`a_e^{HVP} < a_μ^{HVP}`; and the Sweedler suppression of the two heavy contributions. -/
theorem lepton_anomalous_magnetic_moment_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : LeptonAnomalousMagneticMomentPremise R) :
    P.x * aQEDUnivDeriv P.C1 P.C2 P.C3 P.C4 P.x < aQEDUniv P.C1 P.C2 P.C3 P.C4 P.x ∧
    (5 * P.m_mu ^ 2 ≤ 48 * P.pi_val ^ 2 * P.vEW ^ 2 * P.aEW_mu ∧
      48 * P.pi_val ^ 2 * P.vEW ^ 2 * P.aEW_mu < 6 * P.m_mu ^ 2) ∧
    (0 < P.aEW_e ∧ P.aEW_e < P.aEW_mu ∧ P.aEW_mu < P.aEW_tau) ∧
    P.aHVP_e < P.aHVP_mu ∧
    (P.M_Z < P.M_H2 ∧ P.M_H2 < P.M_4C) ∧
    P.d4C = P.s0 ^ 10 * P.dH2 ∧
    P.M_Z ^ 2 * P.dH2 = P.s0 ^ 4 * (P.C_bsm * P.m_mu ^ 2) := by
  have h3 := (qed_sub_unit_elasticity_on_interval P.C1 P.C2 P.C3 P.C4 P.x P.hC3 P.hC4 P.hC2
    P.x P.hx (le_refl _)).2
  have hmu_pos : 0 < P.m_mu := lt_trans P.hme_pos P.hmu_e
  have h4 := electroweak_one_loop_cleared_identity_and_custodial_minimum
    (P.pi_val ^ 2) P.sqrt2 P.GF P.vEW P.s2 0 0 P.m_e P.m_mu P.m_tau
    P.aEW_e P.aEW_mu P.aEW_tau (pow_pos P.hpi 2) P.hv P.hsqrt2_sq P.hGF_v
    P.hEW_e P.hEW_mu P.hEW_tau P.hs2_lo P.hs2_hi (by ring)
    P.hme_pos P.hmu_e P.htau_mu
  have h5 := electroweak_one_loop_two_sided_bound
    P.pi_val P.vEW P.m_mu P.s2 P.aEW_mu hmu_pos P.hs2_lo P.hs2_hi h4.1
  have h6 := hvp_hadronic_scaling_and_flavor_hierarchy_law
    P.m_e P.m_mu P.aHVP_e P.aHVP_mu P.δ_K 1
    P.hme_pos zero_le_one (by rw [one_mul]; exact P.hmu_e) P.haHVP_e_pos P.hδ_K_nn P.hHVP_kernel
  rw [one_pow, one_mul] at h6
  have h7 := sweedler_heavy_bsm_suppression_mh2_and_m4c
    P.q P.s0 P.M_Z P.M_H2 P.M_4C P.m_mu P.C_bsm P.dH2 P.d4C
    P.hs0_def P.hq1 P.hMZ P.hMH2 P.hM4C P.hOp_H2 P.hOp_4C
  exact ⟨h3, ⟨h5.1, h5.2.1⟩, h4.2.2.2.2.2.2.1, h6, h7.2.2.2.2 P.hs0_lt, h7.2.1, h7.2.2.1⟩

/-- **Theorem 10 (`LeptonAnomalousMagneticMomentPremise` is inhabited).**
Over every ordered commutative ring containing `1/2`, a square root `r` of `2`, and some `q` with
`1 < q` and `q^2 < 2`. The witness (`π = v = 1`, masses `12, 24, 48`, `s_W^2 = 1/4`) is algebraic;
it is not a physical parameter point. -/
theorem leptonAnomalousMagneticMomentPremise_nonempty
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q r inv2 : R) (hq1 : 1 < q) (hq2 : q ^ 2 < 2) (hr : r ^ 2 = 2) (h2 : 2 * inv2 = 1) :
    Nonempty (LeptonAnomalousMagneticMomentPremise R) := by
  have hi : 0 < inv2 := by
    rcases le_or_gt inv2 0 with h | h
    · linarith only [h, h2, zero_lt_one (α := R)]
    · exact h
  have hs : 0 < q ^ 2 - 1 := by
    have e : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [e]; exact mul_pos (by linarith only [hq1]) (by linarith only [hq1])
  have hf : ewAngleFactor (inv2 ^ 2) = 5 := by
    unfold ewAngleFactor
    have e : 4 * inv2 ^ 2 = 1 := by linear_combination (2 * inv2 + 1) * h2
    rw [e]; ring
  exact ⟨{
    q := q, s0 := q ^ 2 - 1, pi_val := 1, sqrt2 := r, x := 1
    C1 := 1, C2 := -1, C3 := 0, C4 := 0
    GF := inv2 * r, vEW := 1, s2 := inv2 ^ 2
    M_Z := (q ^ 2 - 1) ^ 7, M_H2 := (q ^ 2 - 1) ^ 5, M_4C := 1
    m_e := 12, m_mu := 24, m_tau := 48
    aEW_e := 15, aEW_mu := 60, aEW_tau := 240
    aHVP_e := 1, aHVP_mu := 4, δ_K := 0
    C_bsm := (q ^ 2 - 1) ^ 10, dH2 := 24 ^ 2, d4C := (q ^ 2 - 1) ^ 10 * 24 ^ 2
    hs0_def := rfl
    hq1 := hq1
    hs0_lt := by linarith only [hq2]
    hpi := zero_lt_one
    hsqrt2_sq := hr
    hGF_v := by linear_combination inv2 * hr + h2
    hv := zero_lt_one
    hs2_lo := pow_pos hi 2
    hs2_hi := by
      have e : 2 * inv2 ^ 2 = inv2 := by linear_combination inv2 * h2
      rw [e]; linarith only [h2, hi]
    hMZ := pow_pos hs 7
    hMH2 := by ring
    hM4C := by ring
    hme_pos := by norm_num
    hmu_e := by norm_num
    htau_mu := by norm_num
    hC3 := le_refl 0
    hC4 := le_refl 0
    hx := zero_lt_one
    hC2 := by norm_num
    hEW_e := by rw [hf]; linear_combination -360 * r * h2
    hEW_mu := by rw [hf]; linear_combination -1440 * r * h2
    hEW_tau := by rw [hf]; linear_combination -5760 * r * h2
    haHVP_e_pos := zero_lt_one
    hδ_K_nn := le_refl 0
    hHVP_kernel := by norm_num
    hOp_H2 := by ring
    hOp_4C := by ring }⟩

end QOU.StandardModel.LeptonAnomalousMagneticMomentBridge
