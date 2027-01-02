import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:genus-filtration-ideal",
  label: "rem:genus-filtration-derivation-chain",
  title:
    "The derivation chain from $H_n(q)$ to Bring's surface, and where it breaks",
  tags: [
    "derivation-chain",
    "brings-surface",
    "genus",
    "hecke",
  ],
  uses: ["meqou-foundations:thm:channel-ranks", "meqou-foundations:conj:fibre-polynomial-growth", "prop:genus-filtration-ideal", "rem:torus-evaluation-block-rank", "lem:hecke-genus-curvature"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Rank two is proved for a free fibre of finite rank (thm:channel-ranks), so nothing here rests on conj:fibre-rank-naturality, which is retired. Supersedes the 2026-12-06 and 2026-12-07 notes." },
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Step 1: dim V = 2 is given by named choice N46; the volume axiom with the dagger condition and det = 1 then gives G ⊆ SU(2). Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix R7." },
    { kind: "status", date: "2026-12-07", body: "**Derived given named choice N46** (`conj:fibre-polynomial-growth`, owner card 2026-12-07). Polynomial growth of the fibre ranks gives `n = 2`; at `n = 2`, with the rank-one antisymmetric channel of the volume axiom, the rank-naturality condition holds (Lean `QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded`), so the argument here, stated under rank-naturality, applies. Supersedes the 2026-12-06 Conditional note." },
    { kind: "status", date: "2026-12-06", body: "**Conditional on `conj:fibre-rank-naturality`.** Step 1 (`dim V = 2` from the volume axiom) uses the classical count of the antisymmetric channel, so it is conditional on rank-naturality. Nothing here is Derived; no instance of the rank-naturality class is asserted for the framework. See litlfred/qou#12554." },
    {
      kind: "refined-framing",
      date: "2026-09-15",
      body: "**Retitled and the non-circularity claim withdrawn.** The block opened *\"the full argument is non-circular\"* and closed *\"Bring's surface is a consequence of the algebra, not an input\"*, both resting on step 3 (the evaluation matrix reaching rank 5 at `g = 4`). Step 3 is false: the matrix is block-diagonal and its rank is capped at `2 + 2 = 4` for every `q` (`rem:torus-evaluation-block-rank`). Step 1 *is* independently derived — `QOU.SU2EmergenceRankForced.su2_emergence_rank_forced` gets `dim V = 2` and `G <= SU(2)` from the volume axiom with no chi input, sorry-free — so the chain is not circular at step 1; it is incomplete at step 3. Bean `qou-r3wu`.",
    },
  ],
});
