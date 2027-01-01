import { proof } from "../../schema/builders";

export default proof({
  label: "prf:levi-grading-sign-is-bring-orientation",
  of: "prop:levi-grading-sign-is-bring-orientation",
  title: "Proof: The Levi grading sign is the orientation of Bring's surface",
  uses: ["prop:levi-grading-sign-is-bring-orientation"],
  lean: {
    ref: "qou:QOU.StandardModel.BringOrientation.hypercharge_sign_is_bring_orientation_every_item",
  },
});
