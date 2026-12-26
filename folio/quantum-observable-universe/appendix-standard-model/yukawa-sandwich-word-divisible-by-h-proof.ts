import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yukawa-sandwich-word-divisible-by-h",
  of: "prop:yukawa-sandwich-word-divisible-by-h",
  title: "Proof of under the sandwich reading every Yukawa row word is h times an algebra element, so it vanishes classically",
  lean: { ref: "qou:QOU.StandardModel.Sm36YukawaVertex.pow_eight_sub_one" },
  uses: ["prop:yukawa-sandwich-word-divisible-by-h"],
});
