import { remark } from "../../schema/builders";

export default remark({
  label: "rem:jones-invariant-base-change",
  renamedFrom: [
    "rem:gs-archimedean-agreement",
    "conj:gs-archimedean-agreement-trace",
    "conj:gs-archimedean-agreement-residue",
  ],
  title: "Evaluating the Jones polynomial commutes with computing it",
  lean: { ref: "qou:QOU.LinkCarrier.IsJones.eq_eval", validation: "leanok" },
  uses: [],
  cites: ["jones1987"],
  tags: ["jones-polynomial", "archimedean-agreement", "base-change", "ring-first"],
});
