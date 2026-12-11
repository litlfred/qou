import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:transfer-matrix-level-independence",
  lean: { ref: "qou:QOU.transfer_matrix_level_independence_of_derived",
    validation: "not_checked",
  },
  title: "Transfer matrix level independence",
  tags: [
    "transfer-matrix", "hadron", "vertex-operator",
    "markov-trace", "level-independence",
  ],
  uses: [
    "def:categorical-transfer-matrix",
    "def:bundle-isotopy-equivalence",
    "conj:vertex-is-exceptional-divisor",
  ],
  proofs: ["prf:transfer-matrix-level-independence"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Part 2 made conditional (owner card 2026-12-11, \"Apply all\"): path independence on S_p now assumes conj:vertex-is-exceptional-divisor, which its proof uses to record a braiding operation as a braid word; that conjecture is added to uses. Parts 1 and 3 are unconditional. The Lean (transfer_matrix_level_independence_of_derived) still covers only part 1; parts 2 and 3 and the conditional-class encoding of part 2 are not formalised.",
    },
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
