import { proof } from "../../schema/builders";

export default proof({
  label: "prf:hadji-morton-basis",
  of: "prop:hadji-morton-basis",
  title: "Proof: The basis of Hadji and Morton for the Homfly skein of the annulus",
  uses: ["prop:hadji-morton-basis", "prop:homfly-skein-of-the-annulus"],
  cites: ["koike1989"],
  lean: { ref: "qou:QOU.OrientedSkein.OS.hadji_morton_basis_every_ring" },
});
