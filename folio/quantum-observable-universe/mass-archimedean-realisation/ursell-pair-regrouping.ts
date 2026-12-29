import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:ursell-pair-regrouping",
  title: "Ursell regrouping of pair sums",
  lean: {
    "ref": "qou:QOU.MassTheory.Backing.MtowerMarkovMoves.ursell_regrouping",
    "validation": "not_checked"
  },
  uses: [
    "def:mtower-slot-ratio"
  ],
  tags: [
    "mass-tower",
    "ursell-expansion"
  ],
  proofs: [
    "prf:ursell-pair-regrouping"
  ],
  authorNotes: [
    {
      "kind": "note",
      "date": "2026-12-29",
      "body": "Split from prop:mtower-markov-moves (old item 3) under the owner card of 2026-12-29 (RT-3 rank 3, bean qou-da6d). Lean `ursell_regrouping` (`pairSum_regroup`, `towerConn_cons_one`, `binding_vacuum_blind`, `ursell_pair_coefficient_one`), verified sorry-free on 2026-11-30 and not re-checked in the splitting container."
    }
  ],
});
