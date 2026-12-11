import { proposition } from "../../schema/builders";

/**
 * Quaternion conjugation reverses the orientation of the Bring cone and swaps left and right
 * multiplication but keeps the chirality grading; L_w composed with it flips both.
 */
export default proposition({
  label: "prop:quaternion-conjugation-orientation",
  title: "Quaternion conjugation, orientation and the cone chirality",
  uses: ["prop:hypercharge-sign-is-bring-orientation", "prop:complex-volume-sign-placement"],
  lean: {
    ref: "qou:QOU.Tetraplectic.quaternion_conjugation_orientation_statement",
  },
  tags: ["brings-surface", "quaternions", "chirality"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, rule 2): the $\\mathrm{Spin}(4)$ clause of item 1 now names the action $p \\mapsto a p \\bar b$ and the identity $\\overline{a p \\bar b} = b \\bar p \\bar a$; lean.ref moved to quaternion_conjugation_orientation_statement, which bundles items 1--4 (previously only item 4 was the ref)." },
    { kind: "status", date: "2026-12-04", body: "Answered by prop:bring-cone-2i-action: built through 2I, the reflection acts as -1 on the H^0(B,K) cone, which is neither star nor L_w star." },
    { kind: "note", date: "2026-12-11", body: "The lean.ref bundle `quaternion_conjugation_orientation_statement` collects all four items (this branch's own bundle `quaternion_conjugation_orientation`, with the same content plus the corollary $\\det L_q = 1$ for a unit $q$ (immediate from `leftMul_det`), gave way to it in the 2026-12-11 merge and no longer exists): `star_leftMul` and `star_spin4_swap` (item 1; the $\\mathrm{Spin}(4)$ action is $p \\mapsto a\\,p\\,\\bar b$ and conjugation turns the pair $(a,b)$ into $(b,a)$), `star_coord_det` and `leftMul_det` (item 2), `star_chiralGamma` and `star_chiralGammaU` (item 3), `leftMul_star_flips` (item 4)." },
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
