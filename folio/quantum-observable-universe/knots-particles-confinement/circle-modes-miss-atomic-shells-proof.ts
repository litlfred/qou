import { proof } from "../../schema/builders";

export default proof({
  label: "prf:circle-modes-miss-atomic-shells",
  title: "Proof that Fourier modes along a knot do not count the shells of an atom",
  of: "prop:circle-modes-miss-atomic-shells",
  uses: ["prop:circle-modes-miss-atomic-shells"],
  lean: { ref: "qou:MathlibExt.CircleModeCount.circle_modes_miss_shells" },
});
