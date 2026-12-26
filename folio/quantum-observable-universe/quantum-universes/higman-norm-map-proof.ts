import { proof } from "../../schema/builders";

export default proof({
  label: "prf:higman-norm-map",
  title: "Proof: the Higman norm map is central and kills commutators",
  uses: ["lem:higman-norm-map"],
});
