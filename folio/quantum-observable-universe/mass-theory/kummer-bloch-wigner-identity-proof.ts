import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kummer-bloch-wigner-identity",
  title: "Proof of Kummer's identity for the Bloch–Wigner dilogarithm",
  uses: ["thm:kummer-bloch-wigner-identity", "thm:ideal-tetrahedron-law-of-sines"],
});
