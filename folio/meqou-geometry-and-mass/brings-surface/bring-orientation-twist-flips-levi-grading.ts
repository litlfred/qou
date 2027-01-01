import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-orientation-twist-flips-levi-grading",
  renamedFrom: ["prop:bring-twist-flips-hypercharge"],
  title: "Bring's orientation twist flips the (3, 2) Levi grading",
  uses: [
    "prop:bring-five-strand-count",
    "prop:bring-holomorphic-differentials",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BringTwist.bring_twist_flips_hypercharge",
  },
  proofs: ["prf:bring-orientation-twist-flips-levi-grading"],
  tags: ["brings-surface", "levi-grading", "orientation-twist", "representation-theory"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.BringTwist.bring_twist_flips_hypercharge. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Item 2 checks the Klein-four elements (01), (34), (01)(34); the sign-character statement across all twelve elements of S3 x S2 is proved in BringOrientation.twist_colourIsospin (prop:levi-grading-sign-is-bring-orientation).",
    },
  ],
});
