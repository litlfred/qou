import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluing-matrices-of-punctured-torus-bundles",
  of: "prop:gluing-matrices-of-punctured-torus-bundles",
  title: "Proof: The gluing matrices of the punctured-torus bundles of $R^aL$",
  uses: ["prop:gluing-matrices-of-punctured-torus-bundles", "prop:gluing-equations-give-a-bloch-class"],
  lean: { ref: "qou:QOU.Archimedean.PuncturedTorusBundleClass.two_smul_mem_blochGroup" },
});
