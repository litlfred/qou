import { proof } from "../../schema/builders";

export default proof({
  label: "prf:annular-label-universal-trace",
  of: "prop:annular-label-universal-trace",
  title: "Proof of every trace on an algebra factors uniquely through its cocentre, so the annular label sees exactly what traces see",
  lean: { ref: "qou:QOU.StandardModel.AnnularLabelUniversalTrace.label_mul_comm" },
  uses: ["prop:annular-label-universal-trace"],
});
