import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:twisted-cocycle-lift",
  lean: { ref: "qou:TangentAlgebra.exists_cosimplicial_lift", validation: "not_checked" },
  title: "Twisted cocycles lift to the iterated tangent groups",
  tags: ["cosimplicial", "gerbe", "cocycle", "tangent-algebra"],
  uses: ["prop:tangent-cosimplicial-group", "def:ccg-cosimplicial-identities"],
  proofs: ["prf:twisted-cocycle-lift"],
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "New block (bean qou-0xu7), the commutative case of the lift asked for in conj:cosimplicial-crossed-groupoid. Lean, module `MathlibExt.CosimplicialTwistedCocycle`: part 1 is `TangentAlgebra.exists_cosimplicial_lift`, part 2 is `TangentAlgebra.existsUnique_const`. The Lean works with the function rings of the double and triple overlaps, given as arbitrary commutative $R$-algebras with restriction maps, so no condition on the cover enters, and it does not use that $\\partial$ is central." },
  ],
});
