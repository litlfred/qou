import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass-archimedean-bound",
  title: "The archimedean form of the bound on the mass",
  tags: ["mass", "topological-decomposition", "holonomy", "upper-bound"],
  lean: {
    ref: "qou:QOU.LiftingDescent.ArchimedeanBound.topological_mass_archimedean_bound",
    validation: "leanok",
  },
  uses: [
    "lem:topological-mass-holonomy",
    "lem:topological-mass-eigenspace-decomp",
    "lem:topological-mass-transient-localisation",
  ],
  cites: ["yekutieli2015"],
  proofs: ["prf:topological-mass"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "New block (bean qou-skf0). prf:topological-mass was a sketch attached to prop:topological-mass-upper-bound, whose trace form it did not prove. What it did prove is this archimedean inequality, which now has its own statement with the hypotheses of the three lemmas written out. The strict example is `topological_mass_archimedean_bound_strict`. It satisfies every hypothesis, so the hypotheses are consistent and do not give an equality." },
  ],
});
