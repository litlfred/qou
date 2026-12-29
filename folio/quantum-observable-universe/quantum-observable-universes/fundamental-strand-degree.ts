import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fundamental-strand-degree",
  title: "The degree of a fundamental strand bounds its rank",
  proofs: ["prf:fundamental-strand-degree"],
  lean: { ref: "qou:MathlibExt.FundamentalStrand.degree_and_rank", validation: "not_checked" },
  uses: ["def:fundamental-object", "def:quantum-universe-model", "prop:transcription-fibre-rank-two"],
  cites: ["zhang1998"],
  tags: ["fundamental-strand", "volume-form", "noetherian", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Restated for N0 (growth) and N2 (exact chain) (see def:fundamental-object). Degree three is no longer a result; rank three is one. Lean: degree_and_rank proves item 1, n <= 3 in degree three and the exclusion of a pairing, from the Noetherian condition instead of growth; MathlibExt/RegularRank.lean proves the counting in items 2 and 3 from the recursion and polynomial growth (rank_le_degree, ranks_of_eq, rank_eq_of_degree_two, rank_eq_of_degree_three). PROVED BY HAND ONLY: that the exact chain gives the recursion; that the numbers p_j are symmetric; item 1 from growth (Lean has it from the Noetherian condition); N0 and N2 in item 4 (Lean has the Noetherian condition there)." },
    { kind: "status", date: "2026-12-29", body: "New with the split of the axioms (owner message 15:39:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd). Lean: FundamentalStrand.degree_and_rank bundles rank_le_two_of_pairing, degree_eq_three, rank_eq_three, no_pairing, rank_eq_two and noetherianVacuum_of_degree_two." },
  ],
});
