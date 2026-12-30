import { proof } from "../../schema/builders";

export default proof({
  label: "prf:chirality-residue-mass-term",
  renamedFrom: ["prf:chirality-residue-mass-term-sketch", "rem:chirality-residue-mass-term-sketch"],
  title: "Proof of the split by content sum",
  uses: ["prop:chirality-residue-mass-term"],
});
