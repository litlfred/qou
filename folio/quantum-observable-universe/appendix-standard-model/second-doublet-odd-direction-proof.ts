import { proof } from "../../schema/builders";

export default proof({
  label: "prf:second-doublet-odd-direction",
  of: "prop:second-doublet-odd-direction",
  title: "Proof of the mirror-odd scalar h·1 is a neutral direction, but the Nakayama twist does not supply a second doublet",
  lean: { ref: "qou:QOU.StandardModel.SecondDoubletOddDirection.paired_not_preserved_real" },
  uses: ["prop:second-doublet-odd-direction"],
});
