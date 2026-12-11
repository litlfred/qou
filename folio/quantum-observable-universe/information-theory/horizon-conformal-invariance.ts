import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "The Lean declaration horizon_conformal_invariance now states and proves the rescaling invariance itself, over any commutative ring $\\mathcal{O}(U)$ with $\\Gamma(U,A_k)$ modelled as modules containing $A_0$ as a submodule and restriction to $\\mathcal{H}$ as the quotient by $\\mathfrak{h}A_k$: $(\\lambda)A_0 = A_0$, the same after adding $\\mathfrak{h}A_k$, and $(\\lambda g) = (g)$ with equal zero loci. It replaces the earlier statement (degree-zero sections vanish), which is kept as horizon_degree_zero_vanishes." },
  ],
  label: "prop:horizon-conformal-invariance",
  title: "Conformal invariance at the jet horizon",
  tags: [
    "jet-horizon", "conformal-invariance", "aeon",
    "observability", "degree-zero",
  ],
  lean: { ref: "qou:QOU.horizon_conformal_invariance",
    validation: "not_checked",
  },
  uses: [
    "def:aeon",
    "def:observation",
  ],
  cites: ["penrose2010"],
});
