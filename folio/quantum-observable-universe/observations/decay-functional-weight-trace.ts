import { definition } from "../../schema/builders";

/**
 * Was conjecture C1. Owner card 2026-12-04 (16:40Z) "C1 definition, C2 selection": the Lean class
 * `DecayFunctionalIsWeightTrace` is inhabited by the functional it names
 * (`BetaDecayConjectureAudit.decayFunctionalIsWeightTrace_of_def`), so it is a definition.
 */
export default definition({
  label: "def:decay-functional-weight-trace",
  defines: ["decay-functional"],
  title: "The β-decay functional: the difference of the two $T^3$ components of the weight-space trace",
  lean: { ref: "qou:QOU.Nuclear.BetaDecayConjectureAudit.weightTraceFunctional" },
  tags: ["beta-decay"],
  uses: ["def:sector-labelled-mass", "def:labelled-mass-trace", "def:mass-identity"],
});
