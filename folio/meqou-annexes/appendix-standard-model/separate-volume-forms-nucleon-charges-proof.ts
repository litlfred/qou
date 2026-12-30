import { proof } from "../../schema/builders";

export default proof({
  label: "prf:separate-volume-forms-nucleon-charges",
  of: "prop:separate-volume-forms-nucleon-charges",
  title: "Proof that separate volume forms forbid a neutral neutron beside a charged proton",
  uses: ["prop:separate-volume-forms-nucleon-charges"],
  lean: { ref: "qou:QOU.EightfoldWay.JointVolumeForm.separate_forms_every_item" },
});
