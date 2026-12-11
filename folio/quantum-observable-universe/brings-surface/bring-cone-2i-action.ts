import { proposition } from "../../schema/builders";

/**
 * The S5 x C2 action on the quaternion cone, built through the binary icosahedral group 2I:
 * odd permutations reverse the cone's orientation, and Bring's reflection acts as -1, which is
 * neither conjugation nor L_w composed with conjugation.
 */
export default proposition({
  label: "prop:bring-cone-2i-action",
  title: "The action of Bring's symmetries on the quaternion cone through 2I",
  uses: [
    "prop:quaternion-conjugation-orientation",
    "prop:hypercharge-sign-is-bring-orientation",
    "prop:bring-reflection-parity",
    "prop:braid-chirality-blind-to-hypercharge-sign",
  ],
  lean: {
    ref: "qou:QOU.Tetraplectic.c_ne_star_type",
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
  ],
});
