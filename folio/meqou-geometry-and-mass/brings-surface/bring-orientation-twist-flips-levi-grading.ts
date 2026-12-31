import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-orientation-twist-flips-levi-grading",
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
      date: "2026-12-31",
      body: "Pulled up from Annex C (`prop:bring-twist-flips-hypercharge`) under bean `qou-axp1` Tranche A3. Machine-checked over `[CommRing R]` (`0` `sorry`, standard axioms only) in `QOU/StandardModel/BringTwistFlipsHypercharge.lean` (`bring_twist_flips_hypercharge`).",
    },
  ],
});
