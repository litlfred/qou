import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ideal-tetrahedron-relabelling-invariance",
  title: "Proof of relabelling invariance of the ideal-tetrahedron volume",
  lean: { ref: "qou:QOU.MathlibExt.relabelling_every_item" },
  uses: [
    "prop:ideal-tetrahedron-relabelling-invariance",
    "thm:kummer-bloch-wigner-identity",
  ],
  cites: ["thurston1978"],
});
