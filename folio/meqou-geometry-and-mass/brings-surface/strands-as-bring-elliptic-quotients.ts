import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:strands-as-bring-elliptic-quotients",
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
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:strands-are-bring-elliptic-quotients`) under bean `qou-axp1` Tranche A3. Machine-checked division-free over `[CommRing R]` (`0` `sorry`) in `QOU/StandardModel/StrandsAreBringEllipticQuotients.lean` (`strands_are_elliptic_quotients`).",
    },
  ],
});
