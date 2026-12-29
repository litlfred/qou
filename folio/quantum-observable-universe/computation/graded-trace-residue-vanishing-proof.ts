import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-trace-residue-vanishing",
  of: "prop:graded-trace-residue-vanishing",
  title: "Proof that sums of residues stop at the confinement level",
  uses: ["prop:graded-trace-residue-vanishing", "prop:graded-trace-block-sum"],
});
