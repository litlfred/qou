import { definition } from "../../schema/builders";

export default definition({
  label: "def:confined-particle",
  defines: ["confined-particle"],
  title: "Confined particle",
  lean: {
    ref: "qou:QOU.BraidKnot.ConfinedParticle",
    validation: "not_checked",
  },
  cites: ["kawauchi1996", "bokut2001", "kangleeleeoh2002"],
  uses: [
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:q-step",
    "tbl:knot-particle-dictionary-table1-data",
    "def:borromean-baryon",
    "prop:brunnian-property-of-borromean",
    "def:confinement-level",
  ],
  tags: [
    "confinement",
    "particle",
    "markov-class",
    "groebner-shirshov",
    "naming",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-01",
      body:
        "Owner rulings B & electron boundary (2026-12-01): replaced the vacuous scalar-feasible " +
        "Frobenius-PSD placeholder (`TLBlockCatalan.confinement_feasible_scalar`: `Φ = c • 1` " +
        "satisfies `⟨π_λ, Φ⟩ ≥ 0` for every word) with the two-layer q-dependent criterion " +
        "(Brunnian c ≥ 3 closure with c = 2 Hopf fallback + Bokut–Shiao GS bridge-indecomposability " +
        "in `HeckeCompletion.lean`, paired with active-block character positivity `χ_λ(GS(P); q) ≥ 0`). " +
        "Algebraic `(2,1)` character identities and deconfinement window proved over `[CommRing R]` " +
        "in `QOU/BraidsAndKnots/TLBlockCatalan.lean` (`electron_garside_trace_zero`, " +
        "`coxeter_step_trace_neg_one`, `borromean_step_trace`, `nucleon_core_trace_window`).",
    },
  ],
});
