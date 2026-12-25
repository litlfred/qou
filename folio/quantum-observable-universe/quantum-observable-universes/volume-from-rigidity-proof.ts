import { proof } from "../../schema/builders";

export default proof({
  label: "prf:volume-from-rigidity",
  title: "Proof of Volume form from rigidity and symplectic self-duality",
  uses: ["lem:volume-from-rigidity", "conj:fibre-rank-naturality", "conj:fibre-polynomial-growth"],
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". The rank step is conditional on rank-naturality, which N46 implies (QOU.BraidsAndKnots.FibreRankGrowth.rankNaturality_of_polyBounded). Given N46 the rank is two by growth alone, and the block's lean.ref, QOU.BraidsAndKnots.FibreRankGrowth.volume_from_rigidity_of_growth, needs no RankNaturality instance. The conditional theorem named in the prose, volume_from_rigidity_conditional, is unchanged. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix C1." },
  ],
});
