import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:young-symmetrisers-over-any-ring",
  title: "Young symmetrisers of the Hecke algebra over any commutative ring",
  lean: { ref: "qou:QOU.BraidKnot.AistonMorton.aiston_morton_theorem_5_5" },
  proofs: ["prf:young-symmetrisers-over-any-ring"],
  uses: ["prop:murphy-basis"],
  cites: ["aiston-morton-1997", "gyoja1986"],
  tags: ["hecke-algebra", "young-symmetriser", "full-twist", "murphy-elements"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 3). Lean (HeckeTemperleyLieb/AistonMorton): aiston_morton_theorem_5_5 is the full twist (with two more framing variables, which are 1 here), aiston_morton_theorem_4_7 is part 1, tau_eLam is part 2, rowSum_murphyMul_mem is the congruence in part 3, murphySumH_mul_eLam is the sum of the additive Murphy elements (L_k = 1 + (s - 1/s) M_k), invMurphySum_mul_eLam the sum of the inverses, and exists_factor is part 4. A script checked parts 1 to 3 for all partitions of 3 and 4 at s = 3/2." },
  ],
});
