import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strand-spin-on-the-mixed-block",
  of: "prop:strand-spin-on-the-mixed-block",
  title: "Proof: The spin of one strand on the mixed-symmetry block, and the number 5/3",
  uses: ["prop:strand-spin-on-the-mixed-block"],
  lean: { ref: "qou:QOU.QBeta.AxialBlockEigenweight.sum_trace_Msq" },
});
