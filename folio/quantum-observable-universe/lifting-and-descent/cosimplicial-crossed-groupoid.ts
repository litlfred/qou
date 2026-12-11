import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cosimplicial-crossed-groupoid",
  title: "Cosimplicial crossed groupoid",
  tags: ["cosimplicial", "crossed-groupoid", "gerbe", "yekutieli"],
  lean: { ref: "qou:QOU.LiftingDescent.cosimplicial_crossed_groupoid_exists", validation: "not_checked" },
  uses: ["def:yekutieli-triple", "def:ccg-cosimplicial-identities"],
  proofs: ["prf:cosimplicial-crossed-groupoid"],
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-07", body: "The cosimplicial identities for the jet-prolongation cofaces and descent codegeneracies are now a hypothesis (owner: \"Fix all as proposed\", 2026-12-07); they are not checked for these maps. The previous text read: \"Equipped with the Yekutieli triples $(x^{(n)}, g^{(n)}, a^{(n)})$, the assignment $[n] \\mapsto \\mathfrak{G}_n$ from the simplex category $\\Delta$ to the $2$-category of gerbes on $M$ extends to a *cosimplicial crossed groupoid*. In this cosimplicial object: [...]\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration cosimplicial_crossed_groupoid_exists proves that the structure CosimplicialCrossedGroupoid is inhabited, by a degenerate witness with trivial crossed modules; the cosimplicial crossed groupoid built from the Yekutieli triples, with jet-prolongation cofaces and descent codegeneracies, is not formalised." },
  ],
});
