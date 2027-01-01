import { proof } from "../../schema/builders";

export default proof({
  label: "prf:gluing-equations-give-a-bloch-class",
  of: "prop:gluing-equations-give-a-bloch-class",
  title: "Proof: Gluing equations with symmetric $AB^{\\mathsf T}$ give an element of the Bloch group",
  uses: ["prop:charge-form-gives-a-bloch-class", "prop:gluing-equations-give-a-bloch-class"],
  lean: { ref: "qou:QOU.Archimedean.NeumannZagierBloch.det_smul_nzClass_mem_blochGroup" },
});
