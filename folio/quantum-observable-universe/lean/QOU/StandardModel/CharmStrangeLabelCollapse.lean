/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.StandardModel.QuarkWordMassDeterminant

/-!
# Charm and strange carry the same label: no label rule separates `D` from `K`

Audit: `docs/audits/2026-12-18-mk-mpi-six-step-attack.md` (attack A2, the charm lemma).

In the corpus a quark of generation `k` has the generation label `2k + 3` (`3, 5, 7`, from the
lepton links `T(2, 2k)`; `MesonFusionIndexSelection.quarkTorusIndex`), and up and down quarks of
one generation share the word (`QuarkWordMassDeterminant`): they differ only by the Cartan weight
`T₃ = ±½`.

**Human statement.**

* Charm and strange have the same generation label `5` (`label_charm_eq_label_strange`).
* Hence any meson rule `F` that reads only the generation labels of its quark and antiquark
  gives the anti-D meson `u c̄` the same value as the kaon `u s̄`
  (`label_rule_antiD_eq_kaon`): a label rule that reproduces the kaon predicts `m_D = m_K`.
* In the factorised mass `(word part) × (weight part)` of `QuarkWordMassDeterminant`, the
  up/down ratio does not depend on the generation: `m_c · m_d = m_u · m_s`, and likewise for any
  two generations (`up_down_cross_ratio_generation_blind`).

So separating charm from strange needs data the labels and the factorised weight do not carry:
a generation-dependent weight, separate up-type words, or a non-factorised mass matrix.
Ring arithmetic only; no measured value enters.
-/

namespace QOU.StandardModel.CharmStrangeLabelCollapse

open QOU.StandardModel.QuarkWords

/-- The six quark flavours. -/
inductive Flavour
  | u | d | s | c | b | t
  deriving DecidableEq, Repr

/-- Generation of a flavour (`0, 1, 2`). -/
def generation : Flavour → Fin 3
  | .u | .d => 0
  | .s | .c => 1
  | .b | .t => 2

/-- Up-type (`T₃ = +½`) or down-type. -/
def isUp : Flavour → Bool
  | .u | .c | .t => true
  | _ => false

/-- The corpus generation label `2k + 3`: `3, 5, 7`. -/
def label (f : Flavour) : ℕ := 2 * (generation f).val + 3

theorem label_values :
    label .u = 3 ∧ label .d = 3 ∧ label .s = 5 ∧ label .c = 5 ∧ label .b = 7 ∧ label .t = 7 := by
  decide

/-- Charm and strange share the generation label `5`. -/
theorem label_charm_eq_label_strange : label .c = label .s := rfl

/-- They differ only in the weight bit. -/
theorem charm_strange_differ_only_by_weight :
    generation .c = generation .s ∧ isUp .c ≠ isUp .s := by decide

/-- **Any label rule gives `u c̄` the kaon's value.** -/
theorem label_rule_antiD_eq_kaon {α : Type*} (F : ℕ → ℕ → α) :
    F (label .u) (label .c) = F (label .u) (label .s) := rfl

variable {R : Type*} [CommRing R]

/-- **The factorised weight is generation-blind, on the diagonal weights.** The up mass of
generation `k` is `m k · wp` and the down mass is `m k · wm` (the diagonal of `massUp`,
`massDown`); for generations `j, k`, `(m k · wp)(m j · wm) = (m j · wp)(m k · wm)`. -/
theorem weight_cross_ratio_generation_blind {n : ℕ} (m : Fin n → R) (wp wm : R) (j k : Fin n) :
    (m k * wp) * (m j * wm) = (m j * wp) * (m k * wm) := by
  ring

/-- **The factorised weight is generation-blind:** for generations `j, k`,
`(up mass of k)·(down mass of j) = (up mass of j)·(down mass of k)`; with `k` the second
generation and `j` the first this reads `m_c · m_d = m_u · m_s`. The diagonal entries reduce
by the default simp set to the weights of `weight_cross_ratio_generation_blind`. -/
theorem up_down_cross_ratio_generation_blind {n : ℕ} (m : Fin n → R) (wp wm : R) (j k : Fin n) :
    massUp m wp k k * massDown m wm j j = massUp m wp j j * massDown m wm k k := by
  simpa [massUp, massDown] using weight_cross_ratio_generation_blind m wp wm j k

end QOU.StandardModel.CharmStrangeLabelCollapse
