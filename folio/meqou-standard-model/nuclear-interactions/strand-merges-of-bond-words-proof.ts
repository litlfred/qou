import { proof } from "../../schema/builders";

export default proof({
  label: "prf:strand-merges-of-bond-words",
  of: "prop:strand-merges-of-bond-words",
  title: "Proof: A word of $w$ vertices $\\sigma_i\\sigma_{i+1}^{-1}$ merges at most $2w$ strand cycles, and always an even number",
  uses: ["prop:strand-merges-of-bond-words"],
  lean: { ref: "qou:QOU.Nuclear.StrandRoutingVertexBound.strand_merges_every_item" },
});
