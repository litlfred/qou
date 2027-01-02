import { definition } from "../../schema/builders";

export default definition({
  label: "def:confinement-level",
  defines: ["confinement-level"],
  title: "Confinement level read from the block terms of the trace",
  lean: { ref: "qou:QOU.HeckeTL.BlockEnergyLevel.level",
    validation: "leanok",
  },
  uses: ["meqou-foundations:def:hecke-normal-form"],
  cites: [],
  tags: [
    "confinement",
    "filtration",
    "shadow-price",
    "subalgebra",
    "knot-operator",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "The level is now read from the block terms of the Markov trace, not from membership of T_w in J^\u2113, which is the same for every braid (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb). Lean: `QOU.HeckeTL.BlockEnergyLevel.level`, over any commutative ring." },
  ],
});
