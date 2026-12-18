/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.CkmCyclicSelectionRuleTexture

set_option autoImplicit false

/-!
# Folio block Lean companion — `conj:ckm-three-plus-one-lines`

The conjecture is the zero-instance class
`QOU.StandardModel.CkmCyclicSelectionRuleTexture.ThreePlusOneLinesPremise`: three of the four
`C₅` eigenlines of `H^{1,0}(Bring)` (charges `q₁, q₂, q₃ ∈ ℤ/5`) are the quark generations, the
fourth (charge `d`) is the coupling line, and the spurion carries charge `±d`. This file bundles
what the class implies, with the class as an explicit instance hypothesis, together with the
proved no-go (no `D₅`-stable or real triple) and uniqueness (one texture up to `S₅`). No
instance is provided, no proof holes.

-- Ref: [grimus-joshipura-lavoura-tanimoto2004] abelian realisation of texture zeros
-- Ref: [leitner2026] conj:ckm-three-plus-one-lines — content block
-/

namespace QOU.StandardModel.CkmThreePlusOneLinesBlock

open QOU.StandardModel.ComplexSkewCayleyJarlskog
open QOU.StandardModel.CkmCyclicSelectionRuleTexture

/-- **If the three-plus-one lines premise holds** (generation 2 the middle line `3d`): the
coupling clause is equivalent to "charged and connecting", and selection-supported generators in
both sectors are nearest-neighbour in a common ordering. -/
theorem conj_ckm_three_plus_one_lines_consequences {R : Type*} [CommRing R]
    (q1 q2 q3 d s : ZMod 5) [ThreePlusOneLinesPremise q1 q2 q3 d s] (hmid : q2 = 3 * d)
    (du1 du2 du3 : R) (w12 w13 w23 : CkmGauss R)
    (dd1 dd2 dd3 : R) (z12 z13 z23 : CkmGauss R)
    (hu : SelectionSupported s q1 q2 q3 du1 du2 du3 w12 w13 w23)
    (hd : SelectionSupported s q1 q2 q3 dd1 dd2 dd3 z12 z13 z23) :
    (∀ t : ZMod 5, (t = d ∨ t = -d) ↔ (t ≠ 0 ∧ Connected3 t q1 q2 q3)) ∧
    skewGeneral3 du1 du2 du3 w12 w13 w23 = skewNearest3 w12 w23 ∧
    skewGeneral3 dd1 dd2 dd3 z12 z13 z23 = skewNearest3 z12 z23 :=
  ⟨three_plus_one_coupling_iff_connects q1 q2 q3 d s,
    three_plus_one_gives_common_texture q1 q2 q3 d s hmid du1 du2 du3 w12 w13 w23
      dd1 dd2 dd3 z12 z13 z23 hu hd⟩

/-- **The proved frame around the premise (standard).** No three distinct non-zero charges of
`ℤ/5` are negation-stable (no `D₅`-stable or real triple), and multiplying by a unit of `ℤ/5`
(the normaliser of `C₅` in `S₅`) preserves adjacency (one texture up to `S₅`). -/
theorem ckm_three_plus_one_lines_frame :
    (∀ a b c : ZMod 5, a ≠ b → b ≠ c → a ≠ c → a ≠ 0 → b ≠ 0 → c ≠ 0 →
      ¬ (InTriple (-a) a b c ∧ InTriple (-b) a b c ∧ InTriple (-c) a b c)) ∧
    (∀ u s a b : ZMod 5, u ≠ 0 → (Adj (u * s) (u * a) (u * b) ↔ Adj s a b)) :=
  ⟨zmod5_no_negation_stable_triple, zmod5_unit_scaling_adj⟩

end QOU.StandardModel.CkmThreePlusOneLinesBlock
