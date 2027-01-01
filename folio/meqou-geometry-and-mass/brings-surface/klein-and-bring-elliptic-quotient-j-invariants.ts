import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:klein-and-bring-elliptic-quotient-j-invariants",
  renamedFrom: ["thm:klein-bring-rational-j-disjointness-and-rank3-qdiff-slopes"],
  title: "Weierstrass Tate invariants and negative rational $j$-invariants of Klein and Bring elliptic quotients",
  lean: {
    ref: "qou:QOU.EightfoldWay.KleinBringRationalJDisjointnessAndRankThreeQDiffSlopes.klein_and_bring_elliptic_quotients_negative_rational_j",
    validation: "leanok",
  },
  uses: [],
  proofs: ["prf:klein-and-bring-elliptic-quotient-j-invariants"],
  cites: ["tate1974", "klein1879", "elkies1999", "cremona1997", "riera-rodriguez-1992"],
  tags: ["klein-quartic", "brings-surface", "elliptic-curves", "j-invariant"],
  computation: {
    engine: "mpmath",
    script: "computations/eightfold_way/sm_wall6_klein_rational_j_rank3_qdiff_probe.py",
    witness: "computations/eightfold_way/sm-wall6-klein-rational-j-rank3-qdiff.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
});
