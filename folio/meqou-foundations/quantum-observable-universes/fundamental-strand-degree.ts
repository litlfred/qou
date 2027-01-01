import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fundamental-strand-degree",
  title: "The degree of a fundamental strand bounds its rank",
  proofs: ["prf:fundamental-strand-degree"],
  lean: { ref: "qou:MathlibExt.Noether.fundamental_strand_degree", validation: "leanok" },
  uses: ["def:fundamental-object", "def:quantum-universe-model", "prop:transcription-fibre-rank-two"],
  tags: ["fundamental-strand", "volume-form", "noetherian", "key-result"],
  authorNotes: [
    { kind: "status", date: "2026-12-30", body: "Items 1 to 3 also hold under N0 and N2 alone over any nonzero commutative ring R (without braiding, balance, N1, W2 or W3): MathlibExt.Noether.NoetherAxioms.degree_and_size, NoetherAxioms.letters_of_degree_two, and NoetherAxioms.letters_of_degree_three (cor:letters-of-degree-three), together with dualBasis_of_exactPairing, NoetherAxioms.exterior_ranks_of_degree_two, and NoetherAxioms.exterior_ranks_of_degree_three in MathlibExt/NoetherAxioms.lean; FundamentalStrand.degree_and_size delegates to S.noether.degree_and_size via S.nontrivial. Bean qou-sm3f." },
    { kind: "status", date: "2026-12-29", body: "Restated for N0 (growth) and N2 (exact chain) (see def:fundamental-object). Degree three is no longer a result; rank three is one. Lean: MathlibExt.Noether.fundamental_strand_degree states all four items for the fundamental strands of def:fundamental-object (MathlibExt/NoetherAxioms.lean), after the owner card tap 18:37:41Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMWV9ZfUDJHbxMfV2XuX3VNX), \"Finish the Lean first\". Item 1 is card_le_two_of_continuum, items 2 and 3 are card_le_degree, ranks_binomial, sizes_binomial, card_eq_two and card_eq_three (VolumeFormGrowth.lean, from ExactChain.lean and RegularRank.lean), item 4 is noetherAxioms_of_two_letters. Item 4 used to say that every object with a volume form of degree two and a free fibre of rank two satisfies N0 and N2; that general form rests on zhang1998 (reference) and is now in rem:fundamental-strand-degree-scope." },
    { kind: "status", date: "2026-12-29", body: "New with the split of the axioms (owner message 15:39:02Z, cmsg_01CLiYvjTLE97k3bqmy2GDQMPo3xk3jyKVEAqxrsoU85rd). Lean: FundamentalStrand.degree_and_rank bundles rank_le_two_of_pairing, degree_eq_three, rank_eq_three, no_pairing, rank_eq_two and noetherianVacuum_of_degree_two." },
  ],
});
