import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:mtower-two-slot-cumulant-vanishes",
  title: "The grouped two-slot cumulant vanishes",
  lean: { ref: "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.two_slot_cumulant", validation: "not_checked" },
  uses: [
    "meqou-foundations:thm:markov-moves-trace-identities"
  ],
  tags: [
    "mass-tower",
    "markov-trace"
  ],
  proofs: [
    "prf:mtower-two-slot-cumulant-vanishes"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Split from prop:mtower-markov-moves (old item 2) under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). Lean `two_slot_cumulant` over any commutative ring with `q`, `q²+1`, `q⁴+q²+1` units; it was verified sorry-free on 2026-11-30 (status note on prop:mtower-markov-moves) and was not re-checked in the splitting container, whose restored cache lacks two dependency oleans."
    }
  ],
});
