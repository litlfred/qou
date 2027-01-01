import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:categorical-mass-markov",
  label: "rem:categorical-mass-markov-framing",
  title: "Framing correction and the modulus in the single-level mass",
  uses: ["prop:categorical-mass-markov", "prop:categorical-mass-markov-framing-invariance", "meqou-foundations:prop:quantum-schur-weyl-duality", "meqou-foundations:thm:jones-markov-trace", "thm:mass-of-a-closed-braid"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card 2027-01-01, \"A Land (Recommended)\" on #22605: the aside no longer describes the old proof of prop:categorical-mass-markov, which now cites the Jones-Markov trace theorem for the weights." },
    { kind: "status", date: "2026-12-22", body: "Moved out of the prose (owner card 2026-12-22, issue #17303). Former wording: it is not the route of the Lean proof, which works on the Hecke algebra directly." },
    { kind: "status", date: "2026-12-11", body: "Moved from the statement of prop:categorical-mass-markov (owner standing rule 2026-12-11, rule 3): the braid-class invariance of the framing-corrected value, and the section on the modulus and bar parity. The invariance is proved in Lean on the Jimbo braid carrier (BraidKnotOctonion.JonesNormalisation: jonesFn_conj, jonesFn_peel, jonesFn_peel_neg, over a CommRing with unit witnesses), not on the Hecke carrier of categorical_mass_markov; identifying the Jimbo state sum with the convention-D trace wtrace on Hecke K q q⁻¹ n is bean qou-um8z. The bar-parity paragraph is commentary; its 2026-12-04 correction note was dropped from the prose (history stays in authorNotes)." },
    { kind: "note", date: "2026-12-11", body: "Bean qou-um8z: the braid-class invariance of the framing-corrected value is now proved on the Hecke carrier (every Markov trace family at convention D, over a commutative ring, wtrace included) and moved to prop:categorical-mass-markov-framing-invariance (Lean BraidKnotOctonion/HeckeCarrierMarkovInvariance.lean, heckeJones_markov_invariant). This remark keeps the modulus and bar-parity commentary and the Jimbo state-sum aside." },
  ],
  tags: ["mass", "markov-trace", "framing", "writhe", "markov-moves"],
});
