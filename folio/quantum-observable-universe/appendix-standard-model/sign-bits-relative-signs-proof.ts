import { proof } from "../../schema/builders";

export default proof({
  label: "prf:sign-bits-relative-signs",
  of: "prop:sign-bits-relative-signs",
  title: "Proof of every open sign is a fixed relative sign times a character of the time and complex bits, and the Witt glue fixes its relative orientations but not the sign of the hypercharge",
  lean: { ref: "qou:QOU.StandardModel.SignBitsRelativeSigns.witt_blind_to_Y_sign" },
  uses: ["prop:sign-bits-relative-signs"],
});
