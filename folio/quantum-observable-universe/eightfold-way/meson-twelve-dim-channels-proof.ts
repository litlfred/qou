import { proof } from "../../schema/builders";

export default proof({
  label: "prf:meson-twelve-dim-channels",
  of: "prop:meson-twelve-dim-channels",
  title: "Proof that every coloured channel of classical dimension 12 has quantum dimension [3]_q[4]_q",
  uses: ["prop:meson-twelve-dim-channels"],
  lean: { ref: "qou:QOU.EightfoldWay.MesonTwelveDimChannels.classical_dim_twelve_channels" },
});
