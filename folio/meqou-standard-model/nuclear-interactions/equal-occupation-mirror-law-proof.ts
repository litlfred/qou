import { proof } from "../../schema/builders";

export default proof({
  label: "prf:equal-occupation-mirror-law",
  of: "prop:equal-occupation-mirror-law",
  title: "Proof: The mirror difference of a charge on sites depends only on how often each site is occupied",
  uses: ["prop:equal-occupation-mirror-law"],
  lean: { ref: "qou:QOU.Nuclear.ChargePlacementMirrorLaw.mirrorLaw_forall_iff_uniform" },
});
