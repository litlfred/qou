import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Restated (owner card 2026-12-07, 'Draft all fixes as PRs', option: restrict and prove). The old statement, that every torus-knot composite linked by a Hopf link has negative crossing energy, is false: a composite of positive trefoils with a positive Hopf link has every crossing positive, so E_cross > 0 for q > 0. The proposition now states the exact crossing-count criterion n_+ q^2 < n_-, which follows from def:crossing-energy. The Lean theorem has a different shape (binding volume against a crossing sum) and needs restating." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration torus_hopf_stability proves that $-V q^{-2} + S < 0$ follows from the hypothesis $S < V q^{-2}$; that every baryon built from the generators $\\mathcal{G}$ and $\\mathcal{L}_H$ satisfies that hypothesis, so that $\\mathfrak{E}_{\\mathrm{cross}} < 0$, is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:torus-hopf-stability",
  uses: ["def:crossing-energy", "def:hadron", "rem:skein-crossing-asymmetry"],
  title:
    "Crossing-count criterion for stability of torus-knot composites",
  tags: [
    "stability",
    "torus-knot",
    "hadron",
    "euler-characteristic",
    "crossing-energy",
  ],
  lean: { ref: "qou:QOU.Archimedean.torus_hopf_stability",
    validation: "not_checked",
  },
});
