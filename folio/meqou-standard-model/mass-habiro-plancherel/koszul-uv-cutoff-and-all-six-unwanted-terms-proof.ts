import { proof } from "../../schema/builders";

export default proof({
  label: "prf:koszul-uv-cutoff-and-all-six-unwanted-terms",
  proves: "thm:koszul-uv-cutoff-and-all-six-unwanted-terms",
  uses: ["thm:koszul-uv-cutoff-and-all-six-unwanted-terms"],
  tags: ["koszul-resolution", "supertrace", "uv-cutoff", "proof"],
});
