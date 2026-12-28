import { proof } from "../../schema/builders";

export default proof({
  label: "prf:second-doublet-mirror-odd-direction",
  of: "prop:second-doublet-mirror-odd-direction",
  title: "Proof of in the rank two Frobenius model the direction h times the unit is neutral with mirror odd counit, but the Nakayama twist preserves a paired reality condition only on the unit circle",
  lean: { ref: "qou:QOU.StandardModel.SecondDoubletOddDirection.odd_counit_mirror" },
  uses: ["prop:second-doublet-mirror-odd-direction"],
});
