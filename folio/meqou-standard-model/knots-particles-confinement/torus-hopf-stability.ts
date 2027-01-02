import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Archimedean.torus_hopf_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21253." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration torus_hopf_stability proves that $-V q^{-2} + S < 0$ follows from the hypothesis $S < V q^{-2}$; that every baryon built from the generators $\\mathcal{G}$ and $\\mathcal{L}_H$ satisfies that hypothesis, so that $\\mathfrak{E}_{\\mathrm{cross}} < 0$, is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:torus-hopf-stability",
  uses: ["def:crossing-energy", "def:hadron", "rem:skein-crossing-asymmetry", "meqou-foundations:prop:two-strand-torus-conway-genus"],
  title:
    "Crossing-count criterion for stability of torus-knot composites",
  tags: [
    "stability",
    "torus-knot",
    "hadron",
    "euler-characteristic",
    "crossing-energy",
  ],
  lean: { ref: "qou:QOU.Archimedean.torus_hopf_every_item",
    validation: "not_checked",
  },
});
