import { identification } from "../../schema/builders";

export default identification({
  label: "ident:pnp-cost-model-identification",
  title: "Observation-return cost-model identification: exact degree-zero trace oracle versus Born-rule sampling",
  uses: [
    "rem:pnp-hochschild-two-axis-split",
    "rem:pnp-toda-valiant-counting-barriers",
    "rem:pnp-transseries-grade-vs-cancelled-surreal",
    "quantum-observable-universe:prop:bounded-width-trace-cost",
    "quantum-observable-universe:prop:flw-jones-wenzl-density",
  ],
  cites: ["jaeger1990", "freedman2003", "aharonov2009"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Separated as an explicit kind: 'identification' block per the 2026-12-15 IdentificationBlock ruling (owner-rulings.md:18) and QOU.InformationTheory.ComplexityDictionaryOptions (retired to fsh-guts 2026-12-26, owner card), isolating the physical-to-computational return-model choice from the proved Hecke algebra and formal conjectures.",
    },
  ],
  tags: ["P-vs-NP", "identification", "cost-model", "BQP", "rung-1b"],
});
