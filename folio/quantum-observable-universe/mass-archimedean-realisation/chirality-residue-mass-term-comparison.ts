import { remark } from "../../schema/builders";

export default remark({
  label: "rem:chirality-residue-mass-term-comparison",
  interprets: "conj:chirality-residue-mass-term",
  title: "Comparison of the chirality residue with measured nuclear binding energies",
  uses: ["conj:chirality-residue-mass-term"],
});
