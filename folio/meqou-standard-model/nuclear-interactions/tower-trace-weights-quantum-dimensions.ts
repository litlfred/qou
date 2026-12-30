import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tower-trace-weights-quantum-dimensions",
  title: "The weights of a scaling tower trace are quantum dimensions",
  lean: { ref: "qou:QOU.Nuclear.SpectralDualityTransfer.tower_trace_weights_every_item" },
  proofs: ["prf:tower-trace-weights-quantum-dimensions"],
  uses: ["meqou-geometry-and-mass:prop:h3-markov-wenzl-weights", "meqou-geometry-and-mass:prop:markov-branching-three-term", "meqou-geometry-and-mass:rem:hecke-radical-is-temperley-lieb"],
  tags: ["markov-trace", "quantum-dimension", "temperley-lieb", "branching"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item: QOU.Nuclear.SpectralDualityTransfer.tower_trace_weights_every_item (QOU/Nuclear/TowerTraceWeightsEveryItem.lean); before, it named markov_weights_eq_qdim only. Part (b) is now proved over every commutative ring, without the field and without the condition on q - q^{-1}. Axioms propext, Classical.choice, Quot.sound at most. Issue #21324." },
    { kind: "status", date: "2026-12-26", body: "(Superseded 2026-12-28.) KG backfill (bean qou-v1a8, braid trace cluster). Lean, sorry-free: `SpectralDualityTransfer.markov_weights_eq_qdim` (a), through `stationary_of_tower` and `harmonic_eq_chebU`; the converse is `qnum_isStationaryHarmonic` for the two relations of the w_m. Part (b) is `QOU.QBeta.TwoRowNormalisation.levelSum_eq_one`, where the sum runs over all k up to n and the terms with 2k > n vanish because the weight there is zero. In Lean the equations of (a) are assumed for all n and m, also those of different parity; by the scaling y(n,m) = s^n w_m the case n = 0 already contains all of them. The condition that q - q^{-1} is not zero in (b) comes from the Lean definition of the quantum integers as quotients; the written proof does not use it." },
  ],
});
