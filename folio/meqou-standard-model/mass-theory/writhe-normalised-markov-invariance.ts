import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:writhe-normalised-markov-invariance",
  title: "The writhe-normalised Markov trace is unchanged by the Markov moves",
  proofs: ["prf:writhe-normalised-markov-invariance"],
  uses: ["meqou-geometry-and-mass:prop:markov-trace-hecke-functional", "meqou-foundations:prop:markov-theorem"],
  cites: ["jones1987"],
  lean: {
    ref: "qou:QOU.BraidKnot.HeckeFunctional.WritheNormalised.writhe_normalised_markov_invariance",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-olta. lean.ref now names one theorem that states every item, in the sidecar file and lean/QOU/BraidsAndKnots/WritheNormalised.lean; no sorry, standard axioms only." },
    {
      kind: "status",
      date: "2026-12-15",
      body: "New block: the braid side of item 2 of conj:transfer-matrix-level-independence (bean qou-8nrb). Lean, sorry-free, axioms propext, Classical.choice, Quot.sound: normTr_conj, normTr_stab_pos, normTr_stab_neg, towerTr_mul_twGenInv in the sibling .lean. Markov's theorem was cited at that time.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "Markov's theorem is proved on main for polygonal links in space (`QOU.MathlibExt.PL.GeomBraid.markovTheorem_linkTypes`, prop:markov-theorem); the citation is replaced by a link to it.",
    },
  ],
  tags: ["markov-trace", "markov-theorem", "writhe", "link-invariant", "hecke-algebra"],
});
