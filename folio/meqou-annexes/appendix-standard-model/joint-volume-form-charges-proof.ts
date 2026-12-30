import { proof } from "../../schema/builders";

export default proof({
  label: "prf:joint-volume-form-charges",
  of: "prop:joint-volume-form-charges",
  title: "Proof of the joint volume form statements",
  uses: ["prop:joint-volume-form-charges"],
  lean: { ref: "qou:QOU.EightfoldWay.JointVolumeForm.joint_forms_every_item" },
});
