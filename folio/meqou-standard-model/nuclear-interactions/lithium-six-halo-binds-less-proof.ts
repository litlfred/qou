import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lithium-six-halo-binds-less",
  of: "prop:lithium-six-halo-binds-less",
  title: "Proof: The alpha-plus-deuteron shape of lithium-6 is not the shape of greatest binding",
  uses: ["prop:lithium-six-halo-binds-less", "prop:alpha-cluster-dumbbell-and-halo-geometry"],
  lean: { ref: "qou:QOU.Nuclear.LithiumSixGeometryEnergy.halo_shape_and_binding" },
});
