import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tower-trace-weights-quantum-dimensions",
  title: "The weights of a scaling tower trace are quantum dimensions",
  lean: { ref: "qou:QOU.Nuclear.SpectralDualityTransfer.markov_weights_eq_qdim" },
  proofs: ["prf:tower-trace-weights-quantum-dimensions"],
  uses: ["meqou-geometry-and-mass:prop:h3-markov-wenzl-weights", "meqou-geometry-and-mass:prop:markov-branching-three-term", "meqou-geometry-and-mass:rem:hecke-radical-is-temperley-lieb"],
  tags: ["markov-trace", "quantum-dimension", "temperley-lieb", "branching"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Owner card 2026-12-31 (\"A Restate all three (Recommended)\"): part (b) stated over the same commutative ring as part (a), with s^n in place of 1/[2]_q^n; the written proof uses only the recursion of (a). The old hypothesis q - q^{-1} != 0 was not used. Part (b) has no Lean yet: the lean.ref covers part (a)." },
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, braid trace cluster). Lean, sorry-free: `SpectralDualityTransfer.markov_weights_eq_qdim` (a), through `stationary_of_tower` and `harmonic_eq_chebU`; the converse is `qnum_isStationaryHarmonic` for the two relations of the w_m. Part (b) is `QOU.QBeta.TwoRowNormalisation.levelSum_eq_one`, where the sum runs over all k up to n and the terms with 2k > n vanish because the weight there is zero. In Lean the equations of (a) are assumed for all n and m, also those of different parity; by the scaling y(n,m) = s^n w_m the case n = 0 already contains all of them. The condition that q - q^{-1} is not zero in (b) comes from the Lean definition of the quantum integers as quotients; the written proof does not use it." },
  ],
});
