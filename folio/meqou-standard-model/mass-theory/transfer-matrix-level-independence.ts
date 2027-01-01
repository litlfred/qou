import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-level-independence",
  renamedFrom: ["conj:transfer-matrix-level-independence"],
  lean: { ref: "qou:QOU.BraidsAndKnots.LevelIndependence.level_independence",
    validation: "not_checked",
  },
  title: "The Markov trace of a hadron is a product over its constituents and depends only on the link",
  tags: [
    "transfer-matrix", "hadron", "vertex-operator",
    "markov-trace", "level-independence",
  ],
  uses: [
    "def:categorical-transfer-matrix",
    "meqou-foundations:def:polygonal-link-type",
    "meqou-geometry-and-mass:prop:markov-trace-hecke-functional",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Stated for braids and proved in full (Lean QOU.BraidsAndKnots.LevelIndependence.level_independence, which uses the proved Markov and Alexander theorems for polygonal links). The statement no longer speaks of braiding operations inside S_p, so it does not depend on conj:vertex-is-exceptional-divisor. Bean qou-skf0." },
    { kind: "status", date: "2026-12-19", body: "Lean for the braid-side content (PR 13690, bean qou-8nrb): QOU.MathlibExt.MarkovMoveInvariance.transfer_matrix_level_independence proves, for any Markov trace on a braided tower over a commutative ring (the Ocneanu trace on the Hecke tower is one), item 1 (tr_chainWord with trace cyclicity), conjugation invariance, and invariance of the normalised trace under both Markov moves and hence under Markov equivalence, with units s, t, s^2 = z, t^2 = z_- so no square root is taken. It replaces the old lean.ref transfer_matrix_level_independence_of_derived, a structure-field rewrite. Kind unchanged: the passage from a braiding operation inside S_p to its braid word is conj:vertex-is-exceptional-divisor, which this Lean does not touch, so the block stays a conjecture under the propagation rule." },
    { kind: "status", date: "2026-12-15", body: "Item 2, braid side: the writhe-normalised trace is unchanged by conjugation and by positive and negative stabilisation, proved in Lean as prop:writhe-normalised-markov-invariance (normTr_conj, normTr_stab_pos, normTr_stab_neg); isotopy invariance then follows from Markov's theorem, cited. What stays conjectural in item 2 is the dictionary: that a braiding operation inside S_p is recorded by its braid word (conj:vertex-is-exceptional-divisor). Items 1 and 3 are unchanged. Kind unchanged." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture (result-completeness standing rule 1, bean qou-8nrb): the Lean transfer_matrix_level_independence_of_derived only shows that configurations with equal constituent lists have equal fold, a structure-field rewrite; part 1 (agreement with the Markov trace of the composite), part 2 (path independence of the writhe-normalised trace) and part 3 (well-definedness on isotopy classes, via Markov's theorem) are not formalised. The argument is kept as prf:transfer-matrix-level-independence-sketch." },
    { kind: "status", date: "2026-12-01", body: "Statement clause \"Conditional on crystal-graph-realization\" dropped (owner card 2026-12-01, \"fix remainign\"): the proof does not use it. Wording change only." },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:crystal-graph-realization` from uses: the proof of parts 1 to 3 uses the constituent-composite lemma, Markov's theorem and the Markov trace product, and never the crystal-graph realisation; the conditional banner in the prose is now stronger than the proof needs." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration transfer_matrix_level_independence_of_derived proves that configurations with equal constituent polynomials have equal composite, given that the composite is the product of the constituents (a field of DerivedComposite); the derivation of the composite Markov trace from the constituent insertion points is not formalised." },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`): `2026-08-24-undecided-carrier-witnesses.lean` inhabits the local `CrystalGraphRealization` `Prop` carrier via `fun _ => 0`.",
      see: "docs/audits/2026-08-24-undecided-carrier-witnesses.lean",
    },
    { kind: "note", date: "2026-11-21", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: break each loop): ([isotopy equivalence](#def:bundle-isotopy-equivalence))" },
    {
      kind: "status",
      date: "2026-09-06",
      body:
        "**Part 1 was backed by a false axiom.** " +
        "`transfer_matrix_level_independence_axiom` asserted that the " +
        "constituent product equals `HadronConfig.compositePolynomial` -- " +
        "but the composite is a free field of that structure, tied to the " +
        "constituents by nothing, so the empty configuration has product " +
        "1 and composite 0. Refuted in the sibling `.lean` by " +
        "`not_transfer_matrix_level_independence`. A SECOND axiom of the " +
        "same name, over `CategoricalTransferMatrix`, was found false and " +
        "repaired separately in `categorical-transfer-matrix.lean`; the " +
        "shared name is what let this one survive that fix. The live " +
        "statement derives the composite from the constituents and " +
        "concludes that configurations sharing constituents share it. " +
        "Parts 2 and 3 remain unformalised.",
      see: "docs/audits/2026-09-06-q-analysis-uniqueness-axioms-are-false.md",
    },
  ],
});
