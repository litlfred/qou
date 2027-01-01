import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:polar-placement-needs-bound",
  title: "The polar placement needs a distance bound",
  lean: { ref: "qou:QOU.Nuclear.PolarPlacementNeedsBound.polar_placement_needs_bound" },
  uses: ["def:prolate-fcc-quadrupole-wkb"],
  proofs: ["prf:polar-placement-needs-bound"],
  tags: ["prolate-deformation", "fcc-lattice", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Bean qou-ac5a. Lean, sorry-free, over the integers, for every finite non-empty core and every way of breaking ties. The deformations for other bounds are in the definition and come from computations/probes/nuclear_geometry_choices_probe.py." },
  ],
});
