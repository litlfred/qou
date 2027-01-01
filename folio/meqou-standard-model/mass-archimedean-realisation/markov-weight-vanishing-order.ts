import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:markov-weight-vanishing-order",
  title: "The Markov weight of a Young shape vanishes at $z = q^3/(q^2+1)$ at least once for every cell of content $-2$",
  lean: { ref: "qou:QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12.convDFactor_pow_dvd_wClearedNumerator" },
  proofs: ["prf:markov-weight-vanishing-order"],
  uses: ["meqou-foundations:prop:wenzl-markov-trace-weights"],
  cites: ["wenzl1988", "geer-patureau-mirand-turaev-2009"],
  tags: ["markov-trace", "young-diagram", "hook-content", "modified-trace"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free: `convDFactor_pow_dvd_wClearedNumerator`, `cellClearedPoly_content_neg_two`, `wClearedNumerator_eval_eq_zero_of_convD` with the hypothesis $m_\\lambda \\ge 1$ (`QOU/Nuclear/SecondOrderGPMTCabledAlphaAndCarbon12.lean`). Counts for $(3,3,3,3)$: `cabled_singlet_3333_and_444_invariants`." },
  ],
});
