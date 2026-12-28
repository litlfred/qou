import { proof } from "../../schema/builders";

export default proof({
  label: "prf:kenyon-wilson-grove-polynomials",
  title: "Proof: grove sums are integer polynomials in the response matrix",
  uses: ["thm:kenyon-wilson-grove-polynomials", "prop:kron-reduction", "def:electrical-network"],
  lean: { ref: "qou:MathlibExt.Electrical.AllMinors.kenyon_wilson_response" },
});
