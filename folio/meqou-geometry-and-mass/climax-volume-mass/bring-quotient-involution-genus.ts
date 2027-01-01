import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-quotient-involution-genus",
  renamedFrom: ["prop:meson-quotient-genus-reading"],
  title: "Order-two Bring quotient genera, index $N(g) = 2g + 1$, and genus-$g$ Habiro norms",
  uses: ["prop:bring-quotient-genus"],
  cites: ["braden-disney-hogg-2022"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonQuotientGenusReading.mesonIndex_three_iff_transposition" },
  tags: ["brings-surface", "quotient-genus", "habiro-norm", "commutative-ring"],
  proofs: ["prf:bring-quotient-involution-genus"],
});
