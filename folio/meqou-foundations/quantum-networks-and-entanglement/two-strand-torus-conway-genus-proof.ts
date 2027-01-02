import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-strand-torus-conway-genus",
  renamedFrom: ["prf:torus-link-t2n-genus"],
  of: "prop:two-strand-torus-conway-genus",
  title: "Proof of the components, Conway polynomial and Seifert genus of $T(2,n)$",
  uses: ["prop:two-strand-torus-conway-genus", "prop:positive-braid-genus"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.two_strand_torus_complete", validation: "leanok" },
});
