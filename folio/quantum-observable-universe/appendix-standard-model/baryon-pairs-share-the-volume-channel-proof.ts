import { proof } from "../../schema/builders";

export default proof({
  label: "prf:baryon-pairs-share-the-volume-channel",
  of: "prop:baryon-pairs-share-the-volume-channel",
  title: "Proof of in a torsion-free three-strand state, the antisymmetric channel on one adjacent pair forces it on every pair, and mixed channels need the quantum integer two to be a torsion element",
  lean: { ref: "qou:QOU.StandardModel.MatterPairChannelClasses.mixed_channel_torsion" },
  uses: ["prop:baryon-pairs-share-the-volume-channel"],
});
