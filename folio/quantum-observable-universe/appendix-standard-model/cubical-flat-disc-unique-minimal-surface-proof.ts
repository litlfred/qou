import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cubical-flat-disc-unique-minimal-surface",
  of: "prop:cubical-flat-disc-unique-minimal-surface",
  title: "Proof of on the cubic lattice of any dimension the flat disc is the unique smallest surface spanning a planar rectangle, over any coefficient ring",
  lean: { ref: "qou:QOU.StandardModel.CubicalMinimalSurface.cubical_uadic_string_tension" },
  uses: ["prop:cubical-flat-disc-unique-minimal-surface"],
});
