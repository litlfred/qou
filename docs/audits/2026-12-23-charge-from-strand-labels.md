# The electric charge is read from the strand labels, not from the braid

Lean: `QOU/StandardModel/ChargeFromStrandLabels.lean` (no `sorry`; axioms `propext`,
`Classical.choice`, `Quot.sound`).

## Question

The scorecard row `charge_Q` rests on the reading `Q = writhe/2`. Which invariant of the
particle words gives the charge?

## What was known

- `rem:half-writhe-not-electric-charge` and `NucleonWritheCharge.lean`: proton and neutron carry
  the same word `(σ₀σ₁⁻¹)³`, of writhe 0, so the charge is no function of the word.
- `rem:lepton-word-gauge-ledger`: the charge lives on the module, not on the word.
- `SixStrandClusterChargeGellMannNishijima.derived_quark_charges_unique`: `q_u - q_d = 1` and a
  neutral `udd` give `2/3` and `-1/3`.

These leave open a reading that uses the braid and the labels together, such as the crossing
counts between up and down strands.

## What is proved

A charge reading `F(s, x)` depends on the labels `s` and the braid `x`. The one law asked of the
braid part is that it adds up when braids that keep the labels are stacked.

1. The nucleon word is a product of commutators of pure braids, because its three linking numbers
   vanish. So `F(s, V³) = F(s, 1)` for all labels: the braid adds nothing to a nucleon's charge.
2. On equal labels, `F(s, x) = F(s, 1) + w(x) c`.
3. If a crossing of two equal strands leaves the reading unchanged, `c = 0`
   (`uniform_reading_eq_labels_of_crossing`). The charge of `reeb-charge-circle` is the weight of
   the Reeb grading. When the crossing preserves that weight, this is the case at hand. That the
   crossing preserves it is an input here, not proved. A second
   route: the paper's two tau candidates `σ₀⁶σ₁⁻¹` (the ruled tau word) and `σ₀⁵σ₁σ₀` (a rotation
   of the other candidate `σ₀⁶σ₁`) have writhe 5 and 7, so if both have one charge and `A` has no
   2-torsion, `c = 0` (`writhe_coefficient_eq_zero`). Only one of them is the tau, so that
   hypothesis is the stronger one.
4. If uncrossed strands have the sum of their label charges and `udd` is neutral, then with `e` the
   charge of `uud`: `3 q(u) = 2e`, `3 q(d) = -e`, and a nucleon word with `a` up strands has charge
   `(a - 1) e`. The step `q_u - q_d = 1` is not needed.

## What stays an input

- the stacking law, and additivity over uncrossed strands;
- the neutrality of `udd`, or in its place the neutral lepton of `prop:neutral-lepton-fixes-charges`;
- the unit `e`, and its sign (convention N37).

The neutrality of `udd` is not consistent with every choice of volume forms. With the two
separate volume forms `Λ²V ≅ 𝟙` and `Λ³W ≅ 𝟙` of the present definitions, the proton has charge
`t` and the neutron `−t` (`QOU/EightfoldWay/ChargeVersusVolumeForms.lean`, draft #18831). So under
those forms the hypothesis holds only when `e = 0`, up to `3`-torsion. With one joint form
`Λ²V ⊗ (Λ³W)* ≅ 𝟙` a neutral neutron is allowed but not forced: the proton is `h + 3y` and the
neutron `−h + 3y` (`JointVolumeForm.lean`, same draft). Which forms the definitions use is the
author's choice; this result needs one that allows a neutral `udd`.

A reading that is not additive under stacking is not covered. The Milnor triple linking number of
the closure is not excluded: on pure braids it is not a homomorphism.

## Literature

The abelianisations of the braid and pure braid groups are classical (Artin, *Theorie der Zöpfe*,
1925). The label formula is the Gell-Mann–Nishijima relation on three strands (Gell-Mann 1956).
