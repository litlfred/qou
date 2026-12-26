import { proof } from "../../schema/builders";

export default proof({
  label: "prf:torus-links-of-small-genus",
  of: "prop:torus-links-of-small-genus",
  title: "Proof of the torus links of genus below four, listed exactly",
  lean: { ref: "qou:QOU.StandardModel.N12P2TorusLinkUniquenessAndN5N26Lock.n12_complete_sub_saturating_torus_link_census" },
  uses: ["prop:torus-links-of-small-genus"],
});
