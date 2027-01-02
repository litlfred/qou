import { proof } from "../../schema/builders";

export default proof({
  label: "prf:facet-stellar-area-split",
  of: "prop:facet-stellar-area-split",
  title: "Proof of the facet stellar area-split proposition",
  uses: ["prop:facet-stellar-area-split", "meqou-foundations:prop:kron-reduction"],
  lean: { ref: "qou:MathlibExt.Electrical.FacetStellarCotan.cotEnergy2_eq" },
});
