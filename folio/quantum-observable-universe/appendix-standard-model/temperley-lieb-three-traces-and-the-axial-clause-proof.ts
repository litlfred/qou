import { proof } from "../../schema/builders";

export default proof({
  label: "prf:temperley-lieb-three-traces-and-the-axial-clause",
  of: "prop:temperley-lieb-three-traces-and-the-axial-clause",
  title: "Proof of traces on the three strand Temperley Lieb algebra form a two dimensional space with a unique Markov state, and the axial clause of the axial Cabibbo conjecture is five thirds of a Jones Wenzl trace",
  lean: { ref: "qou:QOU.StandardModel.WeakAxialCabibboCayleyStructure.q_free_sum_rule" },
  uses: ["prop:temperley-lieb-three-traces-and-the-axial-clause"],
});
