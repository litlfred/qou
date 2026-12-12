import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "The identity $\\sum_\\lambda (\\dim V_\\lambda)^2 = n!$ is the classical Tits-deformation and Wedderburn count, cited (`provedIn`) to Geck and Pfeiffer." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `plancherel_weight_boundedness` returns non-negativity, the bound $\\leq 1$ and the normalisation as fields of an assumed `PlancherelDistribution`; that $w_\\lambda(1) = (\\dim V_\\lambda)^2/n!$ satisfies them, i.e. $\\sum_{\\lambda \\vdash n} (\\dim V_\\lambda)^2 = n!$, is not formalised by it." },
  ],
  label: "prop:plancherel-weight-boundedness",
  tracking: ["qou-1cyn"],
  provedIn: { cite: "geckpfeiffer2000", locator: "Tits deformation theorem: split semisimple H_n has irreducibles V_λ with Σ_λ (dim V_λ)² = dim H_n = n!" },
  cites: ["geckpfeiffer2000", "wedderburn1908"],
  title:
    "Plancherel weights define a probability distribution: $\\sum_\\lambda w_\\lambda = 1$, $0 \\leq w_\\lambda \\leq 1$",
  lean: {
    ref: "qou:QOU.BraidKnot.plancherel_weight_boundedness",
    validation: "not_checked",
  },
  uses: ["prop:wedderburn-trace-identity"],
  tags: [
    "plancherel",
    "boundedness",
    "probability-distribution",
    "wedderburn",
    "convergence",
    "mass-tower",
  ],
  computation: {
    engine: "python",
    script: "computations/probes/plancherel_weight_boundedness_probe.py",
    witness: "computations/probes/plancherel-weight-boundedness-probe.witness.json",
    status: "verified",
  },
});
