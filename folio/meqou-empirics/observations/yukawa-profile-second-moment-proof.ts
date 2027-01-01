import { proof } from "../../schema/builders";

export default proof({
  label: "prf:yukawa-profile-second-moment",
  of: "prop:yukawa-profile-second-moment",
  title: "Proof: The second moment of the unit Yukawa profile",
  uses: ["prop:yukawa-profile-second-moment", "prop:folded-density-radius-law"],
  lean: { ref: "qou:QOU.Transcendental.Nuclear.YukawaSecondMoment.yukawa_second_moment" },
});
