import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gs-archimedean-agreement",
  uses: ["meqou-foundations:rem:jones-invariant-base-change"],
  renamedFrom: ["conj:gs-archimedean-agreement-trace", "conj:gs-archimedean-agreement-residue"],
  title: "Evaluating the Jones polynomial commutes with computing it",
  lean: { ref: "qou:QOU.LinkCarrier.IsJones.eq_eval", validation: "leanok" },
  cites: ["jones1987"],
  tags: ["jones-polynomial", "archimedean-agreement", "base-change"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Replaces two conjectures that compared two numbers up to a free tolerance (owner card 2026-12-27). The former text is in the Recycle Bin, fsh-guts/retired-blocks/six-conjecture-classes." },
  ],
});
