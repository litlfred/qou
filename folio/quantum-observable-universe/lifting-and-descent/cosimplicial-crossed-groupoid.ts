import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:cosimplicial-crossed-groupoid",
  renamedFrom: ["prop:cosimplicial-crossed-groupoid"],
  tracking: ["qou-0xu7"],
  title: "Cosimplicial crossed groupoid",
  tags: ["cosimplicial", "crossed-groupoid", "gerbe", "yekutieli"],
  lean: { ref: "qou:QOU.LiftingDescent.cosimplicial_crossed_groupoid_exists", validation: "not_checked" },
  uses: ["def:yekutieli-triple", "def:ccg-cosimplicial-identities"],
  proofs: ["prf:cosimplicial-crossed-groupoid"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-22", body: "Obstruction (bean qou-0xu7). On the constructed tower (`TangentAlgebra.tower`) prolongation is one map $\\ell$ and descent one map $r$ per step, so the tower component of the mixed identity $\\sigma^1 \\delta^0 = \\delta^0 \\sigma^0$ on level one is $r_2 \\ell_2 = \\ell_1 r_1$. The left side is the identity and the right side kills the differentials, so the identity holds only when $\\Omega^1_{A/R} = 0$ (`TangentAlgebra.tower_mixed_identity_iff`), and no Čech component repairs it (`TangentAlgebra.no_cosimplicial_of_kaehler`; module `MathlibExt.TangentComonad`). With the structure maps of items 1 and 2 read this way the conjecture fails whenever $\\Omega^1_{A/R} \\ne 0$. What does hold: $T$ is a comonad on commutative Hopf algebras with counit $r$ and comultiplication $\\ell a \\mapsto \\ell\\ell a$, $da \\mapsto d(\\ell a) + \\ell(da)$ (`retr_comp_lift₂`, `map_retr_comp_lift₂`, `lift₂_coassoc`, `lift₂Hom`), so the iterated tangent algebras form a simplicial Hopf algebra and the iterated tangent groups a cosimplicial group, with zero sections as cofaces and fibre addition as codegeneracies." },
    { kind: "status", date: "2026-12-11", body: "Reclassified from a proposition to a conjecture (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1: no real proof, so conjecture with a tracking bean). The Lean witness is degenerate (see the caveat), and the argument does not establish the coface-coface and mixed cosimplicial identities, nor that the codegeneracies respect composition beyond the block-diagonal subalgebra. With the identities as a hypothesis, the remaining content was assembling the given data. The conjecture now asserts the identities and the compatibility with the crossed structure. Tracking bean qou-0xu7. The previous text read: \"[...] define coface and codegeneracy maps as in items 1 and 2 below. Assume that these maps satisfy the [cosimplicial identities](#def:ccg-cosimplicial-identities). Then the assignment [...]\"" },
    { kind: "refined-framing", date: "2026-12-07", body: "The cosimplicial identities for the jet-prolongation cofaces and descent codegeneracies are now a hypothesis (owner: \"Fix all as proposed\", 2026-12-07); they are not checked for these maps. The previous text read: \"Equipped with the Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$, the assignment $[n] \\mapsto \\mathfrak{G}_n$ from the simplex category $\\Delta$ to the $2$-category of gerbes on $M$ extends to a *cosimplicial crossed groupoid*. In this cosimplicial object: [...]\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration cosimplicial_crossed_groupoid_exists proves that the structure CosimplicialCrossedGroupoid is inhabited, by a degenerate witness with trivial crossed modules; the cosimplicial crossed groupoid built from the Yekutieli triples, with jet-prolongation cofaces and descent codegeneracies, is not formalised." },
  ],
});
