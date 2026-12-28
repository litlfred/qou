import { proof } from "../../schema/builders";

export default proof({
  label: "prf:parabolic-pair-family",
  of: "prop:parabolic-pair-family",
  title: "Proof of the P_N family identities",
  uses: ["prop:parabolic-pair-family"],
  lean: { ref: "qou:QOU.EightfoldWay.ParabolicPairFamily.parabolic_pair_family" },
});
