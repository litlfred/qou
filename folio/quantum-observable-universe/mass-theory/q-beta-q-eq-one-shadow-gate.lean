/-
  # q = 1 classical-limit shadow gate for the Q_β c_k precision ladder

  Sibling .lean for the `prop:q-beta-q-eq-one-shadow-gate` block.
  The §4(c) formalize-first invariant: any candidate Habiro element
  F(q) must reproduce the canonical integer shadows at q = 1:

    lim_{q → 1} c_2(q) = -1       (PR #1786 Taylor-exact anchor)
    lim_{q → 1} c_3(q) = -2       (J_Hopf(q=1), registry §3 anchor)

  Three ingredients:

  1. `QOneShadowGateClass (c2 c3 : ℝ → ℝ)` (§3b-cond conditional class
     PARAMETRIC over the candidate coefficient functions per Gemini
     review) — axiomatises the property "c_2(1) = -1 AND c_3(1) = -2"
     as two field hypotheses encoding the canonical anchors. Parametric
     so any future kernel candidate can be checked by instantiating
     with its own (c_2, c_3) pair.

  2. `q_eq_one_shadow_gate_reject_c2` / `_c3` — the gate rejection
     lemmas: if a candidate's (c_2 1, c_3 1) disagrees with the
     canonical anchors, the class cannot be instantiated.

  3. `qbeta_q_eq_one_shadow_anchors` — the gate from (H2), (H3):
     `c₂ → −1`, `c₃ → J_Hopf(1) = −2` (from `V_Hopf = −t^{1/2} − t^{5/2}`).

  Sorry-free. Composes with PR #1839's `QOU.QBeta.recurrence_step` via
  the Track C unified typeclass.

  Ref: [pr1786] https://github.com/litlfred/qou/pull/1786
       [pr1875] https://github.com/litlfred/qou/pull/1875
       [pr1889] https://github.com/litlfred/qou/pull/1889
       [jones1985] https://doi.org/10.1090/S0273-0979-1985-15304-2  (Hopf Jones)
       [habiro2004] https://doi.org/10.4310/MRL.2004.v11.n4.a4
       docs/audits/2026-06-04-qbeta-ck-refuted-class-map-and-open-axis.md
       docs/audits/2026-06-05-qbeta-formalize-first-gates-consolidation.md
-/

import Mathlib.Data.Real.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

namespace QOU.QBeta.QOneShadowGate

universe u

/-- **Jones polynomial of the (positive) Hopf link**, in the variable
    `s = t^{1/2}`: `V_Hopf(t) = −t^{1/2} − t^{5/2}`. -/
-- Ref: [jones1985] doi:10.1090/S0273-0979-1985-15304-2
def hopfJones (s : ℝ) : ℝ := -s - s ^ 5

/-- **The Hopf-Jones classical value** `J_Hopf(1)`, i.e. `V_Hopf` at
    `t = 1` (`s = 1`). -/
-- Ref: [jones1985] doi:10.1090/S0273-0979-1985-15304-2
def hopfJonesAtQOne : ℝ := hopfJones 1

/-- **q = 1 classical-limit shadow gate class (§3b-cond, PARAMETRIC).**

    Parametric over the candidate coefficient functions `c2 c3 : ℝ → ℝ`
    (per Gemini high-priority review on PR #1890): this allows any
    future kernel candidate to be checked by instantiating the class
    with its own coefficient pair, rather than locking the class to a
    single global axiom. This is essential for the Track C unified
    typeclass composition.

    Axiomatises both canonical integer shadows in a single class:
    `c2 1 = -1` (PR #1786 Taylor-exact) and `c3 1 = -2 = J_Hopf(1)`
    (registry §3 anchor). A candidate must satisfy BOTH to instantiate
    the class. -/
-- Ref: [leitner2026] prop:q-beta-q-eq-one-shadow-gate
-- Ref: [pr1786] https://github.com/litlfred/qou/pull/1786
class QOneShadowGateClass (c2 c3 : ℝ → ℝ) : Prop where
  /-- The c_2 classical-limit shadow equals the PR #1786 anchor `-1`. -/
  c2_at_one_eq_neg_one : c2 1 = -1
  /-- The c_3 classical-limit shadow equals the Hopf-Jones value `-2`. -/
  c3_at_one_eq_jones_hopf : c3 1 = hopfJonesAtQOne

/-- The value `J_Hopf(1) = −2`, computed from the Hopf-link Jones polynomial. -/
theorem hopf_jones_at_q_one_unfolds : hopfJonesAtQOne = -2 := by
  unfold hopfJonesAtQOne hopfJones; norm_num

open Filter Topology in
/-- **The `q = 1` shadow gate.**

    Let the candidate ladder `∏_{k≥2} (1 + c_k(q) u^k)` have ladder variable
    `u = b(q) ħ_q²`, nonzero for `q` near `1` (`hu`).  Assume
    (H2) its `N = 2` factor is `1 + c₂(q) u² = 1 − b(q)² ħ_q⁴`, and
    (H3) `c₃(q) → J_Hopf(1)` as `q → 1`.
    Then `c₂(q) → −1` and `c₃(q) → −2` as `q → 1`. -/
-- Ref: [leitner2026] prop:q-beta-q-eq-one-shadow-gate
theorem qbeta_q_eq_one_shadow_anchors
    (b ħ c2 c3 : ℝ → ℝ)
    (hu : ∀ᶠ q in 𝓝[≠] (1 : ℝ), b q * ħ q ^ 2 ≠ 0)
    (hH2 : ∀ᶠ q in 𝓝[≠] (1 : ℝ),
      1 + c2 q * (b q * ħ q ^ 2) ^ 2 = 1 - b q ^ 2 * ħ q ^ 4)
    (hH3 : Tendsto c3 (𝓝[≠] (1 : ℝ)) (𝓝 hopfJonesAtQOne)) :
    Tendsto c2 (𝓝[≠] (1 : ℝ)) (𝓝 (-1)) ∧ Tendsto c3 (𝓝[≠] (1 : ℝ)) (𝓝 (-2)) := by
  refine ⟨?_, hopf_jones_at_q_one_unfolds ▸ hH3⟩
  have hc2 : ∀ᶠ q in 𝓝[≠] (1 : ℝ), (-1 : ℝ) = c2 q := by
    filter_upwards [hu, hH2] with q hq h2
    have hu2 : (b q * ħ q ^ 2) ^ 2 ≠ 0 := pow_ne_zero 2 hq
    have : (c2 q + 1) * (b q * ħ q ^ 2) ^ 2 = 0 := by linear_combination h2
    rcases mul_eq_zero.mp this with h | h
    · linarith
    · exact absurd h hu2
  exact tendsto_const_nhds.congr' hc2

open Filter Topology in
/-- **Refutation.**  Under (H2) (with `u ≠ 0` near `1`), a candidate whose
    `c₂` tends to some `a ≠ −1` as `q → 1` cannot generate the ladder. -/
-- Ref: [leitner2026] prop:q-beta-q-eq-one-shadow-gate
theorem qbeta_shadow_refutes_c2
    (b ħ c2 : ℝ → ℝ) (a : ℝ)
    (hu : ∀ᶠ q in 𝓝[≠] (1 : ℝ), b q * ħ q ^ 2 ≠ 0)
    (hH2 : ∀ᶠ q in 𝓝[≠] (1 : ℝ),
      1 + c2 q * (b q * ħ q ^ 2) ^ 2 = 1 - b q ^ 2 * ħ q ^ 4)
    (ha : Tendsto c2 (𝓝[≠] (1 : ℝ)) (𝓝 a)) : a = -1 :=
  tendsto_nhds_unique ha
    (qbeta_q_eq_one_shadow_anchors b ħ c2 (fun _ => hopfJonesAtQOne) hu hH2
      tendsto_const_nhds).1

/-- The class form of the two anchors (`c₂(1) = −1`, `c₃(1) = J_Hopf(1)`),
    projected from `QOneShadowGateClass`. -/
-- Ref: [leitner2026] prop:q-beta-q-eq-one-shadow-gate
theorem qbeta_shadow_anchors_of_class
    (c2 c3 : ℝ → ℝ) [hC : QOneShadowGateClass c2 c3] :
    c2 1 = -1 ∧ c3 1 = hopfJonesAtQOne :=
  ⟨hC.c2_at_one_eq_neg_one, hC.c3_at_one_eq_jones_hopf⟩

/-- **The gate theorem (refute direction, c_2 failure): rejection
    lemma when the c_2 shadow is wrong.**

    If a candidate predicts `c2 1 = a` with `a ≠ -1`, then the class
    cannot be instantiated for `(c2, c3)`. -/
-- Ref: [leitner2026] prop:q-beta-q-eq-one-shadow-gate
theorem q_eq_one_shadow_gate_reject_c2
    (c2 c3 : ℝ → ℝ) (a : ℝ)
    (h_candidate_c2 : c2 1 = a) (h_mismatch : a ≠ -1) :
    ¬ QOneShadowGateClass c2 c3 := by
  intro hC
  have h_eq : a = -1 := by
    rw [← h_candidate_c2]
    exact hC.c2_at_one_eq_neg_one
  exact h_mismatch h_eq

/-- **The gate theorem (refute direction, c_3 failure): rejection
    lemma when the c_3 shadow is wrong.** -/
-- Ref: [leitner2026] prop:q-beta-q-eq-one-shadow-gate
theorem q_eq_one_shadow_gate_reject_c3
    (c2 c3 : ℝ → ℝ) (a : ℝ)
    (h_candidate_c3 : c3 1 = a) (h_mismatch : a ≠ hopfJonesAtQOne) :
    ¬ QOneShadowGateClass c2 c3 := by
  intro hC
  have h_eq : a = hopfJonesAtQOne := by
    rw [← h_candidate_c3]
    exact hC.c3_at_one_eq_jones_hopf
  exact h_mismatch h_eq

end QOU.QBeta.QOneShadowGate
