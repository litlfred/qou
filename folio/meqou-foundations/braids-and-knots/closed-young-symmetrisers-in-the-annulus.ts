import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:closed-young-symmetrisers-in-the-annulus",
  title: "Closed Young symmetrisers are eigenvectors of the meridian map",
  lean: { ref: "qou:QOU.OrientedSkein.OS.lukac_idempotent_meridian" },
  proofs: ["prf:closed-young-symmetrisers-in-the-annulus"],
  uses: ["prop:homfly-skein-of-the-annulus", "prop:hadji-morton-basis", "prop:young-symmetrisers-over-any-ring"],
  cites: ["lukac-2001", "aiston-morton-1997"],
  tags: ["homfly", "skein-module", "annulus", "young-symmetrizer", "meridian"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/OS/LukacIdempotent.lean, lukac_idempotent_meridian, with the second form of the factor; sum_content_inv there is the passage between the two forms. In the Lean sum the row k has the index k - 1. The annulus is the horizontal trace of the oriented skein category; that this is the skein of diagrams in the annulus is a modelling step. In Lean the category is given by generators and relations; that it agrees with diagrams is proved there only if s - 1/s is a unit. The circle around parallel strands is meridian_clos and ptrR_loopInv in AnnulusMeridianMurphy.lean. The factor for the other direction of the circle, and the theorem of Lukac on determinants, are not in this file." },
  ],
});
