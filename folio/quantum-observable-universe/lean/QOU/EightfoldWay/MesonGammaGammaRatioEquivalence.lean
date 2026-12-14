/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.PairSkeinMassConventionD
import QOU.StandardModel.Particles.Composites

/-!
# m_K/m_π on the γγ meson word: the ratio is carried by the quark scales alone

Bean `qou-mk34`, the strands route after the clasp words (owner tap 2026-12-05).

The canonical meson is the γγ-selected Hopf word `σ₀^{±2}` (`def:categorical-meson`),
and the kaon and the pion are **the same word**: they differ only in the antiquark's
generation (`QOU.StandardModel.Particles.Composites.kaon_pion_same_word`). So no
functional of the word can separate them; the ratio must come from the strand weights.

With the convention-D pair mass `S_ab = μ_a·z_D + μ_b·(z_D − h)`
(`QOU.MassTheory.PairSkeinD.pairMassD_eq`), this file proves that any target
ratio `r = S_{us}/S_{ud}` holds **iff** the strange scale is a fixed function of the
up and down scales (`pair_ratio_iff`). At `q = 1` that is
`μ_s = r·μ_d + (r − 1)·μ_u` (`pair_ratio_iff_at_one`), and in the isospin limit
`μ_u = μ_d` it is `μ_s/μ_d = 2r − 1` (`isospin_strange_ratio_at_one`), the same
shape as the GMOR equivalence
`MesonThreeByFourCharacterization.gmor_isospin_quark_ratio_iff`.

So on the γγ word the route is an **equivalence, not a derivation**: `[3]_q[4]_q`
(or its square root, for a linear mass) follows only from an independent value of
`μ_s`, and the corpus records the quark scales as open inputs. Scope (a): nothing
here excludes a different mass functional.

-- Ref: [leitner2026] docs/audits/2026-12-05-mk-mpi-fusion-and-gmor-routes.md
-/

set_option autoImplicit false

namespace QOU.EightfoldWay.MesonGammaGammaRatioEquivalence

open QOU.MassTheory.PairSkeinD

/-- The kaon and the pion share the γγ meson word. -/
theorem kaon_pion_share_word :
    QOU.StandardModel.Particles.kaonPlus.word = QOU.StandardModel.Particles.pionPlus.word :=
  QOU.StandardModel.Particles.kaon_pion_same_word.1

variable {K : Type*} [CommRing K]

/-- **The ratio is an equivalence on the strange scale.** With `w₋ = z_D − h` a unit,
`S_{us} = r·S_{ud}` iff `μ_s = r·μ_d + (r − 1)·μ_u·z_D·w₋⁻¹`. -/
theorem pair_ratio_iff (q μu μd μs r : K) (hw : IsUnit (zD q - hD q)) :
    pairMassD q μu μs = r * pairMassD q μu μd ↔
      μs = r * μd + (r - 1) * μu * zD q * Ring.inverse (zD q - hD q) := by
  have e : (zD q - hD q) * Ring.inverse (zD q - hD q) = 1 := Ring.mul_inverse_cancel _ hw
  rw [pairMassD_eq, pairMassD_eq]
  constructor
  · intro h
    linear_combination Ring.inverse (zD q - hD q) * h - (μs - r * μd) * e
  · intro h
    rw [h]
    linear_combination (r - 1) * μu * zD q * e

/-- At `q = 1`: `S_{us} = r·S_{ud}` iff `μ_s = r·μ_d + (r − 1)·μ_u`. -/
theorem pair_ratio_iff_at_one (μu μd μs r : K) (h2 : IsUnit (2 : K)) :
    pairMassD (1 : K) μu μs = r * pairMassD (1 : K) μu μd ↔
      μs = r * μd + (r - 1) * μu := by
  have e : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h2
  rw [pairMassD_at_one _ _ h2, pairMassD_at_one _ _ h2]
  constructor
  · intro h
    linear_combination 2 * h - (μu + μs - r * (μu + μd)) * e
  · intro h
    rw [h]
    ring

/-- Isospin limit at `q = 1`: with `μ_u = μ_d`, the ratio `r` holds iff
`μ_s = (2r − 1)·μ_d`. -/
theorem isospin_strange_ratio_at_one (μd μs r : K) (h2 : IsUnit (2 : K)) :
    pairMassD (1 : K) μd μs = r * pairMassD (1 : K) μd μd ↔ μs = (2 * r - 1) * μd := by
  rw [pair_ratio_iff_at_one μd μd μs r h2]
  constructor <;> intro h <;> linear_combination h

end QOU.EightfoldWay.MesonGammaGammaRatioEquivalence
