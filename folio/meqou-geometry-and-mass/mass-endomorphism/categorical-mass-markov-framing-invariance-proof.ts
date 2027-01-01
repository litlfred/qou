import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-mass-markov-framing-invariance",
  title: "Proof that the framing-corrected Markov trace is invariant under the Markov moves",
  uses: [
    "prop:categorical-mass-markov-framing-invariance",
    "prop:categorical-mass-markov",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Lean support cited there: BraidKnotOctonion/HeckeCarrierMarkovInvariance.lean. Former wording: In Lean: the braid representation is `heckeBraidRep` with the tower square `heckeBraidRep_braidTower`; the negative peel scalar is `tr_peel_neg`; the three moves are `heckeJones_conj`, `heckeJones_peel`, `heckeJones_peel_neg`, bundled as `heckeJones_markov_invariant`; independence of the trace is `heckeJones_unique`, through `markovTrace_unique`; the trace of the proposition is the Markov trace family `ocneanuMarkovTrace`." },
  ],
});
