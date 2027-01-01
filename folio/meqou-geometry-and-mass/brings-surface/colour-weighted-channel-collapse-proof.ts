import { proof } from "../../schema/builders";

export default proof({
  label: "prf:colour-weighted-channel-collapse",
  of: "prop:colour-weighted-channel-collapse",
  title: "Proof that a colour-weighted crossing collapses to one Hecke parameter",
  uses: ["prop:colour-weighted-channel-collapse"],
  lean: { ref: "qou:QOU.BraidsAndKnots.ColourWeightedChannelCollapse.colour_weighted_collapse" },
});
