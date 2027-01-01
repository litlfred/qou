import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The text now says what `hecke_plancherel` proves: a nonzero commutative ring with a splitting into endomorphism algebras of free modules, not a field (bean qou-aq30). The Lean is unchanged." },
    { kind: "status", date: "2026-12-22", body: "Proved instead of cited (`qou-cw7h`). `QOU.SchurWeyl.SplitTraceWeights.hecke_plancherel` (`BraidKnotOctonion/SplitTraceWeights.lean`): for every $q$ and every splitting $H_n(R, q) \\cong \\prod_i \\mathrm{End}(R^{d_i})$ over a nontrivial commutative ring, $\\sum_i d_i^2 = n!$ and $d_i^2 \\le n!$, that is, the weights multiplied through by $n!$. It replaces the reference `plancherel_weight_boundedness_hecke`, which needs $q$ not a root of unity and labels the blocks by partitions." },
    { kind: "note", date: "2026-12-15", body: "The cited count is now formalised (bean qou-1cyn): `QOU.SchurWeyl.plancherel_weight_boundedness_hecke` (`BraidKnotOctonion/PlancherelWeightHecke.lean`) states, over a commutative ring with $q\\,q^{-1} = 1$, $q$ generic and the blocks separated (the hypotheses of the ring Wedderburn split), that the product of the irreducible representations of $H_n(q)$ onto its blocks of sizes $d_\\lambda = \\#\\mathrm{SYT}(\\lambda)$ is bijective, and that $d_\\lambda^2 \\le n!$ and $\\sum_\\lambda d_\\lambda^2 = n!$ (RSK–Burnside): the weights $d_\\lambda^2/n!$ multiplied through by $n!$, as the divided-power discipline asks. Axioms propext, Classical.choice, Quot.sound only. This supersedes the 2026-11-29 caveat; the block stays cited." },
    { kind: "status", date: "2026-12-08", body: "The identity $\\sum_\\lambda (\\dim V_\\lambda)^2 = n!$ is the classical Tits-deformation and Wedderburn count, cited (`provedIn`) to Geck and Pfeiffer." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `plancherel_weight_boundedness` returns non-negativity, the bound $\\leq 1$ and the normalisation as fields of an assumed `PlancherelDistribution`; that $w_\\lambda(1) = (\\dim V_\\lambda)^2/n!$ satisfies them, i.e. $\\sum_{\\lambda \\vdash n} (\\dim V_\\lambda)^2 = n!$, is not formalised by it." },
  ],
  label: "prop:plancherel-weight-boundedness",
  proofs: ["prf:plancherel-weight-boundedness"],
  cites: ["geckpfeiffer2000", "wedderburn1908"],
  title:
    "Plancherel weights define a probability distribution: $\\sum_\\lambda w_\\lambda = 1$, $0 \\leq w_\\lambda \\leq 1$",
  lean: {
    ref: "qou:QOU.SchurWeyl.SplitTraceWeights.hecke_plancherel",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:split-hecke-plancherel-weights", "prop:wedderburn-trace-identity", "meqou-foundations:prop:hecke-separable-quantum-integers"],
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
