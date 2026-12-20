import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-rank-corrected",
  title: "Proof of the corrected Lemma 3.6",
  of: "prop:fl-rank-corrected",
  uses: ["prop:fl-rank-corrected", "rank-of-quatrisson"],
  cites: ["fothleitner2003"],
});
