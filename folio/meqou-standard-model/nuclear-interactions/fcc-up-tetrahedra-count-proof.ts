import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-up-tetrahedra-count",
  of: "prop:fcc-up-tetrahedra-count",
  title: "Proof: Tetrahedra of one orientation in a finite set of sites",
  uses: ["prop:fcc-up-tetrahedra-count"],
  lean: { ref: "qou:QOU.Nuclear.FccUpTetrahedraCounting.fcc_up_tetrahedra_every_item" },
});
