import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-08", body: "Lean: QOU.HadronExists.hadron_exists_stable in hadron-exists.lean. Crossing energy is defined ring-first on braid words (q per positive crossing, -qi per negative crossing, over any commutative ring); crossingEnergy_negHopf gives -2 qi for the negative Hopf link over any commutative ring, and in an ordered commutative ring with 0 < q and q * qi = 1 every word with at least one crossing, all negative, has negative energy (crossingEnergy_neg_of_all_negative). The witness is two left-handed trefoils (leftTrefoil, sigma_1^{-3}, each with energy -3 qi < 0) linked by sigma_1^{-2}. Since 2026-12-24 (issue #18735) the statement also contains that the closure of each constituent word is a prime knot (QOU.MathlibExt.PL.GeomBraid.trefoil_prime, from isPrimeKnot_of_genus_one) and that the closure of the linking word has two components. Sorry-free; axioms propext, Classical.choice, Quot.sound." },
    { kind: "status", date: "2026-12-26", body: "Re-review 2026-12-26 (r3) failed the sentence 'The two constituents have linking number -1, so the link is non-split': neither the proof nor hadron_exists_stable proves it. Per the owner standing rule 2026-12-11 (case 3) it moved to rem:hadron-exists-non-split, with the classical argument; Lean formalisation tracked by bean qou-f3lk. The statement now claims a composite of the form of a hadron with the proved properties, and points to the remark for non-splitness." },
    { kind: "status", date: "2026-12-26", body: "Owner card 2026-12-26 14:27Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM1ychozpy8VcG7Ze9Z1P1nE, 'Accept, but prove non-split first'): non-splitness is now proved in Lean and the full claim is restored. BraidKnotOctonion/Topology/PL/ClosureLinkingNumber.lean evaluates the PL linking number linkNumL on the geometric braid closure (a cone count from the point (-3,-3,-11), every pair of a cone triangle and an edge decided by the kernel): linkNumL = -1 for the closure of sigma_1^{-2} and for the closure of sigma_1^{-3} sigma_2^{-2} sigma_3^{-3} in B_4 (the composite). not_isSplitLink_of_linkNumL_ne_zero gives that neither is split, where IsSplitLink L means L is Delta-equivalent to a link whose components fall into two nonempty groups on the two sides of a horizontal plane. That this agrees with the sphere wording of def:hadron (a PL 2-sphere bounds a ball, Alexander) is cited, not formalised. rem:hadron-exists-non-split retired to fsh-guts; bean qou-f3lk." },
  ],
  label: "prop:hadron-exists",
  uses: ["def:hadron", "def:crossing-energy", "prop:positive-braid-genus"],
  title: "A crossing-stable hadron exists",
  lean: { ref: "qou:QOU.HadronExists.hadron_exists_stable",
    validation: "not_checked",
  },
  proofs: ["prf:hadron-exists"],
  tags: ["existence", "hadron"],
});
