import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.BringsSurface.BringUniverseObject.descartes_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21259." },
    { kind: "status", date: "2026-12-27", body: "Bean qou-olms. Item 2 assumed that every equivariant isomorphism of base curves lifts to exactly one QOU map. With QOU maps given by the maps of $\\mathcal{O}_q(\\mathrm{SU}(2))$ that preserve the fundamental object and its volume form, that assumption is false: conjugation by a torus point is a second lift. The lifts are now classified, the assumption is gone, item 2 states terminality up to gauge equivalence, and item 3 states that the gauge classes are needed. The existence of the Bring QOU stays a condition. lean.ref is QOU.BringsSurface.DescartesTheorem.descartes_universes; in Lean every object carries $\\mathcal{O}_q(\\mathrm{SU}(2))$ itself." },
    { kind: "status", date: "2026-12-24", body: "The classification step is proved in Lean, with standard axioms (beans qou-bqt0, qou-aguv), so the citation is no longer the proof. lean.ref is QOU.BringsSurface.DescartesTheorem.descartes. Item 1: two function fields of genus 4 over an algebraically closed field of characteristic zero with faithful $S_5$-actions are isomorphic by exactly one equivariant isomorphism, and each has Bring coordinates that $S_5$ permutes. Item 2: in a category whose morphisms lie over non-constant equivariant maps of such curves, and in which every equivariant isomorphism lifts to exactly one morphism, every object is terminal; the existence of the Bring QOU stays a hypothesis of the statement. Lean works with function fields; that a compact Riemann surface is a smooth projective curve and is determined by its function field is the standard dictionary and is not in Lean. This supersedes the notes of 2026-12-22 and 2026-12-11 on the cited classification." },
    { kind: "status", date: "2026-12-22", body: "The algebraic core of the cited classification is formalised (bean qou-bqt0), in module `MathlibExt.BringCanonicalUniqueness`: `canonical_model_unique` ($S_5$-semi-invariant canonical equations on the standard representation cut out exactly Bring's equations), `branch_triple_unique` and `monodromy_kernel_unique` (the $(2,4,5)$ branch data in $S_5$ is unique up to one conjugation). Cyclic point stabilisers on a connected Riemann surface are in `QOU.RiemannSurface.IdentityTheorem.isCyclic_stabilizer`. The classification stays cited, because these use as input that the curve is not hyperelliptic, the shape of the canonical model in genus $4$, and the representation on holomorphic differentials." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, citation as proof): the classification step, that a genus-4 curve with a faithful $S_5$-action is Bring's curve, is cited (provedIn riera-rodriguez-1992); its Lean formalisation is tracked by bean qou-aguv. lean.ref moved from descartes (which returned a class field asserting terminality) to descartes_elementary_steps, which proves the steps the narrative adds: genus $4$ from $\\chi = -6$, degree one by Riemann--Hurwitz, the trivial centre of $S_5$ and its non-commutativity, and (fill-lean 2026-12-11, bean qou-aguv) $\\mathrm{Out}(S_5) = 1$, every automorphism of $S_5$ is inner (`s5_aut_inner`). Item 2 is conditional on its stated lifting hypothesis and (fix round 2026-12-11, independent review) on the existence of the Bring QOU, i.e. on the hypotheses of rem:brings-is-qou-passage." },
    { kind: "note", body: "Lean sibling: integer arithmetic and permutations of five letters; no real or complex numbers are used." },
  ],
  label: "thm:descartes",
  lean: { ref: "qou:QOU.BringsSurface.BringUniverseObject.descartes_every_item",
    validation: "leanok",
  },
  title: "Descartes theorem",
  tags: ["archimedean-universe", "terminal-object", "brings-surface"],
  uses: [
    "prop:brings-is-qou",
    "rem:brings-is-qou-passage",
    "prop:genus-maximal-descent",
    "meqou-foundations:lem:riemann-hurwitz",
    "meqou-foundations:prop:quantum-gauge-group-maximal-torus",
  ],
  proofs: ["prf:descartes"],
  cites: ["riera-rodriguez-1992", "edge1978", "rodriguez-gonzalez1986"],
});
