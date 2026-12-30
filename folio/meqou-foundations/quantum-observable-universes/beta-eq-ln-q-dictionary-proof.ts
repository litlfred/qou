import { proof } from "../../schema/builders";

export default proof({
  label: "prf:beta-eq-ln-q-dictionary",
  title: "Proof of the beta = ln q Boltzmann--Frobenius dictionary",
  lean: { ref: "qou:QOU.Transcendental.Core.BetaDictionary.beta_dictionary_every_item" },
  uses: [
    "prop:beta-eq-ln-q-dictionary",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Formal names and formal-status wording moved from the prose by the jargon/voice drain (2026-12-14, issue #14394), verbatim: «The Lean file `QOU/Core/QBetaEnergyDictionary.lean` proves the first three steps abstractly, for maps $\\exp$ and $\\log$ satisfying the inverse and monotonicity properties used above: `QOU.Thermo.boltzmann_energyOf`, `energyOf_unique`, `energyOf_le_iff` and `partition_sum_eq`. $\\square$»" },
  ],
});
