import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:laurent-mirror-conjugation-unit-circle",
  title: "Unit-circle mirror conjugation $f(z^{-1}) = \\overline{f(z)}$ for integer Laurent polynomials",
  lean: {
    ref: "qou:QOU.Observations.MirrorConjugation.mirror_conjugation_every_item",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:laurent-mirror-conjugation-unit-circle"],
  tags: ["laurent-polynomial", "unit-circle", "mirror-symmetry", "involutive-ring"],
});
