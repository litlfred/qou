import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:levi-grading-sign-is-bring-orientation",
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
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:hypercharge-sign-is-bring-orientation`) under bean `qou-axp1` Tranche A3. Machine-checked over `[CommRing R]` (`0` `sorry`) in `QOU/StandardModel/HyperchargeSignIsBringOrientation.lean` (`hypercharge_sign_is_bring_orientation_every_item`).",
    },
  ],
});
