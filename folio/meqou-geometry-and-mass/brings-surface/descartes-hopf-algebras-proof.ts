import { proof } from "../../schema/builders";

export default proof({
  label: "prf:descartes-hopf-algebras",
  title: "Proof of the Descartes theorem over any Hopf algebra",
  uses: ["thm:descartes-hopf-algebras", "thm:descartes"],
});
