import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weight-two-li11-depth-reduction",
  renamedFrom: ["prop:li11-depth-reduction"],
  title: "Weight-two depth reduction of $\\mathrm{Li}_{1,1}$ in analytic, formal, and Dehn--Suslin symbol form",
  lean: {
    ref: "qou:QOU.Li11DepthReduction.li11_depth_reduction_full",
  },
  uses: ["prop:pre-bloch-pentagon-quotient"],
  proofs: ["prf:weight-two-li11-depth-reduction"],
  cites: ["gangl2016-weight4", "goncharov1995", "suslin1991"],
  tags: ["multiple-polylogarithm", "depth-reduction", "bloch-group", "exterior-square"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Moved from Annex E (`prop:li11-depth-reduction`) under bean `qou-axp1` Tranche A14 (owner move-not-copy ruling, 2027-01-01); kind (`proposition`) and source `lean` validation mark preserved. Lean module moved alongside as `weight-two-li11-depth-reduction.lean`.",
    },
  ],
});
