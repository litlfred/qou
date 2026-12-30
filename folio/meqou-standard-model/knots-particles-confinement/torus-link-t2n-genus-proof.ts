import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-link-t2n-genus",
  of: "prop:torus-link-t2n-genus",
  title: "Proof of the components, Conway polynomial and Seifert genus of $T(2,n)$",
  uses: ["prop:torus-link-t2n-genus", "meqou-foundations:prop:positive-braid-genus"],
  lean: { ref: "qou:QOU.MathlibExt.PL.GeomBraid.two_strand_torus_every_item", validation: "leanok" },
});
