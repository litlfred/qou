import { proof } from "../../schema/builders";

export default proof({
  label: "prf:power-counting-cut-is-finiteness",
  of: "prop:power-counting-cut-is-finiteness",
  title: "Proof of for a graded coupling ring without zero divisors, the power-counting cut, finitely many coupled operator degrees, and no negative-degree coupling are equivalent",
  lean: { ref: "qou:QOU.StandardModel.N63CouplingCutFiniteness.cut_tfae" },
  uses: ["prop:power-counting-cut-is-finiteness"],
});
