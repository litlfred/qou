import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:physical-units-gap-linear",
  lean: { ref: "qou:QOU.physical_units_gap_every_item",
    validation: "not_checked",
  },
  title: "The physically normalised gap vanishes linearly at $q = 1$",
  tags: ["symmetric-point", "mass-gap", "crossing-energy"],
  uses: ["def:crossing-energy"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.physical_units_gap_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
  ],
});
