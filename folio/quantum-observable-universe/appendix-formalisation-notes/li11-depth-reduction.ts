import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:li11-depth-reduction",
  title: "Weight-2 depth reduction of $\\mathrm{Li}_{1,1}$ at the level of the symbol",
  uses: ["prop:bloch-group-quotient-construction"],
  cites: ["gangl2016-weight4", "goncharov1995", "suslin1991"],
  tags: ["multiple-polylogarithm", "depth-reduction", "bloch-group", "exterior-square", "lean-construction"],
  lean: {
    ref: "qou:QOU.Li11DepthReduction.Li11Data.dehnSuslin₂_li11_reduction",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): formal status of the cited analytic identity: \"The analytic identity is cited, not formalised.\" The closing back-reference to conj:depth-2-identification-bloch-suslin replaces the forward link that block had to this one." },
  ],
});
