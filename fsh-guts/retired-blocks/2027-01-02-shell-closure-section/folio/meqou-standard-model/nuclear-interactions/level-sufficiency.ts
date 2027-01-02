import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:level-sufficiency",
  uses: [
    "prop:confinement-topological",
    "prop:confinement-sdp",
    "def:confined-particle",
  ],
  title:
    "Level sufficiency: Markov trace computable in the coarsest confinement algebra",
  lean: { ref: "qou:QOU.BraidsAndKnots.LevelSufficiencyTrace.markovTrace_unfold_eq_of_unique",
    validation: "not_checked",
  },
  tags: [
    "confinement",
    "markov-trace",
    "filtration",
    "hecke-inclusion",
    "computational-minimality",
  ],
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration LevelSufficiency obtains trace preservation from an instance of the class LevelSufficient that carries it, so it assumes the conclusion; the derivation from $k_{\\max}(P,q) \\le n_0$ is not formalised." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` proves `cover_always : kMax P q ≤ P.coarseStrands` by `le_refl` and inhabits `LevelSufficient` at zero trace.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
  ],
});
