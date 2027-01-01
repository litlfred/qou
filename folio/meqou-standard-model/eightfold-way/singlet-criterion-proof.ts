import { proof } from "../../schema/builders";

export default proof({
  label: "prf:singlet-criterion",
  title: "Proof of the singlet criterion",
  uses: ["prop:singlet-criterion"],
  lean: { ref: "qou:MathlibExt.MixedInvariants.singlet_criterion_every_item" },
});
