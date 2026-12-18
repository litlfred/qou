import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-level-independence",
  renamedFrom: ["conj:transfer-matrix-level-independence"],
  lean: { ref: "qou:QOU.MathlibExt.MarkovMoveInvariance.transfer_matrix_level_independence" },
  proofs: ["prf:transfer-matrix-level-independence"],
  title: "Transfer matrix level independence",
  tags: [
    "transfer-matrix", "hadron", "vertex-operator",
    "markov-trace", "level-independence",
  ],
  uses: [
    "def:categorical-transfer-matrix",
    "def:bundle-isotopy-equivalence",
    "prop:markov-theorem",
    "prop:writhe-normalised-markov-invariance",
  ],
  cites: ["birman1974", "jones1987"],
  authorNotes: [
    { kind: "status", date: "2026-12-18", body: "Merged with main (qou #13690). Main had kept conj:transfer-matrix-level-independence and proved the braid side of item 2 on the Hecke tower as prop:writhe-normalised-markov-invariance (normTr_conj, normTr_stab_pos, normTr_stab_neg), now in uses. This block's Lean is the general form of that result (any Markov trace on a braided tower over a commutative ring), closed under Markov equivalence, and bundled with item 1 (tr_chainWord) and conjugation invariance, so the block stays a proposition. The step from a braiding operation inside S_p to its braid word stays conditional on conj:vertex-is-exceptional-divisor, as the statement says." },
    { kind: "status", date: "2026-12-11", body: "Upgraded back from conj:transfer-matrix-level-independence (bean qou-8nrb). `QOU.MathlibExt.MarkovMoveInvariance.transfer_matrix_level_independence` proves, for any Markov trace on a braided tower over a commutative ring (the Ocneanu trace on the Hecke tower is one): part 1 from `tr_chainWord` and trace cyclicity; conjugation invariance; and invariance of the normalised trace under both Markov moves, hence under Markov equivalence. The passage from isotopic closures to Markov equivalence is Markov's theorem (prop:markov-theorem, provedIn birman1974, its Lean tracked by bean 37dd). The normalisation is written with units s, t, s^2 = z, t^2 = z_-, so no square root is taken in the ring. The former lean.ref transfer_matrix_level_independence_of_derived is superseded." },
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
