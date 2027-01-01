import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-single-generator-polynomial-reduction",
  renamedFrom: ["prop:hecke-generator-poly-reduction"],
  title: "Division-free Cayley--Hamilton reduction of single-generator Hecke products",
  lean: {
    ref: "qou:QOU.Braiding.hecke_gen_poly_reduction",
    validation: "leanok",
  },
  uses: ["def:hecke-normal-form"],
  proofs: ["prf:hecke-single-generator-polynomial-reduction"],
  tags: ["hecke-algebra", "cayley-hamilton", "polynomial-reduction"],
});
