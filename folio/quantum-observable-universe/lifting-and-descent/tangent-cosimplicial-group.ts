import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:tangent-cosimplicial-group",
  lean: { ref: "qou:TangentAlgebra.tangentGroup_cosimplicial", validation: "not_checked" },
  title: "The iterated tangent groups form a cosimplicial group",
  tags: ["cosimplicial", "tangent-algebra", "comonad", "brane-tower"],
  uses: ["def:recursive-brane-tower", "def:ccg-cosimplicial-identities", "prop:jet-prolongation"],
  proofs: ["prf:tangent-cosimplicial-group"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "New block (owner card 2026-12-22, \"Restate with the working maps\"; bean qou-0xu7). Lean: part 1 is `TangentAlgebra.tangentComonad` (module `MathlibExt.TangentSimplicial`); part 2 is `tangentGroup_cosimplicial` and `tangentGroup_coaugmentation` (module `MathlibExt.CosimplicialIdentities`), with `tangentComonad_iter` identifying the iterates with the tower; part 3 is `tower_mixed_identity_iff` (module `MathlibExt.TangentComonad`). In the Lean, affine group schemes are the opposite of the category of commutative Hopf algebras. The geometric reading of $r$ and $\\nu$ on points, as zero section and addition, is argued in the proof only. `no_cosimplicial_of_kaehler` adds that a second index factor, such as a \u010cech nerve, does not repair the pair in part 3." },
  ],
});
