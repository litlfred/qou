import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fcc-tetrahedron-two-proton-sites",
  of: "prop:fcc-tetrahedron-two-proton-sites",
  title: "Proof: With two of the four parity classes of the FCC lattice as proton sites, every nearest-neighbour tetrahedron holds two protons and two neutrons",
  uses: ["prop:fcc-tetrahedron-two-proton-sites"],
  lean: { ref: "qou:QOU.Nuclear.AlphaStepLabelling.fcc_tetrahedron_every_item" },
});
