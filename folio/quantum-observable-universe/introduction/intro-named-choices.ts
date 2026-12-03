import { introduction } from "../../schema/builders";

// The single register of named choices, at the end of Mathematics (moved from For physicists 2026-12-03) (owner card
// 2026-12-01, A1; originally "Add register (Rec.)"). Each choice has one ID
// here and its statement in the linked block; cited premises are listed separately.
export default introduction({
  label: "sec:introduction-named-choices",
  title: "Named choices",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-03",
      body: "Brought up to date with main (owner, 2026-12-03: consolidate and show dependencies). Added a Rests-on column and a Derived-given-named-choices table. N9/N10 follow the two-marker ruling (positive crossings for all matter, flavour is the strand weight T3). N13 cites rank two as derived from unitarity. N15 states the choice as the trace scale 1/dim V1, per the electroweak scope note. Dependencies were read off each linked block; ones that could not be confirmed were left blank.",
    },
    {
      kind: "status",
      date: "2026-12-03",
      body: "The open antecedent `MassTraceIsFibreCategorical` now has an instance: `QOU.BraidsAndKnots.FibreQuantumDimension.fibreQuantumDimensionTrace` (lean/BraidKnotOctonion/FibreQuantumDimensionTrace.lean, sorry-free, axioms propext/Classical.choice/Quot.sound) builds it from the quantum dimensions [dim V_λ]_q/[2]_q^3, checks the three Markov equations at z = q^3/(q^2+1), and composes with the forcing theorem. What remains assumed: the mass channel is read on the closed-diagram layer (named choice N13), and closure = quantum trace is cited (Turaev), not formalised.",
    },
    { kind: "status", date: "2026-12-01", body: "Register built by F12 (epic qou-mfx2, owner #10666 Phase 1). Sources: rem:mtower-assumed-principles items 1–10 (item 11, the Molien measure on the slot, is derived given positivity of the slot product: owner-rulings 2026-12-01, F18d #10673); particle-word statuses from owner-rulings rows OR:55, 69, 81, 91, 96, 97, 253, 312, 366–367, 512 (line numbers in docs/coordination/owner-rulings.md at 2026-12-01); state choices from rem:mass-roles-as-states, F19 #10650/#10677, F3c #10682. Cited premises from F20 (#10667, #10681; computations/probes/mtower/f12n_bdv_preregistration.md). Total named choices: 25. Not counted: the calibrations CAL-1/2/3 (a separate class, three-calibration discipline) and the meson word, whose two statements disagree (reported as open)." },
    { kind: "status", date: "2026-12-01", body: "N26 added (component principle; the meson is the Hopf class σ₀^{±2}). Owner ruling 2026-12-01, verbatim \"Meson = Hopf (Rec.),Seek swap-breaker\" (#10757). Total named choices: 26. The gluon's colour block ((3,1) vs (2,1,1) in H₄, exchanged by ψ) stays open and is not counted." },
    { kind: "status", date: "2026-12-01", body: "N27 added: Choice.PalatiniAction4D, the gravity term taken to be the Palatini four-form with a central frame (owner, relayed by the M_tower lead ~18:40Z: \"are we using it impleict? if so register and put in paper\"; used implicitly by prop:variational-equations). Renumbered from N26 after #10764 took N26. Total named choices: 27. Lean QOU/Gravity/PalatiniTraceReversal.lean (#10767)." },
    { kind: "status", date: "2026-12-01", body: "N28 added: Choice.CategoricalGravityIsPalatini (owner card answer \"Register identification\", relayed by the M_tower lead). The identification is three readings: a rank-4 frame with ε, tr_A R_∫ as Scal, q as the normalisation (result computations/probes/gravity/palatini_vs_categorical_result.md, #10782). Total named choices: 28 (F18 does not register a gluon choice: owner ruled the (3,1) block derived)." },
    { kind: "status", date: "2026-12-01", body: "N14 retired (promoted from Conditional to Derived as `prop:koide-fibre-generation-weight` under Ruling D + owner selection Q1-B + the 2026-12-01 Canonical Mathematical Object ruling: unique cyclic post-τ module trace tr_R on End_R(τ(V)^⊗3) + algebraic q → 1 exterior-rank exclusion `classical_flip_exterior_rank_two` / `koide_classical_match_forces_two` in `QOU/StandardModel/KoideQVersion.lean`, zero BDV citation). Slot N14 retained in-place with fallback remark so N15–N28 IDs stay fixed; total active named choices: 27." },
    { kind: "status", date: "2026-12-03", body: "N29 added (owner card \"Add N29 to the named-choice list\"): the Reeb root ζ with ζ^Ω = 1; the torus orientation is fixed by the braiding, i.e. the time ordering (owner, 15:11Z). Total active named choices: 28. The register is now a table, moved to the end of the Mathematics section (owner, 15:16Z: \"I want the choices, table and one... And 29 put into the end of 'for mathcians'\")." },
    { kind: "status", date: "2026-12-03", body: "Easy-choice pass (owner \"go\" on \"All four candidates\", 16:10Z). N22 retired as derived: the colour-fidelity block itself derives the stretch criterion from the vacuum form, orientation and cluster decomposition and calls the stretch reading an interpretation. N13 restated: the choice is that the mass trace is the categorical trace of the rank-two fibre; z is then forced by prop:markov-trace-frobenius-selection (whose antecedent the corpus marks open). N5 trimmed: the trefoil is a recorded fallback. N25 kept: the slot product converges for every x > -q, so convergence does not force x = 1/R; the block already calls it a convention. Total active named choices: 27." },
  ],
});
