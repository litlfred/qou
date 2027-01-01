import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-orientation-twist-flips-levi-grading",
  of: "prop:bring-orientation-twist-flips-levi-grading",
  title: "Proof: Bring's orientation twist flips the (3, 2) Levi grading",
  uses: ["prop:bring-orientation-twist-flips-levi-grading"],
  lean: {
    ref: "qou:QOU.StandardModel.BringTwist.bring_twist_flips_hypercharge",
  },
});
