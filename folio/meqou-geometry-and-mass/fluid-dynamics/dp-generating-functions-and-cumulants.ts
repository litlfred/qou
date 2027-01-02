import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:dp-generating-functions-and-cumulants",
  renamedFrom: ["thm:divided-power-generating-functions"],
  title: "Divided-power generating functions: binomial products, cumulants, involutions, and Todd series",
  lean: { ref: "qou:MathlibExt.DividedPowerSeries.generating_functions_every_item", validation: "leanok" },
  proofs: ["prf:dp-generating-functions-and-cumulants"],
  uses: ["thm:dp-exponential-and-logarithm"],
  cites: ["berthelot1974"],
  tags: ["commutative-ring", "divided-powers", "generating-functions", "cumulants"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.DividedPowerSeries.generating_functions_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21257." },
  ],
});
