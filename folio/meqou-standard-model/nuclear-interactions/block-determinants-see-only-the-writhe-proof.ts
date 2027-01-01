import { proof } from "../../schema/builders";

export default proof({
  label: "prf:block-determinants-see-only-the-writhe",
  of: "prop:block-determinants-see-only-the-writhe",
  title: "Proof: The determinant of a braid on a Hecke block depends only on its writhe",
  uses: ["prop:block-determinants-see-only-the-writhe", "prop:full-twist-two-row-isospin", "prop:content-scaling-correspondence"],
  lean: { ref: "qou:QOU.Nuclear.IsospinTwistWrithe.seminormal_det_word_pow" },
});
