import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:link-complement-first-homology",
  renamedFrom: ["conj:poincare-lefschetz-borromean"],
  title: "First homology of the complement of a closed braid",
  proofs: ["prf:link-complement-first-homology"],
  lean: {
    ref: "qou:BraidKnotOctonion.ClosedBraidPlane.link_complement_first_homology",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:artin-faithful-action"],
  tags: ["link-complement", "fundamental-group", "homology", "borromean"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Replaces `conj:poincare-lefschetz-borromean` (owner card tap 2026-12-28T21:39:38Z, \"Replace it, merge when checks pass\"). The old block restated Poincaré–Lefschetz duality, a known theorem, for the Borromean complement, with a Lean class that assumed it. Kept and proved: the first homology is $\\mathbb{Z}^3$, now for every closed braid. The basis statement of item 1 is `QOU.BraidsAndKnots.LinkGroupAbelianization.exists_abelianizationEquiv`, on the presented group. Old page and Lean file in fsh-guts under retired-blocks/poincare-lefschetz-borromean.",
    },
  ],
});
