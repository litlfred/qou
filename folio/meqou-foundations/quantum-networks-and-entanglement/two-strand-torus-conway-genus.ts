import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-strand-torus-conway-genus",
  renamedFrom: ["prop:torus-link-t2n-genus"],
  title: "Two-strand torus links $T(2, n)$: components, Conway polynomial, and Seifert genus",
  lean: {
    ref: "qou:QOU.MathlibExt.PL.GeomBraid.two_strand_torus_complete",
    validation: "leanok",
  },
  uses: ["def:braid-closure", "prop:positive-braid-genus"],
  proofs: ["prf:two-strand-torus-conway-genus"],
  tags: ["torus-link", "conway-polynomial", "seifert-surface", "braid-closure"],
});
