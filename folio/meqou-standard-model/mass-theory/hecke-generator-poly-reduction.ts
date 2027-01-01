import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-generator-poly-reduction",
  title: "Single-generator Hecke polynomial reduction",
  tags: [
    "hecke-algebra",
    "markov-trace",
    "transfer-matrix",
    "cayley-hamilton",
    "binding",
  ],
  lean: {
    ref: "qou:QOU.Braiding.hecke_gen_poly_reduction",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hecke-single-generator-polynomial-reduction", "meqou-foundations:def:hecke-normal-form"],
});
