import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-octahedral-holes",
  of: "prop:fcc-octahedral-holes",
  title: "Proof: The octahedral holes of the face-centred cubic lattice",
  uses: ["prop:fcc-octahedral-holes"],
  lean: { ref: "qou:QOU.Nuclear.FccOctahedralCavities.fcc_octahedral_holes_every_item" },
});
