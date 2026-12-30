import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:assembly-projector-exists",
  title: "Existence of the symmetric-block assembly projector",
  lean: {
    ref: "qou:QOU.BraidKnotOctonion.AssemblyProjector.assembly_projector_every_item",
    validation: "leanok",
  },
  uses: ["def:molecular-assembly-projector"],
  cites: ["wenzl1988", "kassel1995"],
  tags: [
    "assembly-projector",
    "existence",
    "idempotent",
    "q-young-symmetrizer",
    "delocalization",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BraidKnotOctonion.AssemblyProjector.assembly_projector_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21263." },
  ],
});
