import { proposition } from "../../schema/builders";

/**
 * The S5 x C2 action on the quaternion cone, built through the binary icosahedral group 2I:
 * odd permutations reverse the orientation of the real 4-dimensional space std, and Bring's reflection acts as -1, which is
 * neither conjugation nor L_w composed with conjugation.
 */
export default proposition({
  label: "prop:bring-cone-2i-action",
  title: "The action of Bring's symmetries on the quaternion cone through 2I",
  uses: [
    "prop:quaternion-conjugation-orientation",
    "meqou-annexes:prop:hypercharge-sign-is-bring-orientation",
    "prop:bring-reflection-parity",
    "meqou-annexes:prop:braid-chirality-blind-to-hypercharge-sign",
  ],
  lean: {
    ref: "qou:QOU.Tetraplectic.bring_cone_twoI_action",
  },
  tags: ["brings-surface", "quaternions", "chirality", "icosahedral"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body:
        "Sorry-free, standard axioms (`BringConeTwoIAction.lean`). Owner card 2026-12-04: " +
        "\"Build the action via 2I\". Scope-(a) negative: on the cone carrying H^0(B,K) with c " +
        "central, the chirality grading cannot see c. A cone on which c acts non-centrally is " +
        "not excluded. Cited, not formalised: the lift A5 -> 2I over Q(sqrt 5) and the real " +
        "parts of its elements (Conway-Smith, On Quaternions and Octonions, ch. 3). Bean qou-h0zz.",
    },
    {
      kind: "status",
      date: "2026-12-23",
      body:
        "The lift is no longer cited (owner request 2026-12-22: results proved in Lean, as general " +
        "as possible). MathlibExt/BinaryIcosahedral.lean, over any nontrivial commutative ring " +
        "with one half and a golden ratio: card_twoI, toAlternating_surjective, mem_ker_iff, " +
        "re_of_order, four_mul_re_mul_re; the finite list is in BinaryIcosahedralTable.lean. " +
        "bring_cone_twoI_action bundles the three parts; the real parts by order are re_of_order " +
        "and the values on the classes are char_identity, char_order_two, char_order_three, " +
        "char_order_five. A ring without the endomorphism sigma is covered by R x R with the swap. " +
        "The isomorphism with SL(2, F_5) is Golden.twoIEquiv (independence of the ring) and " +
        "BinaryIcosahedral.twoIEquivSL. Issue #18329.",
    },
  ],
});
