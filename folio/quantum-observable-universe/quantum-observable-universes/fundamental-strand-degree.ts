import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fundamental-strand-degree",
  title: "A fundamental strand of rank at least three has degree three and rank three",
  proofs: ["prf:fundamental-strand-degree"],
  lean: { ref: "qou:MathlibExt.FundamentalStrand.degree_and_rank", validation: "leanok" },
  uses: ["def:fundamental-object", "def:quantum-universe-model", "prop:transcription-fibre-rank-two"],
  cites: ["zhang1998", "stephenson-zhang1997"],
  tags: ["fundamental-strand", "volume-form", "noetherian", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "New with the split of the axioms (owner message 15:39:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd). Lean: FundamentalStrand.degree_and_rank bundles rank_le_two_of_pairing, degree_eq_three, rank_eq_three, no_pairing, rank_eq_two and noetherianVacuum_of_degree_two." },
  ],
});
