import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:levi-grading-sign-is-bring-orientation",
  renamedFrom: ["prop:hypercharge-sign-is-bring-orientation"],
  title: "The Levi grading sign is the orientation of Bring's surface",
  uses: [
    "prop:bring-orientation-twist-flips-levi-grading",
    "prop:bring-reflection-parity",
  ],
  lean: {
    ref: "qou:QOU.StandardModel.BringOrientation.hypercharge_sign_is_bring_orientation_every_item",
  },
  proofs: ["prf:levi-grading-sign-is-bring-orientation"],
  tags: ["brings-surface", "levi-grading", "orientation-twist", "reflection"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "lean.ref names one theorem that states every item of the block: QOU.StandardModel.BringOrientation.hypercharge_sign_is_bring_orientation_every_item. Axioms propext, Classical.choice, Quot.sound at most.",
    },
    {
      kind: "status",
      date: "2026-11-28",
      body: "Sorry-free (`HyperchargeSignIsBringOrientation.lean`), checked across all twelve elements of S3 x S2. Identifies the open Levi grading sign with the orientation of Bring's surface without fixing its value, since both orientations are isometric.",
    },
  ],
});
