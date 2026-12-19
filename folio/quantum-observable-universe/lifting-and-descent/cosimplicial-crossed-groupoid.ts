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
    { kind: "status", date: "2026-12-11", body: "Reclassified from a proposition to a conjecture (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 1: no real proof, so conjecture with a tracking bean). The Lean witness is degenerate (see the caveat), and the argument does not establish the coface-coface and mixed cosimplicial identities, nor that the codegeneracies respect composition beyond the block-diagonal subalgebra. With the identities as a hypothesis, the remaining content was assembling the given data. The conjecture now asserts the identities and the compatibility with the crossed structure. Tracking bean qou-0xu7. The previous text read: \"[...] define coface and codegeneracy maps as in items 1 and 2 below. Assume that these maps satisfy the [cosimplicial identities](#def:ccg-cosimplicial-identities). Then the assignment [...]\"" },
    { kind: "refined-framing", date: "2026-12-07", body: "The cosimplicial identities for the jet-prolongation cofaces and descent codegeneracies are now a hypothesis (owner: \"Fix all as proposed\", 2026-12-07); they are not checked for these maps. The previous text read: \"Equipped with the Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$, the assignment $[n] \\mapsto \\mathfrak{G}_n$ from the simplex category $\\Delta$ to the $2$-category of gerbes on $M$ extends to a *cosimplicial crossed groupoid*. In this cosimplicial object: [...]\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration cosimplicial_crossed_groupoid_exists proves that the structure CosimplicialCrossedGroupoid is inhabited, by a degenerate witness with trivial crossed modules; the cosimplicial crossed groupoid built from the Yekutieli triples, with jet-prolongation cofaces and descent codegeneracies, is not formalised." },
  ],
});
