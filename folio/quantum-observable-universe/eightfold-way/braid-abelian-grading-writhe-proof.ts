import { proof } from "../../schema/builders";

export default proof({
  label: "prf:braid-abelian-grading-writhe",
  of: "prop:braid-abelian-grading-writhe",
  title: "Proof that an additive grading of braid words is a multiple of the writhe",
  uses: ["prop:braid-abelian-grading-writhe"],
  lean: { ref: "qou:QOU.EightfoldWay.BraidAbelianGradings.hom_const_on_generators" },
});
