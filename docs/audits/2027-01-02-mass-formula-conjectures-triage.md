# Four mass-formula conjectures (mass-archimedean-realisation): verdicts, 2027-01-02

Thread "Narrow the mass tower's unknowns", handed over by "Settle the Archimedean mass conjectures".
Lean: `QOU/MassTheory/MassFormulaConjectureTriage.lean` (Lean 4.35 + Mathlib, compiles, no sorry). No page changed.

| Conjecture | Verdict | Why |
|---|---|---|
| conj:q-integer-mass-formula | a fitted reading, not a conjecture: bin or restate as a labelled fitted table | Audit M2 (2026-11-28) already found the coefficients fitted to the semi-empirical formula and the old class uninhabitable. The only structure the table carries is the shared [7]: 2·a_A = 3·a_V and 2[2]·a_P = [3]·a_V at every q (`bw_coefficient_ratios`). No Hecke derivation of the five products is known. |
| conj:mass-formula-regime-switching | empty as worded: remark or bin | "A single evaluation that does not branch on A" exists for ANY three evaluations: `regime_selector` writes (1 − s₃)B_I + (s₃ − s₅)B_II + s₅B_III with branch-free selectors s_k = min 1 (A − k). So the claim holds whatever B_I, B_II, B_III are. What is proved (where the boundaries fall, prop:pair-graph-regime-trichotomy) stays. Bean qou-dnoz. |
| conj:hook-weight-derivation | a definition (choice) | prop:hook-weight-two-two proves the weight w_[2,2](4) (1/6 at q = 1). That β₄ = −½·w is the Φ₄ coefficient is not derived from anything; it is the choice. Bean qou-6fc7. |
| conj:six-term-per-derivation-weights | a definition (the assembly) | The six scales are chosen units (E_{0,β}, α = 8G·m_e, m_e). The Lean `binding_assembly` is a definition plus two small facts. In the numerical evaluation E_{0,β} is the measured free-neutron Q-value, a comparison input and not in the statement. Lead, untested: def:decay-energy-scale gives Q_β = |ε|Λ − m_e inside the model, which could replace that measured input (a number change, Carl's tap). |

## Lean reference problems found (page metadata, not math)
- hook-weight-derivation.ts cites `qou:QOU.EightfoldWay.beta4_hook` with validation "leanok", but no such declaration exists on main (only `beta4` in HeckeFourStrandBrunnian, a different object).
- mass-formula-regime-switching.ts cites `qou:QOU.BraidKnot.regimeSwitchedBinding`; not found on main either.
- q-integer-mass-formula cites `binding_energy_bw`, which lives in QOU/Transcendental/Confinement/QIntegerMassFormula.lean (over ℝ).
