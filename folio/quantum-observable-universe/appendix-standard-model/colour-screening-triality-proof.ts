import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-screening-triality",
  of: "prop:colour-screening-triality",
  title: "Proof of triality is conserved under gluon dressing, so the fundamental string cannot break while the adjoint string can",
  lean: { ref: "qou:QOU.StandardModel.ColourScreeningTriality.triality_fusion" },
  uses: ["prop:colour-screening-triality"],
});
