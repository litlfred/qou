import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bond-fall-off-along-a-line",
  of: "prop:bond-fall-off-along-a-line",
  title: "Proof of when the amplitude of a bond multiplies with distance",
  uses: ["prop:bond-fall-off-along-a-line"],
});
