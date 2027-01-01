import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ns-kummer-specialisation-consequence",
  title: "Consequence for internal NS-singularity and its curve-restriction limit",
  interprets: "prop:ns-kummer-specialisation",
  uses: ["meqou-foundations:thm:qu-to-qou", "prop:ns-kummer-specialisation"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ; see the disclaimer in [the Descartes NS theorem](#thm:ns-singularity-descartes)" },
  ],
  tags: ["kummer", "obstruction", "navier-stokes", "blowup"],
});
