import { proof } from "../../schema/builders";

export default proof({
  label: "prf:four-row-plancherel-hankel",
  of: "prop:four-row-plancherel-hankel",
  title: "Proof: The sum of the $q$-Plancherel weights over shapes with at most four rows is, up to an explicit factor, a coefficient of a $4 \\times 4$ Hankel determinant",
  uses: ["prop:four-row-plancherel-hankel"],
  lean: { ref: "qou:QOU.Nuclear.SU4FourRowHankelNormalization.z4_eq_hankel_det_coeff" },
});
