import { proposition } from "../../schema/builders";

/**
 * Strand i matches the A4 point stabiliser of Aut(Bring) and spans the A4-invariant line
 * of H0(K): each strand is the differential of an elliptic quotient B/A4.
 */
export default proposition({
  label: "prop:strands-are-bring-elliptic-quotients",
  title: "Each strand is an elliptic quotient of Bring's surface",
  uses: [
    "meqou-geometry-and-mass:prop:strands-as-bring-elliptic-quotients",
    "prop:strand-charges-are-holomorphic-differentials",
    "meqou-geometry-and-mass:prop:bring-quotient-genus",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StrandQuotients.strands_are_elliptic_quotients",
  },
  tags: ["appendix", "standard-model", "brings-surface"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.StandardModel.StrandQuotients.strands_are_elliptic_quotients. Axioms propext, Classical.choice, Quot.sound at most. Issue #21147." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`StrandsAreBringEllipticQuotients.lean`). Proves the equivariant " +
        "matching of strands with the five A4 subgroups and of invariant lines in H0(K). " +
        "That the invariant line comes from the elliptic quotient is proved in prop:bring-quotient-genus (bean qou-qinv, 2026-12-27); uniqueness of the 5-point S5-set is proved in " +
        "prop:index-five-subgroups-are-point-stabilisers. That " +
        "the physical strands are these quotients remains the modelling identification. " +
        "Bean qou-h0zz.",
    },
  ],
});
