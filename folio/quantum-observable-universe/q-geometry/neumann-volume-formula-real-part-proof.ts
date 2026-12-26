import { proof } from "../../schema/builders";

export default proof({
  label: "prf:neumann-volume-formula-real-part",
  title: "Proof: the real part of Neumann's volume formula",
  uses: [
    "prop:neumann-volume-formula-real-part",
    "prop:thurston-volume-additivity",
    "thm:kummer-bloch-wigner-identity",
  ],
  cites: ["neumann-cspaper", "neumann-zagier1985"],
});
