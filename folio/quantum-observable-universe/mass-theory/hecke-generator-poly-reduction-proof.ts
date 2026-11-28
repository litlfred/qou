import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-generator-poly-reduction",
  title: "Proof of Single-generator Hecke polynomial reduction",
  uses: ["prop:hecke-generator-poly-reduction"],
});
