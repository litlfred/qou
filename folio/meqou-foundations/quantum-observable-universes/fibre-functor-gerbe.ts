import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:fibre-functor-gerbe",
  lean: { ref: "qou:MathlibExt.ConnectedGroupoidGerbe.fibre_functor_gerbe", validation: "not_checked" },
  title: "Transitions of fibre functors and the $G$-gerbe they form",
  uses: ["prop:fibre-functor-atlas", "prop:two-fibre-functors", "rem:tannaka-krein-overview", "prop:quantum-gauge-group-maximal-torus"],
  cites: ["etingof-gelaki-nikshych-ostrik2015-tensor-categories"],
  tags: ["fibre-functor", "G-torsor", "cocycle", "gerbe"],
  proofs: ["prf:fibre-functor-gerbe"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: MathlibExt.ConnectedGroupoidGerbe.fibre_functor_gerbe. Axioms propext, Classical.choice, Quot.sound at most. Issue #21160." },
    { kind: "note", date: "2026-12-23", body: "The condition in part 3 over an algebraically closed field, cited from Deligne before, is proved: `MathlibExt.FibreIsom.fibreFunctors_isEquivalence` (module `FibreIsomGerbe`), from prop:two-fibre-functors." },
    { kind: "status", date: "2026-12-22", body: "Formerly conj:fibre-functor-atlas-conjecture (owner card 2026-12-22, \"Restate it as proved\"; bean qou-6w0j). The conjecture gave associativity of composition as the reason for the cocycle condition $g_{ik} = g_{jk}\\, g_{ij}$. Associativity only shows that the condition is equivalent to $\\alpha_{ik} = \\alpha_{jk}\\, \\alpha_{ij}$; for independently chosen changes of chart it can fail." },
    { kind: "note", date: "2026-12-22", body: "Lean, module `MathlibExt.ConnectedGroupoidGerbe`: part 1 is `exists_conjAut_eq`; part 2 is `transition_cocycle_iff`, `cocycle_eq_coboundary` and `exists_transition_not_cocycle`; part 3 is `fibreFunctors_gerbe_iff`. Parts 1 and 2 are proved in any category. Part 3 is proved for any property of lax monoidal functors; fibre functors are the case where the property asks for strong monoidality, linearity and exactness. The remark on chirality after the statement is cited, not part of the Lean." },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \", matching the $\\mathrm{U}(1)$ [chart swap](#conj:reeb-u1-chart-swap)\" (forward link; conj:reeb-u1-chart-swap now links back.)" },
  ],
});
