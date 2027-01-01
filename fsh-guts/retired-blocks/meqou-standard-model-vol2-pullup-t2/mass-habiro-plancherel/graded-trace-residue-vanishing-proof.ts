import { proof } from "../../schema/builders";

export default proof({
  label: "prf:graded-trace-residue-vanishing",
  of: "prop:graded-trace-residue-vanishing",
  title: "Proof that the residue spectral sum stops at the confinement level",
  uses: ["prop:graded-trace-residue-vanishing", "prop:graded-trace-block-sum"],
});
