import { proof } from "../../schema/builders";

export default proof({
  label: "prf:assembly-projector-exists",
  title: "Proof of Existence of the symmetric-block assembly projector",
  lean: { ref: "qou:QOU.BraidKnotOctonion.AssemblyProjector.assembly_projector_every_item" },
  uses: [
    "prop:assembly-projector-exists",
    "def:molecular-assembly-projector",
    "def:parabolic-hecke-subalgebra",
    "meqou-foundations:prop:hecke-standard-basis",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The basis theorem for T_w is linked to prop:hecke-standard-basis, which proves it, instead of cited.",
    },
  ],
});
