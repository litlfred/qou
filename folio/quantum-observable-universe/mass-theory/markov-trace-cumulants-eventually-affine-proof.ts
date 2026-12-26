import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-trace-cumulants-eventually-affine",
  title: "Proof: every cumulant of the centred Temperley–Lieb generator sum is eventually affine",
  uses: ["prop:markov-trace-cumulants-eventually-affine"],
});
