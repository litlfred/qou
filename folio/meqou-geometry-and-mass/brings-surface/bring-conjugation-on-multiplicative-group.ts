import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-conjugation-on-multiplicative-group",
  title: "Complex conjugation on the multiplicative group: unit circle versus real axis",
  uses: ["prop:levi-grading-sign-is-bring-orientation"],
  lean: {
    ref: "qou:QOU.StandardModel.BringConjGm.bring_conjugation_on_gm",
  },
  proofs: ["prf:bring-conjugation-on-multiplicative-group"],
  tags: ["brings-surface", "multiplicative-group", "orientation-twist", "chirality"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:bring-conjugation-on-gm`) under bean `qou-axp1` Tranche A3. Machine-checked sorry-free in `QOU/StandardModel/BringConjugationOnGm.lean` (`bring_conjugation_on_gm`).",
    },
  ],
});
