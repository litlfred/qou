import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:categorical-mass-markov",
  label: "rem:categorical-mass-markov-framing",
  title: "Framing correction and the modulus in the single-level mass",
  uses: ["prop:categorical-mass-markov", "prop:quantum-schur-weyl-duality"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Moved from the statement of prop:categorical-mass-markov (owner standing rule 2026-12-11, rule 3): the braid-class invariance of the framing-corrected value, and the section on the modulus and bar parity. The invariance is proved in Lean on the Jimbo braid carrier (BraidKnotOctonion.JonesNormalisation: jonesFn_conj, jonesFn_peel, jonesFn_peel_neg, over a CommRing with unit witnesses), not on the Hecke carrier of categorical_mass_markov; identifying the Jimbo state sum with the convention-D trace wtrace on Hecke K q q⁻¹ n is bean qou-um8z. The bar-parity paragraph is commentary; its 2026-12-04 correction note was dropped from the prose (history stays in authorNotes)." },
    { kind: "note", date: "2026-12-14", body: "The state-sum computation is checked in Lean; the matching with the Hecke-algebra trace is the open step (moved from prose)." },
  ],
  tags: ["mass", "markov-trace", "framing", "writhe", "markov-moves"],
});
