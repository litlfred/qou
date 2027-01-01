import { proof } from "../../schema/builders";

export default proof({
  label: "prf:photon-vertex-class",
  title: "Proof that the vertex words are one class and the vertex choice is not a conjugation",
  of: "prop:photon-vertex-class",
  uses: ["prop:photon-vertex-class"],
});
