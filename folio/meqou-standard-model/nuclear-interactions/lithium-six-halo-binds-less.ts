import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lithium-six-halo-binds-less",
  title: "The alpha-plus-deuteron shape of lithium-6 is not the shape of greatest binding",
  lean: { ref: "qou:QOU.Nuclear.LithiumSixGeometryEnergy.halo_shape_and_binding" },
  uses: ["prop:alpha-cluster-dumbbell-and-halo-geometry"],
  proofs: ["prf:lithium-six-halo-binds-less"],
  tags: ["lithium-6", "fcc-lattice", "binding-energy", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Lean, sorry-free; (a) is a finite check over the 64 sites near the tetrahedron, (b) holds over any strictly ordered commutative ring and uses only 5s^2 = 5c^3 = 5r^4 = 3. That the two formulas compared in Lean are the capped sums of the two shapes is counted by hand in the narrative proof. The census of clusters and the production binding energies in the text come from computations/probes/nuclear_geometry_choices_probe.py (exploratory, no measured value used) and are not in the Lean theorem." },
  ],
});
