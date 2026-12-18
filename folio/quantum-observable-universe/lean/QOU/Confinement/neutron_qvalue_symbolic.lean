import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import HeckeTemperleyLieb.MarkovTraceOnHecke

/-!
# QOU.ParticleInteractions.neutron_qvalue_symbolic

**Proposition (conditional on `def:borromean-quark`)** for content block
[`prop:neutron-qvalue-symbolic`](../../../quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md):
*Symbolic $Q$-value of free neutron $\beta^-$-decay.*

The single-wrap normal-form (NF) net coefficients of the proton `[u,u,d]`
and neutron `[u,d,d]` in `H_3(q)` are the **conjectural categorical inputs**
(`def:borromean-quark`), carried here as class hypotheses:

  net(p) = 1 − h/2,          net(n) = 1 − 3h/2 + h²/2,      h = q − q⁻¹.

The closed-form `Q`-value additionally assumes the energy-scale *ansatz*
`Q_β = |Δ(net)| · E₀` with `E₀ = m_e / (q(q−1))`, stated "by construction"
in the manuscript (`pre-archimedean-derivation-chain.md`), not derived from
the canonical per-braid mass formula.  This too is carried as a hypothesis.

Given these inputs, the symbolic difference `Δ(net) = (h² − 2h)/2` and the
closed form `Q_β = m_e·(2−h)·h / (2q(q−1))` are **derived by algebra** —
this is a rigorous §3b-cond conditional, not a self-projection.

Scope. The class `BorromeanQuark` and `neutron_qvalue_formA` formalise the
retired Form A (the trace at `z = 1` with the order-zero `E₀`), kept because
`QOU.Mass.DeuteronBindingDressing` builds on the class. The statement of the
content block, the Markov trace at `z_D = q³/(q²+1)` with the tower-summed
`E₀ = m_e / (q(q−1)(1−ħ_q²))`, `ħ_q = 1 − q⁻¹`, is `neutron_qvalue_symbolic`
(section `ZD` at the end of this file):

  `Q_β = |tr_M(Δ)| · E₀ = m_e (q+1)(q⁴+1) / (2q(q²+1)(2q−1))`.

There the conditional inputs are explicit: the typed-crossing single-wrap
elements `NF(p) = σ₀(σ₁ − h/2)`, `NF(n) = (σ₀ − h/2)(σ₁ − h)` in any algebra
`A`, and a linear trace with `tr 1 = 1`, `tr σᵢ = z_D`. It is stated over any
linearly ordered commutative ring (§7c ring first): `q⁻¹`, `1/2`, `z_D` and
`E₀` enter as named elements satisfying their defining equations, and the
closed form is stated with its denominator cleared.

-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
-/

namespace QOU.ParticleInteractions

/-- §3b-cond hypothesis class for `def:borromean-quark` (non-degenerate per
    AGENTS.md §3b-cond item 5): carries the conjectural categorical *inputs*
    — the single-wrap NF net coefficients and the energy-scale ansatz — as
    hypotheses, NOT the conclusion (`Δ(net)` and the `Q`-value are derived
    from them below). -/
class BorromeanQuark where
  /-- Substrate parameter `q : ℝ`. -/
  q : ℝ
  q_gt_one : 1 < q
  /-- Hecke differential `h = q − q⁻¹`. -/
  h : ℝ
  h_eq : h = q - q⁻¹
  /-- Electron mass `m_e : ℝ`. -/
  m_e : ℝ
  /-- Proton single-wrap NF net coefficient. -/
  net_p : ℝ
  /-- Neutron single-wrap NF net coefficient. -/
  net_n : ℝ
  /-- The Q-value `Q_β : ℝ`. -/
  Q_β : ℝ
  /-- Substrate-regime bound on the Hecke differential: `0 < h`. Holds at
      the substrate `q₀ ≈ 1.11` (`h ≈ 0.21`); carried as an explicit input
      so the `|Δ(net)|` resolution is rigorous, not assumed silently. -/
  h_pos : 0 < h
  /-- Substrate-regime bound: `h < 2`. Holds at `q₀ ≈ 1.11`; needed to
      resolve the absolute value `|h² − 2h| = 2h − h²`. -/
  h_lt_two : h < 2
  /-- Conjectural input (i): proton NF net `= 1 − h/2`. -/
  proton_net : net_p = 1 - h / 2
  /-- Conjectural input (ii): neutron NF net `= 1 − 3h/2 + h²/2`. -/
  neutron_net : net_n = 1 - 3 * h / 2 + h ^ 2 / 2
  /-- Ansatz input (iii): the `Q`-value is the **absolute** NF difference
      `|Δ(net)|` scaled by the energy scale `E₀ = m_e / (q(q−1))`. This
      `Q_β = |Δ(net)| · E₀` relation is stated "by construction" in the
      manuscript, not derived from the per-braid mass formula. -/
  qvalue_ansatz : Q_β = |net_n - net_p| * (m_e / (q * (q - 1)))

/-- Auxiliary positivity: under `1 < q`, the denominator `q(q−1) ≠ 0`. -/
theorem borromeanQuark_denom_ne_zero [inst : BorromeanQuark] :
    inst.q * (inst.q - 1) ≠ 0 := by
  have hq : 1 < inst.q := inst.q_gt_one
  have h1 : (0 : ℝ) < inst.q := by linarith
  have h2 : (0 : ℝ) < inst.q - 1 := by linarith
  have : (0 : ℝ) < inst.q * (inst.q - 1) := mul_pos h1 h2
  linarith

/-- **Symbolic `Δ(net)` (derived).**  The NF difference
    `net(n) − net(p) = (h² − 2h)/2` follows from the conjectural single-wrap
    NF nets by ring algebra — not a projection of a class field. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
theorem neutron_delta_net [inst : BorromeanQuark] :
    inst.net_n - inst.net_p = (inst.h ^ 2 - 2 * inst.h) / 2 := by
  rw [inst.proton_net, inst.neutron_net]; ring

/-- **Retired Form A** (formerly named `neutron_qvalue_symbolic`; the trace
    at `z = 1` with the order-zero `E₀`, a cross-check only — the statement is
    `neutron_qvalue_symbolic` below).

    Given the conjectural NF nets and the energy-scale ansatz, the neutron
    `β⁻`-decay `Q`-value has the closed form

      Q_β = m_e · (2 − h) · h / (2 q (q − 1)),     h = q − q⁻¹.

    The proof *derives* this from `qvalue_ansatz` by substituting the NF nets
    (via `neutron_delta_net`) and clearing the denominator — it is NOT a
    read-back of a stored conclusion. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
theorem neutron_qvalue_formA [inst : BorromeanQuark] :
    inst.Q_β = inst.m_e * (2 - inst.h) * inst.h / (2 * inst.q * (inst.q - 1)) := by
  have hden : inst.q * (inst.q - 1) ≠ 0 := borromeanQuark_denom_ne_zero
  -- Resolve |Δ(net)| = (2h − h²)/2 using 0 < h < 2 (substrate regime).
  have hdelta : inst.net_n - inst.net_p = (inst.h ^ 2 - 2 * inst.h) / 2 :=
    neutron_delta_net
  have hneg : (inst.h ^ 2 - 2 * inst.h) / 2 ≤ 0 := by
    have hh0 : 0 < inst.h := inst.h_pos
    have hh2 : inst.h < 2 := inst.h_lt_two
    nlinarith [mul_pos hh0 (by linarith : (0:ℝ) < 2 - inst.h)]
  have habs : |inst.net_n - inst.net_p| = (2 * inst.h - inst.h ^ 2) / 2 := by
    rw [hdelta, abs_of_nonpos hneg]; ring
  rw [inst.qvalue_ansatz, habs]
  field_simp

/-- In the substrate regime `0 < h < 2`, the quadratic factor `h * (2 - h)` is strictly positive. -/
theorem borromeanQuark_h_quad_pos [inst : BorromeanQuark] :
    0 < inst.h * (2 - inst.h) := by
  have hh0 : 0 < inst.h := inst.h_pos
  have hh2 : 0 < 2 - inst.h := by linarith [inst.h_lt_two]
  exact mul_pos hh0 hh2

/-- Under `[BorromeanQuark]`, the neutron single-wrap NF net is strictly smaller than the proton's. -/
theorem neutron_net_lt_proton_net [inst : BorromeanQuark] :
    inst.net_n < inst.net_p := by
  have hdelta := neutron_delta_net (inst := inst)
  have hquad := borromeanQuark_h_quad_pos (inst := inst)
  linarith

/-- Under `[BorromeanQuark]` and `0 < m_e`, the derived neutron decay `Q`-value is strictly positive. -/
theorem neutron_qvalue_pos [inst : BorromeanQuark] (hme : 0 < inst.m_e) :
    0 < inst.Q_β := by
  rw [neutron_qvalue_formA]
  have hq : 0 < inst.q := by linarith [inst.q_gt_one]
  have hq1 : 0 < inst.q - 1 := by linarith [inst.q_gt_one]
  have h2h : 0 < 2 - inst.h := by linarith [inst.h_lt_two]
  have hh : 0 < inst.h := inst.h_pos
  positivity

/-! ### The `z_D` form (`prop:neutron-qvalue-symbolic`) -/

section ZD

/-- **Cleared-denominator core (any commutative ring, `q` a unit).** With
    `q · qi = 1`, `h = q − qi` and `z (q² + 1) = q³` (the `z_D` trace value),
    `q² (q² + 1) (h² − 2 h z) = −(q² − 1)(q⁴ + 1)`; i.e.
    `2 tr_M(Δ) = −(q² − 1)(q⁴ + 1) / (q²(q² + 1))`. -/
theorem neutron_trace_delta_cleared {R : Type*} [CommRing R] (q qi z : R)
    (hqi : q * qi = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) * ((q - qi) ^ 2 - 2 * (q - qi) * z)
      = -((q ^ 2 - 1) * (q ^ 4 + 1)) := by
  linear_combination (-2 * q ^ 2 * (q - qi)) * hz + (2 + (q * qi - 1) * (q ^ 2 + 1)) * hqi

/-- **The neutron − proton difference (any algebra over a commutative ring).**
    Writing the mixed-crossing shift as `h₂` and the `dd` shift as `2 h₂`
    (`h₂ = h/2`), `NF(n) − NF(p) = (σ₀ − h₂)(σ₁ − 2h₂) − σ₀(σ₁ − h₂)
    = 2h₂² − h₂ σ₀ − h₂ σ₁`: the `L₊ = σ₀σ₁` terms cancel. -/
theorem neutron_nf_delta {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
    (s0 s1 : A) (h2 : R) :
    (s0 - h2 • (1 : A)) * (s1 - (2 * h2) • (1 : A)) - s0 * (s1 - h2 • (1 : A))
      = (2 * h2 * h2) • (1 : A) - h2 • s0 - h2 • s1 := by
  simp only [mul_sub, sub_mul, smul_mul_assoc, mul_smul_comm, one_mul, mul_one]
  module

/-- **Proposition `prop:neutron-qvalue-symbolic` (`z_D` form)**, over any
    linearly ordered commutative ring `R`.

    Conditional inputs, all explicit: the single-wrap typed-crossing elements
    `NF(p) = σ₀(σ₁ − h/2)` and `NF(n) = (σ₀ − h/2)(σ₁ − h)` with
    `h = q − q⁻¹` (`def:borromean-quark`), in any `R`-algebra `A`; a linear
    trace `tr : A → R` with `tr 1 = 1`, `tr σᵢ = z_D`; and the decay functional
    `Q_β = |tr_M(NF(n) − NF(p))| · E₀`. Ring form (§7c): `q⁻¹` is a unit
    inverse `qi`, `1/2` is `t` with `2t = 1`, `z_D = q³/(q²+1)` is
    `z (q² + 1) = q³`, and the tower-summed scale `E₀ = m_e/(q(q−1)(1−ħ_q²))`,
    `ħ_q = 1 − q⁻¹`, is `E₀ · q(q−1)(1−ħ_q²) = m_e`. Then for `q > 1`

      `Q_β · 2q(q² + 1)(2q − 1) = m_e (q + 1)(q⁴ + 1)`,

    i.e. `Q_β = m_e (q + 1)(q⁴ + 1) / (2q(q² + 1)(2q − 1))` over a field. -/
-- Ref: [leitner2026] quantum-observable-universe/nuclear-interactions/neutron-qvalue-symbolic.md
theorem neutron_qvalue_symbolic {R A : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] [Ring A] [Algebra R A]
    (tr : A →ₗ[R] R) (s0 s1 : A) (q qi z t m_e E₀ : R) (hq : 1 < q)
    (hqi : q * qi = 1) (hzD : z * (q ^ 2 + 1) = q ^ 3) (ht : 2 * t = 1)
    (hE : E₀ * (q * (q - 1) * (1 - (1 - qi) ^ 2)) = m_e)
    (htr_one : tr 1 = 1) (htr0 : tr s0 = z) (htr1 : tr s1 = z) :
    |tr ((s0 - (t * (q - qi)) • (1 : A)) * (s1 - (q - qi) • (1 : A))
          - s0 * (s1 - (t * (q - qi)) • (1 : A)))| * E₀
        * (2 * q * (q ^ 2 + 1) * (2 * q - 1))
      = m_e * (q + 1) * (q ^ 4 + 1) := by
  have hd := neutron_nf_delta (R := R) s0 s1 (t * (q - qi))
  rw [show (2 : R) * (t * (q - qi)) = q - qi by linear_combination (q - qi) * ht] at hd
  rw [hd, map_sub, map_sub, map_smul, map_smul, map_smul, htr_one, htr0, htr1]
  simp only [smul_eq_mul, mul_one]
  set X := (q - qi) ^ 2 - 2 * (q - qi) * z with hXdef
  have hX : q ^ 2 * (q ^ 2 + 1) * X = -((q ^ 2 - 1) * (q ^ 4 + 1)) :=
    neutron_trace_delta_cleared q qi z hqi hzD
  have htrΔ : (q - qi) * (t * (q - qi)) - t * (q - qi) * z - t * (q - qi) * z = t * X := by
    rw [hXdef]; ring
  rw [htrΔ]
  have hq0 : 0 < q := by linarith
  have ht0 : 0 < t := by linarith
  have hXneg : X < 0 := by
    have hpos : 0 < q ^ 2 * (q ^ 2 + 1) := by positivity
    have hrhs : -((q ^ 2 - 1) * (q ^ 4 + 1)) < 0 := by
      have : 0 < q ^ 2 - 1 := by nlinarith
      have : 0 < (q ^ 2 - 1) * (q ^ 4 + 1) := by positivity
      linarith
    by_contra hge; push_neg at hge
    have : 0 ≤ q ^ 2 * (q ^ 2 + 1) * X := mul_nonneg hpos.le hge
    linarith
  rw [abs_of_neg (mul_neg_of_pos_of_neg ht0 hXneg)]
  have hb : (1 - (1 - qi) ^ 2) * q ^ 2 = 2 * q - 1 := by
    linear_combination (2 * q - q * qi - 1) * hqi
  have key : (-(t * X) * E₀ * (2 * q * (q ^ 2 + 1) * (2 * q - 1))
      - m_e * (q + 1) * (q ^ 4 + 1)) * ((q - 1) * q ^ 2) = 0 := by
    linear_combination (-X * E₀ * q * (q ^ 2 + 1) * (2 * q - 1) * (q - 1) * q ^ 2) * ht
      + (-E₀ * q * (2 * q - 1) * (q - 1)) * hX
      + ((q ^ 2 - 1) * (q ^ 4 + 1) * q ^ 2) * hE
      + (-(q ^ 2 - 1) * (q ^ 4 + 1) * E₀ * q * (q - 1)) * hb
  have hne : (q - 1) * q ^ 2 ≠ 0 := by
    have : 0 < q - 1 := by linarith
    positivity
  have := (mul_eq_zero.mp key).resolve_right hne
  linear_combination this

end ZD

/-! ### `def:borromean-quark` inputs (i)–(ii) as a typed statement over `H₃(q)`

The class `BorromeanQuark` above takes the single-wrap NF nets `net_p`, `net_n`
as free real fields with the defining equations as class axioms, so any `q > 1`
inhabits it. This section states inputs (i) and (ii) over the corpus objects
instead: the NF free module of `H₃(q)`, its product `QOU.Machinery.H3.mulNF`,
and the Markov trace `QOU.Machinery.H3.trM` at `z = 1` (Form A). The
statement holds, by ring algebra, whenever `2t = 1`; so the two "conjectural
inputs" are derived, and the conjectural content left in the class is the
energy-scale ansatz `qvalue_ansatz` alone. Ring form (§7c): `1/2` is `t`. -/

section NetH3

open QOU.Machinery.H3

variable {R : Type*} [CommRing R]

/-- The identity `γ` of `H₃(q)` on the NF basis `[γ, σ₀, σ₁, L₊, L₋, e⁻]`. -/
def nfOne : Fin 6 → R := ![1, 0, 0, 0, 0, 0]

/-- The generator `σ₀` on the NF basis. -/
def nfσ₀ : Fin 6 → R := ![0, 1, 0, 0, 0, 0]

/-- The generator `σ₁` on the NF basis. -/
def nfσ₁ : Fin 6 → R := ![0, 0, 1, 0, 0, 0]

/-- Proton single-wrap element `NF(p) = σ₀ (σ₁ − (h/2))`, with `1/2 = t`. -/
def nfProton (h t : R) : Fin 6 → R := mulNF h nfσ₀ (nfσ₁ - (t * h) • nfOne)

/-- Neutron single-wrap element `NF(n) = (σ₀ − h/2)(σ₁ − h)`, with `1/2 = t`. -/
def nfNeutron (h t : R) : Fin 6 → R :=
  mulNF h (nfσ₀ - (t * h) • nfOne) (nfσ₁ - h • nfOne)

/-- **Typed inputs (i)–(ii) of `def:borromean-quark`.** The Form A nets of the
    proton and neutron single-wrap elements, read with the corpus Markov trace
    of `H₃(q)` at `z = 1`, are `1 − h/2` and `1 − 3h/2 + h²/2`. -/
def BorromeanNetStatement (h t : R) : Prop :=
  trM 1 h (nfProton h t) = 1 - t * h ∧
    trM 1 h (nfNeutron h t) = 1 - 3 * t * h + t * h ^ 2

/-- The statement holds for every `h` once `2t = 1`: inputs (i)–(ii) are
    derived from `H₃(q)`, not assumed. -/
theorem borromeanNetStatement_holds (h t : R) (ht : 2 * t = 1) :
    BorromeanNetStatement h t := by
  refine ⟨?_, ?_⟩ <;>
    simp [trM, nfProton, nfNeutron, mulNF, mulσ₀, mulσ₁, TRM, nfOne, nfσ₀, nfσ₁,
      Fin.sum_univ_six, Pi.sub_apply, Pi.smul_apply, smul_eq_mul]
  · ring
  · linear_combination h * ht

/-- **Non-vacuity.** Without `2t = 1` the statement can fail: at `h = 1`,
    `t = 0` over `ℚ` the neutron net is `0`, not `1`. -/
theorem not_borromeanNetStatement_one_zero : ¬ BorromeanNetStatement (1 : ℚ) 0 := by
  rintro ⟨-, hn⟩
  simp [trM, nfNeutron, mulNF, mulσ₀, mulσ₁, TRM, nfOne, nfσ₀, nfσ₁,
    Fin.sum_univ_six] at hn

/-- The derived difference matches `neutron_delta_net`:
    `net(n) − net(p) = t (h² − 2h)`. -/
theorem borromeanNet_delta (h t : R) (ht : 2 * t = 1) :
    trM 1 h (nfNeutron h t) - trM 1 h (nfProton h t) = t * (h ^ 2 - 2 * h) := by
  obtain ⟨hp, hn⟩ := borromeanNetStatement_holds h t ht
  rw [hp, hn]; ring

end NetH3

end QOU.ParticleInteractions
