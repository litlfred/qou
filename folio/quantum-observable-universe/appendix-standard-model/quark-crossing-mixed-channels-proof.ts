import { proof } from "../../schema/builders";

export default proof({
  label: "prf:quark-crossing-mixed-channels",
  of: "prop:quark-crossing-mixed-channels",
  title: "Proof of the two mixed eigenvalues of a quark crossing coincide exactly when the colour and weak parameters agree",
  lean: { ref: "qou:QOU.StandardModel.QuarkCrossingMixedChannels.pure_pos_mixed_neg" },
  uses: ["prop:quark-crossing-mixed-channels"],
});
