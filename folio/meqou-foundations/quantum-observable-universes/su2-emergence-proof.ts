import { proof } from "../../schema/builders";

export default proof({
  label: "prf:su2-emergence",
  title: "Proof of Emergence of the gauge group",
  uses: ["thm:su2-emergence", "prop:fundamental-strand-degree"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/su2-emergence-proof-0.svg", blockIndex: 0, hash: "d24d0649617d" },
    { mime: "image/svg+xml", url: "rendered/su2-emergence-proof-1.svg", blockIndex: 1, hash: "e6bb15a051f3" },
  ],

  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "The rank step cites prop:fundamental-strand-degree instead of thm:channel-ranks, which assumes a Noetherian vacuum algebra. Owner card answer 2027-01-02, relayed by the swarm manager." },
    { kind: "status", date: "2026-12-07", body: "Owner card tap 22:10:21Z 2026-12-07, verbatim \"All fixes, rely on the N46 link\" on \"Apply the rank-two fixes now that Lean derives rank two from N46?\". Given N46 the rank count C(N,2) = 1 is discharged: QOU.BraidsAndKnots.FibreRankGrowth.su2_emergence_of_growth proves N = 2 ∧ G ⊆ SU(N) with hvol derived from N46 (choose_two_eq_one_of_polyBounded). The rank-naturality version su2_emergence_of_rankNaturality and the count-input version su2_emergence_rank_forced remain in Core/SU2EmergenceRankForced.lean. Record: docs/audits/2026-12-07-qou-ihvf-rank-two-status.md §4, fix C2." },
  ],
});
