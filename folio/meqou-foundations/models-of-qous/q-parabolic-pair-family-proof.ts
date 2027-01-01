import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-parabolic-pair-family",
  title: "Proof of the parabolic $q$-integer pair family identities",
  of: "prop:q-parabolic-pair-family",
  uses: ["prop:q-parabolic-pair-family"],
  lean: { ref: "qou:QOU.EightfoldWay.ParabolicPairFamily.parabolic_pair_family" },
});
