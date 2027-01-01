import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hecke-single-generator-polynomial-reduction",
  title: "Proof of prop:hecke-single-generator-polynomial-reduction",
  proves: "prop:hecke-single-generator-polynomial-reduction",
  uses: ["prop:hecke-single-generator-polynomial-reduction"],
  tags: ["hecke-algebra", "cayley-hamilton", "polynomial-reduction"],
});
