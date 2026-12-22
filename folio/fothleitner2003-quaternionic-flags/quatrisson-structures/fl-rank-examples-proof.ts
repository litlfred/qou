import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-rank-examples",
  title: "Proof that ranks 4, 6 and 7 occur",
  of: "prop:fl-rank-examples",
  uses: ["prop:fl-rank-examples", "prop:fl-rank-corrected", "rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
