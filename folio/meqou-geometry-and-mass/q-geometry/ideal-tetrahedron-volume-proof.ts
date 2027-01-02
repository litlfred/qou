import { proof } from "../../schema/builders";

export default proof({
  label: "prf:ideal-tetrahedron-volume",
  title: "Proof of the volume formula for ideal tetrahedra",
  uses: ["thm:ideal-tetrahedron-volume", "thm:rivin-concavity-one-tetrahedron", "thm:kummer-bloch-wigner-identity"],
});
