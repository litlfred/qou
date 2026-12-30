import { proof } from "../../schema/builders";

export default proof({
  label: "prf:spin-isospin-edge-channel-split",
  of: "prop:spin-isospin-edge-channel-split",
  title: "Expand the force into exchange operators, then count the physical states of each edge class",
  uses: [
    "prop:spin-isospin-edge-channel-split",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.SpinIsospinEdgeChannelSplit.channel_split",
  },
});
