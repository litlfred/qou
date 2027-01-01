import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:li11-depth-reduction",
  title: "Weight-2 depth reduction of $\\mathrm{Li}_{1,1}$",
  uses: ["meqou-foundations:prop:weight-two-li11-depth-reduction", "prop:bloch-group-quotient-construction"],
  cites: ["gangl2016-weight4", "goncharov1995", "suslin1991"],
  tags: ["multiple-polylogarithm", "depth-reduction", "bloch-group", "exterior-square", "lean-construction"],
  lean: {
    ref: "qou:QOU.Li11DepthReduction.li11_depth_reduction_full",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): formal status of the then cited analytic identity (proved on 2026-12-23, `li11_depth_reduction_full`). The closing back-reference to conj:depth-2-identification-bloch-suslin replaces the forward link that block had to this one." },
  ],
});
