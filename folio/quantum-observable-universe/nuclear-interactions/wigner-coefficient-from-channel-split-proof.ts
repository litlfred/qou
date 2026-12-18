import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-coefficient-from-channel-split",
  of: "prop:wigner-coefficient-from-channel-split",
  title: "Even pairs keep the spin-minus-isospin exchange; contact counting does the rest",
  uses: [
    "prop:wigner-coefficient-from-channel-split",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.WignerCoefficientFromChannelSplit.contact_energy",
  },
});
