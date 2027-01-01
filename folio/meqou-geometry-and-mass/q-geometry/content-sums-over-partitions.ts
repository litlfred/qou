import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:content-sums-over-partitions",
  title: "Sums of contents over all partitions of a number",
  lean: { ref: "qou:QOU.Mass.JMClassSums.jm_class_sums" },
  proofs: ["prf:content-sums-over-partitions"],
  uses: ["prop:q-hook-product-divides-q-factorial", "prop:content-genfun-palindromic"],
  tags: ["partition", "content", "involution", "jucys-murphy"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 4). Lean: jm_class_sums is the five sums, over beta-sets with n + 1 beads, with the number of standard tableaux written as n! divided by the product of the hook lengths, and with the involution numbers defined by their recursion. The Lean proof is different: it is a recursion in n that adds and removes one box. The proof on this page, by square roots of permutations, and the expansion near q = 1 are not in Lean." },
  ],
});
