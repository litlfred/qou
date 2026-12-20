import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "note", date: "2026-12-15", body: "The cited count is now formalised (bean qou-1cyn): `QOU.SchurWeyl.plancherel_weight_boundedness_hecke` (`BraidKnotOctonion/PlancherelWeightHecke.lean`) states, over a commutative ring with $q\\,q^{-1} = 1$, $q$ generic and the blocks separated (the hypotheses of the ring Wedderburn split), that the product of the irreducible representations of $H_n(q)$ onto its blocks of sizes $d_\\lambda = \\#\\mathrm{SYT}(\\lambda)$ is bijective, and that $d_\\lambda^2 \\le n!$ and $\\sum_\\lambda d_\\lambda^2 = n!$ (RSK–Burnside): the weights $d_\\lambda^2/n!$ multiplied through by $n!$, as the divided-power discipline asks. Axioms propext, Classical.choice, Quot.sound only. This supersedes the 2026-11-29 caveat; the block stays cited." },
    { kind: "status", date: "2026-12-08", body: "The identity $\\sum_\\lambda (\\dim V_\\lambda)^2 = n!$ is the classical Tits-deformation and Wedderburn count, cited (`provedIn`) to Geck and Pfeiffer." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `plancherel_weight_boundedness` returns non-negativity, the bound $\\leq 1$ and the normalisation as fields of an assumed `PlancherelDistribution`; that $w_\\lambda(1) = (\\dim V_\\lambda)^2/n!$ satisfies them, i.e. $\\sum_{\\lambda \\vdash n} (\\dim V_\\lambda)^2 = n!$, is not formalised by it." },
  ],
  label: "prop:plancherel-weight-boundedness",
  provedIn: { cite: "geckpfeiffer2000", locator: "Tits deformation theorem: split semisimple H_n has irreducibles V_λ with Σ_λ (dim V_λ)² = dim H_n = n!" },
  cites: ["geckpfeiffer2000", "wedderburn1908"],
  title:
    "Plancherel weights define a probability distribution: $\\sum_\\lambda w_\\lambda = 1$, $0 \\leq w_\\lambda \\leq 1$",
  lean: {
    ref: "qou:QOU.SchurWeyl.plancherel_weight_boundedness_hecke",
    validation: "leanok",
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
