import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strands-as-bring-elliptic-quotients",
  renamedFrom: ["prop:strands-are-bring-elliptic-quotients"],
  title: "The five strands as elliptic quotients of Bring's surface",
  uses: [
    "prop:bring-holomorphic-differentials",
    "prop:bring-quotient-genus",
    "prop:bring-orientation-twist-flips-levi-grading",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.StrandQuotients.strands_are_elliptic_quotients",
  },
  proofs: ["prf:strands-as-bring-elliptic-quotients"],
  tags: ["brings-surface", "elliptic-quotients", "levi-grading", "stabilisers"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.StrandQuotients.strands_are_elliptic_quotients. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Sorry-free (`StrandsAreBringEllipticQuotients.lean`). Proves equivariant matching of strands with the five A4 subgroups and invariant lines in H0(K); genus of B/A4 is prop:bring-quotient-genus and uniqueness of the transitive 5-point S5-set is prop:s5-index-five-subgroups-are-point-stabilisers.",
    },
  ],
});
