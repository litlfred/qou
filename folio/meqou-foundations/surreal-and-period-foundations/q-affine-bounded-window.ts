import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-affine-bounded-window",
  renamedFrom: ["prop:laurent-bounded-window"],
  title: "Bounded-support $\\mathcal{C}_q$-orbits enter a finite cycle via $\\mathbb{F}_2[q]$ pigeonhole",
  lean: {
    ref: "qou:QOU.AppendixSurreals.CollatzBoundedWindow.laurent_bounded_window",
    validation: "leanok",
  },
  proofs: ["prf:q-affine-bounded-window"],
  uses: ["prop:q-affine-balanced-holonomy", "prop:q-affine-syracuse-lift"],
  tags: ["laurent-polynomial", "pigeonhole", "mod-2-reduction", "periodic-cycle"],
});
