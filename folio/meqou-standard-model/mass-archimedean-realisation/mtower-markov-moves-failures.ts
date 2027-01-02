import { remark } from "../../schema/builders";

export default remark({
  label: "rem:mtower-markov-moves-failures",
  title: "Functionals that fail the Markov moves or conjugation",
  interprets: "prop:mtower-markov-moves",
  uses: [
    "prop:mtower-markov-moves",
    "cor:mtower-two-slot-cumulant-vanishes",
    "ident:mass-endomorphism-tower"
  ],
  tags: [
    "mass-tower",
    "markov-trace",
    "refuted"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "The Failure paragraph of prop:mtower-markov-moves, moved here under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). Evidence: `f6_markov_invariant_rk_probe.out.txt`, `f6b_spectral_slot_probe.out.txt`, `f3_presentation_invariance_probe.out.txt`."
    }
  ],
});
