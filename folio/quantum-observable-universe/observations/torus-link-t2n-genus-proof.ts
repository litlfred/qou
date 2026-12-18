import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-link-t2n-genus",
  of: "prop:torus-link-t2n-genus",
  title: "Proof of the components, Conway polynomial and Seifert genus of $T(2,n)$",
  uses: ["prop:torus-link-t2n-genus", "def:braid-closure"],
  lean: { ref: "qou:QOU.Observations.TorusLinkT2nConway.t28_facts" },
  cites: ["seifert1935", "lickorish1997", "cromwell1989"],
});
