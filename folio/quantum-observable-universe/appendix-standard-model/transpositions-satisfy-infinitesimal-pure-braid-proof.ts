import { proof } from "../../schema/builders";

export default proof({
  label: "prf:transpositions-satisfy-infinitesimal-pure-braid",
  of: "prop:transpositions-satisfy-infinitesimal-pure-braid",
  title: "Proof of transpositions in the group algebra of the symmetric group satisfy the infinitesimal pure braid relations for every number of strands",
  lean: { ref: "qou:QOU.QFTMath.InfPureBraid.swap_conj" },
  uses: ["prop:transpositions-satisfy-infinitesimal-pure-braid"],
});
