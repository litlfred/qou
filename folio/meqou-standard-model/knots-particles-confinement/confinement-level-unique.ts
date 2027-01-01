import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-level-unique",
  title: "Uniqueness of the confinement level",
  lean: { ref: "qou:QOU.HeckeTL.BlockEnergyLevel.level_unique",
    validation: "not_checked",
  },
  uses: [
    "prop:confinement-level-exists",
    "meqou-geometry-and-mass:def:local-shadow-ordering",
  ],
  tags: ["uniqueness", "confinement", "filtration"],
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated for the level read from the block terms of the trace (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb). Lean: `level_unique`." },
  ],
});
