import { proof } from "../../schema/builders";

export default proof({
  label: "prf:two-ended-share-half",
  title: "Proof that the two-ended projector share is at most one half",
  uses: ["prop:two-ended-share-half"],
  lean: { ref: "qou:QOU.Nuclear.TwoEndedProjectorShare.two_ended_share_every_item" },
});
