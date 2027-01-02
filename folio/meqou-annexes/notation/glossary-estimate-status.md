A value the model computes and sets beside a measured value carries two statuses: how the value was made, and how well it agrees with the measurement. The two are independent. A close agreement says nothing about how a value was made, and a value made from the inputs alone may still disagree with measurement.

*How the value was made.* Exactly one of the following holds, checked in this order. Tables name them by the short words calibration, selected, external formula, unclassified, conditional, identification, SM axioms and derived.

- :defterm[Calibration estimate]{#estimate-status-calibration}: the quantity is one of the three measured inputs (the electron mass, the proton-to-electron mass ratio that fixes $q_0$, and the charged-pion mass). It is not a prediction.
- :defterm[Selected estimate]{#estimate-status-selected}: something in the computation (a pair, a grid cell, a chart, a branch, a truncation order) was chosen from alternatives because it lands near the measured value. A selected value is a fit, whatever its agreement. One selected ingredient makes the whole estimate selected.
- :defterm[External-formula estimate]{#estimate-status-external-formula}: the value is a formula taken from the literature, evaluated at values the model computes. The formula is not derived in the model, so the estimate tests the formula and the model together. Each such formula is tracked until it is derived or the row is withdrawn.
- :defterm[Unclassified estimate]{#estimate-status-unclassified}: nothing in the corpus decides the status yet. The gap is shown, not filled.
- :defterm[Conditional estimate]{#estimate-status-conditional}: the value is computed from the inputs but rests on a named, unproved hypothesis (a conjecture, a conditional class, an unproved step, or an input that is itself conditional). Proving a statement under a hypothesis does not establish the hypothesis.
- :defterm[Identification estimate]{#estimate-status-identification}: the value is computed from the inputs, and every hypothesis it rests on is an identification, a reading that a physical quantity is a proved or defined algebraic object. A reading is tested by the comparison and is never proved inside the model, so no conjecture is outstanding.
- :defterm[SM-axioms estimate]{#estimate-status-sm-axioms}: the value is computed from the inputs, every step is proved or exact, and every choice it uses is fixed by the axioms S0, S1 and S2 of [the Standard Model](#meqou-standard-model:def:standard-model). The label names the axioms used. Agreement with measurement does not make such a choice a selection, because the axiom is stated once for the whole model and not for the value. An estimate that also has a selected ingredient is a selected estimate, and its label names both.
- :defterm[Derived estimate]{#estimate-status-derived}: the value is computed from the inputs alone, every step proved or exact computation, with nothing chosen by its closeness to the measurement.

*How well it agrees.* Write $r = f - y$ for the residual of the model value $f$ against the measured value $y$, and $u$ for the combined standard uncertainty, the root sum of squares of the measurement's standard uncertainty, the uncertainty propagated from the inputs, and any model uncertainty. The pull is $r/u$.

Tables name these by the short forms by construction, within 1σ, within 3σ, discrepant and not compared.

- :defterm[Agreement by construction]{#estimate-status-by-construction}: the measurement was one of the inputs.
- :defterm[Agreement within 1σ]{#estimate-status-within-1-sigma}: $|r/u| \le 1$.
- :defterm[Agreement within 3σ]{#estimate-status-within-3-sigma}: $1 < |r/u| \le 3$.
- :defterm[Discrepant estimate]{#estimate-status-discrepant}: $|r/u| > 3$.
- :defterm[Estimate not compared]{#estimate-status-not-compared}: no measurement with a stated uncertainty is available.

A quantity is an :defterm[open quantity]{#estimate-status-open} when the model does not yet reproduce it, that is, when its agreement is discrepant. Openness is read off the second status and is not a third one. The measured values enter only here, at the comparison; no measured value enters a proof.
