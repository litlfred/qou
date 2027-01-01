import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:categorical-mass-markov-framing-invariance",
  title: "The framing-corrected Markov trace on the Hecke carrier is invariant under the Markov moves",
  lean: {
    ref: "qou:QOU.SchurWeyl.HeckeCarrierMarkovInvariance.heckeJones_markov_invariant",
    validation: "not_checked",
  },
  uses: ["prop:categorical-mass-markov", "meqou-foundations:thm:jones-markov-trace", "meqou-foundations:prop:markov-theorem"],
  cites: ["jones1987", "markov1936"],
  proofs: ["prf:categorical-mass-markov-framing-invariance"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Promoted from the first paragraph of rem:categorical-mass-markov-framing (bean qou-um8z). The invariance was proved only on the Jimbo braid carrier (JonesNormalisation: jonesFn_conj, jonesFn_peel, jonesFn_peel_neg); it is now proved on the Hecke carrier of categorical_mass_markov, for every Markov trace family at convention D over a commutative ring (BraidKnotOctonion/HeckeCarrierMarkovInvariance.lean: heckeBraidRep, heckeBraidRep_braidTower, tr_peel_neg, heckeJones_conj, heckeJones_peel, heckeJones_peel_neg, bundled as heckeJones_markov_invariant), and independent of the Markov trace chosen (heckeJones_unique, from the ring-level markovTrace_unique). The trace wtrace of the proposition is such a family (ocneanuMarkovTrace, MarkovTraceInstance), so the moves apply to it directly; no field-level declaration was added (base-ring ratchet). Axioms: propext, Classical.choice, Quot.sound. Markov's theorem itself is cited, not formalised.",
    },
  ],
  tags: ["mass", "markov-trace", "framing", "writhe", "markov-moves", "hecke-algebra", "convention-d"],
});
