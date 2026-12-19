/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.HeavyQuarkGeorgiJarlskogClebsch

set_option autoImplicit false

/-!
# Hypotheses behind the Conditional quark-mass rows

The Standard Model ledger (`tbl:intro-sm-26-parameters`, rows 25 and 26) reports the quark
masses `m_t, m_c, m_b, m_s, m_d` and the ratio `m_u / m_d` as Conditional. Each row rests on
one unproved hypothesis, stated here as a content-bearing class with no instance:

* `HeavyQuarkYukawaBoundaryLocks` (`conj:heavy-quark-yukawa-boundary-locks`): the boundary
  locks hold for the model's Yukawa couplings with one Georgi–Jarlskog Clebsch, the
  `q`-Clebsch `g = -q^{±4}[3]_q`, and charm coefficient `c₁₀ = g²`; at `q = 1` they are the
  classical locks of `HeavyQuarkGeorgiJarlskogBridgeClass`.
* `ChiralLightQuarkMassLaws` (`conj:chiral-light-quark-mass-laws`): the leading-order chiral
  meson mass laws (Gell-Mann–Oakes–Renner with Dashen's electromagnetic term) hold for the
  model's pion and kaon masses, with strange-to-average ratio `m_s / m̂ = 3 [3]_q²`.

Everything is over a commutative ring `R`, with `q` a unit (`q * qinv = 1`); no field, no
division, no analysis. Consequences of each class are proved; consistency is shown by a
rational model, which is not registered as an instance.

-- Ref: [leitner2026] conj:heavy-quark-yukawa-boundary-locks — content block
-- Ref: [leitner2026] conj:chiral-light-quark-mass-laws — content block
-/

namespace QOU.StandardModel.QuarkMassConditionalConjectures

open QOU.StandardModel.HeavyQuarkGeorgiJarlskogClebsch

/-- The cleared quantum integer `[3]_q = q² + 1 + q⁻²`, with `qinv` standing for `q⁻¹`. -/
def qThree {R : Type*} [CommRing R] (q qinv : R) : R := q ^ 2 + 1 + qinv ^ 2

/-- **Conjecture (`conj:heavy-quark-yukawa-boundary-locks`).** The model's ultraviolet Yukawa
couplings satisfy the boundary locks with one Georgi–Jarlskog Clebsch `g`, the `q`-Clebsch
`g = -q^{±4} [3]_q` (both signs of the exponent allowed):
`y_t = g_U`, `y_b = y_τ`, `y_μ = -g y_s`, `y_d = -g y_e`, and the charm lock
`y_b² y_c = g² y_s² y_t` (charm coefficient `c₁₀ = g²`). At `q = 1`, `g = -3` and these are the
classical locks of `HeavyQuarkGeorgiJarlskogBridgeClass` with `c₁₀ = 9`. No instance is
registered. -/
class HeavyQuarkYukawaBoundaryLocks (R : Type*) [CommRing R]
    (q qinv g gU yt yc yb ys yd ytau ymu ye : R) : Prop where
  /-- `q` is a unit with inverse `qinv`. -/
  q_unit : q * qinv = 1
  /-- The Georgi–Jarlskog Clebsch is the `q`-Clebsch `-q^{±4} [3]_q`. -/
  clebsch_eq : g = -(q ^ 4 * qThree q qinv) ∨ g = -(qinv ^ 4 * qThree q qinv)
  /-- Top boundary `y_t = g_U`. -/
  top_gauge_yukawa_eq : yt = gU
  /-- Bottom–tau equality `y_b = y_τ`. -/
  bottom_tau_eq : yb = ytau
  /-- Generation-2 Clebsch `y_μ = -g y_s`. -/
  muon_strange_eq : ymu = -g * ys
  /-- Generation-1 Clebsch `y_d = -g y_e`. -/
  down_electron_eq : yd = -g * ye
  /-- Charm lock `y_b² y_c = g² y_s² y_t`. -/
  charm_lock : yb ^ 2 * yc = g ^ 2 * ys ^ 2 * yt

/-- Under the conjecture, the Fritzsch–Georgi–Jarlskog reciprocity `y_μ y_e = y_s y_d` holds, and
the charm lock is the lepton-square lock `y_τ² y_c = y_μ² g_U` up to the factor `g²`. -/
theorem heavyQuarkYukawaBoundaryLocks_consequences {R : Type*} [CommRing R]
    (q qinv g gU yt yc yb ys yd ytau ymu ye : R)
    [h : HeavyQuarkYukawaBoundaryLocks R q qinv g gU yt yc yb ys yd ytau ymu ye] :
    ymu * ye = ys * yd ∧ g ^ 2 * (ytau ^ 2 * yc) = g ^ 2 * (ymu ^ 2 * gU) := by
  refine ⟨?_, ?_⟩
  · rw [h.muon_strange_eq, h.down_electron_eq]; ring
  · have hc := h.charm_lock
    rw [h.bottom_tau_eq, h.top_gauge_yukawa_eq] at hc
    rw [h.muon_strange_eq]
    linear_combination g ^ 2 * hc

/-- At `g = -3` (the `q = 1` value) the conjecture gives the classical bridge class with
`c₁₀ = 9`. -/
theorem heavyQuarkYukawaBoundaryLocks_classical {R : Type*} [CommRing R]
    (q qinv g gU yt yc yb ys yd ytau ymu ye : R)
    [h : HeavyQuarkYukawaBoundaryLocks R q qinv g gU yt yc yb ys yd ytau ymu ye]
    (hg : g = -3) :
    HeavyQuarkGeorgiJarlskogBridgeClass R gU 9 yt yc yb ys yd ytau ymu ye where
  top_gauge_yukawa_eq := h.top_gauge_yukawa_eq
  bottom_tau_eq := h.bottom_tau_eq
  muon_three_strange_eq := by rw [h.muon_strange_eq, hg]; ring
  determinant_reciprocity := by rw [h.muon_strange_eq, h.down_electron_eq]; ring
  charm_quadratic_step := by rw [h.charm_lock, hg]; ring

/-- The `q`-Clebsch is `-3` at `q = 1`. -/
theorem qClebsch_at_one : -((1 : ℚ) ^ 4 * qThree 1 1) = -3 := by norm_num [qThree]

/-- The conjecture is consistent: a rational model at `q = 1` (`g = -3`) satisfies it.
This is a satisfiability check only, not an instance. -/
theorem heavyQuarkYukawaBoundaryLocks_consistent :
    ∃ (q qinv g gU yt yc yb ys yd ytau ymu ye : ℚ),
      0 < yt ∧ 0 < yc ∧ 0 < ys ∧ 0 < yd ∧ yt ≠ yc ∧
      HeavyQuarkYukawaBoundaryLocks ℚ q qinv g gU yt yc yb ys yd ytau ymu ye := by
  refine ⟨1, 1, -3, 1 / 2, 1 / 2, 1 / 200, 1 / 100, 1 / 3000, 3 / 100000,
    1 / 100, 1 / 1000, 1 / 100000,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, ?_⟩
  exact {
    q_unit := by norm_num
    clebsch_eq := Or.inl (by norm_num [qThree])
    top_gauge_yukawa_eq := by norm_num
    bottom_tau_eq := by norm_num
    muon_strange_eq := by norm_num
    down_electron_eq := by norm_num
    charm_lock := by norm_num }

/-- **Conjecture (`conj:chiral-light-quark-mass-laws`).** The model's squared pion and kaon
masses obey the leading-order chiral laws with condensate scale `B` and Dashen
electromagnetic shift `d_em` (kaon share `ε_em`):
`M_{π⁰}² = B(m_u + m_d)`, `M_{π⁺}² = B(m_u + m_d) + d_em`,
`M_{K⁺}² = B(m_u + m_s) + ε_em d_em`, `M_{K⁰}² = B(m_d + m_s)`,
and the strange-to-average ratio is `2 m_s = 3 [3]_q² (m_u + m_d)`. No instance is
registered; the value of `ε_em` is not fixed by the conjecture. -/
class ChiralLightQuarkMassLaws (R : Type*) [CommRing R]
    (q qinv B m_u m_d m_s d_em eps_em mpi0_sq mpip_sq mkp_sq mk0_sq : R) : Prop where
  /-- `q` is a unit with inverse `qinv`. -/
  q_unit : q * qinv = 1
  /-- Neutral pion. -/
  pi0_law : mpi0_sq = B * (m_u + m_d)
  /-- Charged pion, with the electromagnetic shift. -/
  pip_law : mpip_sq = B * (m_u + m_d) + d_em
  /-- Charged kaon, with the kaon share of the electromagnetic shift. -/
  kp_law : mkp_sq = B * (m_u + m_s) + eps_em * d_em
  /-- Neutral kaon. -/
  k0_law : mk0_sq = B * (m_d + m_s)
  /-- Strange-to-average ratio `m_s / m̂ = 3 [3]_q²`, cleared of division. -/
  strange_ratio : 2 * m_s = 3 * qThree q qinv ^ 2 * (m_u + m_d)

/-- Under the conjecture, `2 B m_u` and `2 B m_d` are read off the meson masses
(Weinberg–Dashen extraction). -/
theorem chiralLightQuarkMassLaws_extraction {R : Type*} [CommRing R]
    (q qinv B m_u m_d m_s d_em eps_em mpi0_sq mpip_sq mkp_sq mk0_sq : R)
    [h : ChiralLightQuarkMassLaws R q qinv B m_u m_d m_s d_em eps_em
      mpi0_sq mpip_sq mkp_sq mk0_sq] :
    mkp_sq - mk0_sq + (1 + eps_em) * mpi0_sq - eps_em * mpip_sq = 2 * B * m_u ∧
      mk0_sq - mkp_sq + (1 - eps_em) * mpi0_sq + eps_em * mpip_sq = 2 * B * m_d := by
  rw [h.pi0_law, h.pip_law, h.kp_law, h.k0_law]
  constructor <;> ring

/-- The conjecture is consistent: a rational model at `q = 1` satisfies it. This is a
satisfiability check only, not an instance. -/
theorem chiralLightQuarkMassLaws_consistent :
    ∃ (q qinv B m_u m_d m_s d_em eps_em mpi0_sq mpip_sq mkp_sq mk0_sq : ℚ),
      0 < m_u ∧ m_u < m_d ∧ m_d < m_s ∧
      ChiralLightQuarkMassLaws ℚ q qinv B m_u m_d m_s d_em eps_em
        mpi0_sq mpip_sq mkp_sq mk0_sq := by
  refine ⟨1, 1, 1, 1, 2, 81 / 2, 1, 1, 3, 4, 85 / 2, 85 / 2,
    by norm_num, by norm_num, by norm_num, ?_⟩
  exact {
    q_unit := by norm_num
    pi0_law := by norm_num
    pip_law := by norm_num
    kp_law := by norm_num
    k0_law := by norm_num
    strange_ratio := by norm_num [qThree] }

end QOU.StandardModel.QuarkMassConditionalConjectures
