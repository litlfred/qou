import { proof } from "../../schema/builders";

export default proof({
  label: "prf:three-strand-braids-modulo-full-twists",
  of: "prop:three-strand-braids-modulo-full-twists",
  title: "Proof: Three-strand braids modulo the square of the full twist",
  uses: ["prop:three-strand-braids-modulo-full-twists"],
  lean: { ref: "qou:QOU.Mass.BorromeanWordForcing.kernelIsDeltaFour" },
});
