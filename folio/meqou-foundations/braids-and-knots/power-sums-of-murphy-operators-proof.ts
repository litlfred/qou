import { proof } from "../../schema/builders";

export default proof({
  label: "prf:power-sums-of-murphy-operators",
  of: "prop:power-sums-of-murphy-operators",
  title: "Proof: Power sums of the Murphy operators in the Homfly skein",
  uses: ["prop:power-sums-of-murphy-operators", "prop:homfly-skein-of-the-annulus", "prop:hadji-morton-basis"],
  lean: { ref: "qou:QOU.OrientedSkein.OS.morton_powerSum_skein_exists" },
});
