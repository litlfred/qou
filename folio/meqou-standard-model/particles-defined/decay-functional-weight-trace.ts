import { definition } from "../../schema/builders";

/**
 * Was conjecture C1. Owner card 2026-12-04 (16:40Z) "C1 definition, C2 selection": the Lean class
 * `DecayFunctionalIsWeightTrace` is inhabited by the functional it names
 * (`BetaDecayConjectureAudit.decayFunctionalIsWeightTrace_of_def`), so it is a definition. The class
 * is stated for the earlier quark label; `decayFunctional_eq_neg` relates it to the functional here.
 */
export default definition({
  label: "def:decay-functional-weight-trace",
  defines: ["decay-functional"],
  title: "The β-decay functional: the difference of the two $T^3$ components of the weight-space trace",
  lean: { ref: "qou:QOU.Nuclear.BetaDecayConjectureAudit.decayFunctional" },
  tags: ["beta-decay"],
  uses: ["def:sector-labelled-mass", "def:labelled-mass-trace", "meqou-geometry-and-mass:def:mass-identity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Moved to the ruled label (d on K = q, 2026-12-05): eps_p carries q^{-1} and eps_n carries q; before, they were exchanged. The functional changes sign on the selected elements, so |eps| and Q_beta do not change. Lean: `decayFunctional`, with `decayFunctional_eq_neg` (relation to `weightTraceFunctional`, which keeps the earlier label) and `decayFunctional_V3`. Owner card of 2026-12-26, option \"Yes, fix both and open a PR\"." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"(reading R2; [C3](#conj:decay-energy-scale))\". Reversed: C3 now links back to this definition." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"Lean: `weightTraceFunctional` in [`BetaDecayConjectureAudit.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/BetaDecayConjectureAudit.lean); class `DecayFunctionalIsWeightTrace` in [`DecayConjectures.lean`](../../quantum-observable-universe/lean/QOU/Nuclear/DecayConjectures.lean).\"" },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): N33 \"(owner, 2026-12-04)\"; \"the class `DecayFunctionalIsWeightTrace` is a theorem about the sector masses (`sectorDecay_isWeightTrace`)\"; reading R2 \"owner 2026-12-07\"." },
    { kind: "note", date: "2026-12-14", body: "Moved from the prose in the jargon and one-voice pass of 2026-12-14 (#14394): \"The Lean class `DecayFunctionalIsWeightTrace` is satisfied by this functional by construction (`decayFunctionalIsWeightTrace_of_def`), so it is a definition, not a hypothesis.\"" },
  ],
});
