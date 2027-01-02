import { proof } from "../../schema/builders";

export default proof({
  label: "prf:polar-placement-needs-bound",
  of: "prop:polar-placement-needs-bound",
  title: "Proof: The polar placement needs a distance bound",
  uses: ["prop:polar-placement-needs-bound", "def:prolate-fcc-quadrupole-wkb"],
  lean: { ref: "qou:QOU.Nuclear.PolarPlacementNeedsBound.polar_placement_needs_bound" },
});
