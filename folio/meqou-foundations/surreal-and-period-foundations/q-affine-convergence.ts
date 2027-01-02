import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:q-affine-convergence",
  title: "Every domain-stable $\\mathcal{C}_q$-orbit in $\\mathbb{Z}[q^{\\pm 1}]$ enters a finite cycle",
  lean: {
    ref: "qou:QOU.Transcendental.Observations.QCollatz.q_collatz_theorem",
    validation: "leanok",
  },
  proofs: ["prf:q-affine-convergence"],
  uses: [
    "prop:q-affine-bounded-window",
    "prop:q-affine-syracuse-lift",
    "prop:q-affine-balanced-holonomy",
  ],
  cites: ["lagarias2010"],
  tags: ["laurent-polynomial", "periodic-cycle", "syracuse", "maximum-principle"],
});
