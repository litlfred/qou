import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:klein-and-bring-elliptic-quotient-j-invariants",
  title: "Weierstrass Tate invariants and negative rational $j$-invariants of Klein and Bring elliptic quotients",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.klein_and_bring_elliptic_quotients_negative_rational_j",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:klein-and-bring-elliptic-quotient-j-invariants"],
  cites: ["tate1974", "klein1879", "elkies1999", "cremona1997", "riera-rodriguez-1992"],
  tags: ["klein-quartic", "brings-surface", "elliptic-curves", "j-invariant"],
});
