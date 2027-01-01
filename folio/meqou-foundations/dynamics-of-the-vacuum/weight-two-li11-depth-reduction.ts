import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:weight-two-li11-depth-reduction",
  title: "Weight-two depth reduction of $\\mathrm{Li}_{1,1}$ in analytic, formal, and Dehn--Suslin symbol form",
  lean: {
    ref: "qou:QOU.Li11DepthReduction.li11_depth_reduction_full",
    validation: "leanok",
  },
  uses: ["prop:pre-bloch-pentagon-quotient"],
  cites: ["gangl2016-weight4", "goncharov1995", "suslin1991"],
  tags: ["multiple-polylogarithm", "depth-reduction", "bloch-group", "exterior-square"],
});
