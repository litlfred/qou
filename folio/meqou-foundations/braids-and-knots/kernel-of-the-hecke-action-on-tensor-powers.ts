import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:kernel-of-the-hecke-action-on-tensor-powers",
  title: "The kernel of the Hecke action on tensor powers",
  lean: { ref: "qou:QOU.OrientedSkein.GLn.ker_heckeAction" },
  proofs: ["prf:kernel-of-the-hecke-action-on-tensor-powers"],
  uses: ["prop:murphy-basis"],
  cites: ["jimbo1986", "harterich1999", "bowman-enyang-goodman2018"],
  tags: ["hecke-algebra", "tensor-powers", "murphy-basis", "schur-weyl", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 8). Lean: BraidKnotOctonion/Model/GLnKernelIdeal.lean. Part 1 for n < N is ker_heckeAction (Lean has m = N - 1 generators, and the condition is n at most m); for n at least N it is GLnFaithful.heckeAction_injective, and GLnKernel.heckeAction_injective_iff says that the action is injective exactly for these n. Part 2 for the image is image_basis, with MurphyBasisCanonical.murphyBasis. Part 2 for the kernel is action_eq_zero_iff_kills with MurphyWords.kills_iff_mem_spanMurphy. Lean takes the symmetriser side: words with signs, and the Iwahori-Hecke algebra with the parameter 1/q^2. It uses the lexicographic order where the page uses the dominance order, and the independence of the vectors is proved in another way. murphyBasis is the image of the Iwahori-Hecke basis under T to -1/q sigma, so it differs from the m_st of the page by the unit (-q)^(l(d(s))+l(d(t))). Not in Lean: this comparison, the formula for the rank, the examples, and the sentence on the change of the ring. The script b8_chk.py checks both parts for N up to 4, n up to 3, at a general q, at q = 1 and at roots of unity of order 4, 6 and 8 modulo a prime." },
  ],
});
