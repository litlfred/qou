import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The algebraic core of the cited classification is formalised (bean qou-bqt0), in module `QOU.BringsSurface.BringCanonicalUniqueness`: `canonical_model_unique` ($S_5$-semi-invariant canonical equations on the standard representation cut out exactly Bring's equations), `branch_triple_unique` and `monodromy_kernel_unique` (the $(2,4,5)$ branch data in $S_5$ is unique up to one conjugation). Cyclic point stabilisers on a connected Riemann surface are in `QOU.RiemannSurface.IdentityTheorem.isCyclic_stabilizer`. The classification stays cited, because these use as input that the curve is not hyperelliptic, the shape of the canonical model in genus $4$, and the representation on holomorphic differentials." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, citation as proof): the classification step, that a genus-4 curve with a faithful $S_5$-action is Bring's curve, is cited (provedIn riera-rodriguez-1992); its Lean formalisation is tracked by bean qou-aguv. lean.ref moved from descartes (which returned a class field asserting terminality) to descartes_elementary_steps, which proves the steps the narrative adds: genus $4$ from $\\chi = -6$, degree one by Riemann--Hurwitz, the trivial centre of $S_5$ and its non-commutativity, and (fill-lean 2026-12-11, bean qou-aguv) $\\mathrm{Out}(S_5) = 1$, every automorphism of $S_5$ is inner (`s5_aut_inner`). Item 2 is conditional on its stated lifting hypothesis and (fix round 2026-12-11, independent review) on the existence of the Bring QOU, i.e. on the hypotheses of rem:brings-is-qou-passage." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "thm:descartes",
  lean: { ref: "qou:QOU.Archimedean.descartes_elementary_steps",
    validation: "not_checked",
  },
  title: "Descartes theorem",
  tags: ["archimedean-universe", "terminal-object", "brings-surface"],
  uses: [
    "prop:brings-is-qou",
    "rem:brings-is-qou-passage",
    "prop:genus-maximal-descent",
  ],
  proofs: ["prf:descartes"],
  cites: ["riera-rodriguez-1992", "edge1978"],
  provedIn: { cite: "riera-rodriguez-1992", locator: "abstract and p. 3: the only genus-4 Riemann surface admitting $S_5$ as a group of automorphisms (classification step; the remaining steps are in prf:descartes)" },
});
