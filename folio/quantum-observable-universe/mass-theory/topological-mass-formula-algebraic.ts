import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass-formula-algebraic",
  title:
    "Topological mass formula (algebraic, $\\mathbb{Q}(q)$-side)",
  lean: {
    ref: "qou:QOU.Torsion.topological_mass_formula_algebraic",
    validation: "not_checked",
  },
  uses: ["lem:tower-pair-equality-fixed-level", "def:quantum-planck-constant", "conj:full-pole-structure-mass-trace"],
  cites: [
    "kassel1995",
    "habiro2002",
    "kashaev1997",
    "murakami-murakami2001",
  ],
  tags: [
    "mass",
    "algebraic",
    "quantum-volume",
    "tau-wall",
    "narrative-replacement",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Review r6 (2026-12-11), option (a): the Lean hypothesis `htr : trM ∈ ℤ[z, h]` is replaced by the per-basis form: a finite family with `hc : c w ∈ ℤ[h]` and `hβ : trM = Σ c w * t w` (the Hecke normal-form expansion, now hypothesis (i) of item 1, standing rule 2) and `ht : t w ∈ ℤ[z, h]` (conj item 1, hypothesis (ii)); the conclusion follows by `Subalgebra.sum_mem` / `mul_mem`." },
    { kind: "status", date: "2026-12-11", body: "Review r5 (2026-12-11): item 1 made conditional on item 1 of `conj:full-pole-structure-mass-trace` (bean qou-3dh8), which is a conjecture since the Vol IV-a drain (standing rule 2: the hypothesis is stated). The Lean bundles it as `htr : trM ∈ ℤ[z, h]` together with `hu : u = q² + 1`. Item 2 unchanged." },
    { kind: "status", date: "2026-12-11", body: "Restated as two items (result-completeness standing rules 2 and 4): (1) the pre-$\\tau$ membership of $\\mathrm{tr}_M(\\beta)$ in $\\mathbb{Z}[q^{\\pm1}][(q^2+1)^{-1}]$, resting on `conj:full-pole-structure-mass-trace` item 1 (polynomial in $z$ over $\\mathbb{Z}[h]$), which is named in the statement; (2) the closed form as the unique solution of $\\mathfrak{m}\\hbar_q^2 = \\Phi_1$. Lean: `topological_mass_formula_algebraic` (`preTau_mem`, `algebraicMass_unique`) over any commutative ring. The identification with the hyperbolic volume stays in `conj:topological-mass-formula`." },
    {
      kind: "status",
      body: "**Status: provable** in $\\mathbb{Q}(q)$ from the upstream lemmas (mass\nformula, jet-tower-pair equality, algebraic-volume definition,\nMarkov-trace factorization). The corresponding Lean stub\n[qou:QOU.Torsion.AlgebraicMassFormula](topological-mass-formula-algebraic.lean)\nstates the identity as a `theorem` parametric on the substrate\npackage.\n\nThis block closes the **audit §4.B** wall risk for callers that\nneed the mass-volume identity on the algebraic side: those callers\nmust now route through\n[`prop:topological-mass-formula-algebraic`](#prop:topological-mass-formula-algebraic),\nnot [`conj:topological-mass-formula`](#conj:topological-mass-formula).\nThe two real-violation proofs identified by the **P0.1 sweep**\n([`docs/audits/-p0-1-wall-violation-sweep.md`](../../../docs/audits/-p0-1-wall-violation-sweep.md)) —\n[`local-substrate-q-proof.md`](../observations/local-substrate-q-proof.md)\nand\n[`skein-mass-relation-proof.md`](../observations/skein-mass-relation-proof.md) —\nare updated in this same workplan task to cite the algebraic\nversion with the $\\tau_{\\mathrm{arch}}$-specialisation as the\nfinal numerical step.",
    },
  ],
});
