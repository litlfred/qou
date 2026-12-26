import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-weighted-determinant-block-sum",
  of: "prop:q-weighted-determinant-block-sum",
  title: "Proof of the inversion-weighted determinant of a block sum of a three-by-three and a two-by-two matrix is the product of the two",
  lean: { ref: "qou:QOU.StandardModel.N32N34RibbonDualityAndSUq5UnimodularityAttack.invCount_permBlock" },
  uses: ["prop:q-weighted-determinant-block-sum"],
});
