import { proof } from "../../schema/builders";

export default proof({
  label: "prf:closed-plaquette-surface-six-faces",
  of: "prop:closed-plaquette-surface-six-faces",
  title: "Proof of every nonempty closed surface of unit plaquettes in the cubic lattice of any dimension has at least six faces, so vacuum bubbles enter at six times the least plaquette order",
  lean: { ref: "qou:QOU.StandardModel.CubicalClosedSurfaceSix.bubble_order_bound" },
  uses: ["prop:closed-plaquette-surface-six-faces"],
});
