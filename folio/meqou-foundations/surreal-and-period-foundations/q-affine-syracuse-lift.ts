import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-affine-syracuse-lift",
  renamedFrom: ["prop:q-syracuse-lift"],
  title: "Evaluation at $q = 1$ projects $\\mathcal{C}_q$-orbits to Syracuse trajectories and lifts periodicity",
  lean: {
    ref: "qou:QOU.AppendixSurreals.CollatzSyracuseLift.q_syracuse_lift",
    validation: "leanok",
  },
  proofs: ["prf:q-affine-syracuse-lift"],
  uses: ["prop:q-affine-balanced-holonomy"],
  cites: ["lagarias2010"],
  tags: ["laurent-polynomial", "syracuse", "periodic-cycle", "coprimality"],
});
