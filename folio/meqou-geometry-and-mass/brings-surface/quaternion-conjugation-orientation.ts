import { proposition } from "../../schema/builders";

/**
 * Quaternion conjugation reverses the orientation of the Bring cone and swaps left and right
 * multiplication but keeps the chirality grading; L_w composed with it flips both.
 */
export default proposition({
  label: "prop:quaternion-conjugation-orientation",
  title: "Quaternion conjugation, orientation and the cone chirality",
  uses: ["meqou-annexes:prop:hypercharge-sign-is-bring-orientation", "meqou-annexes:prop:complex-volume-sign-placement"],
  lean: {
    ref: "qou:QOU.Tetraplectic.quaternion_conjugation_orientation_statement",
  },
  tags: ["brings-surface", "quaternions", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rule 2): the $\\mathrm{Spin}(4)$ clause of item 1 now names the action $p \\mapsto a p \\bar b$ and the identity $\\overline{a p \\bar b} = b \\bar p \\bar a$; lean.ref moved to quaternion_conjugation_orientation_statement, which bundles items 1--4 (previously only item 4 was the ref)." },
    { kind: "status", date: "2026-12-04", body: "Answered by prop:bring-cone-2i-action: built through 2I, the reflection acts as -1 on the H^0(B,K) cone, which is neither star nor L_w star." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `leftMul_star_flips` proves item 4 only; items 1–3 are the sibling theorems `star_leftMul`, `star_coord_det`, `leftMul_det` and `star_chiralGamma` in the same module, and the reading of conjugation as exchanging the two $\\mathrm{SU}(2)$ factors of $\\mathrm{Spin}(4)$ is not formalised." },
    {
      kind: "status",
      date: "2026-11-28",
      body:
        "Sorry-free (`QuaternionConjugationOrientation.lean`, generic CommRing). Whether " +
        "Bring's reflection acts on the cone as star or as L_w star is open, because the " +
        "S5 x C2 action on the cone is not established. Owner idea 2026-11-28. Bean qou-h0zz.",
    },
  ],
});
