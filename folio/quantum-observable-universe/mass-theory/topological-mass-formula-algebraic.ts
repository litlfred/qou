import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:topological-mass-formula-algebraic",
  title:
    "Topological mass formula (algebraic, $\\mathbb{Q}(q)$-side)",
  lean: {
    ref: "qou:QOU.Torsion.topological_mass_formula_algebraic",
    validation: "not_checked",
  },
  uses: ["lem:tower-pair-equality-fixed-level", "def:quantum-planck-constant", "prop:full-pole-structure-mass-trace"],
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
    { kind: "note", date: "2026-12-11", body: "Formalised on the genuine objects (owner ruling 2026-12-11, formalise now). The Lean sibling builds $\\mathbb{Z}[q^{\\pm 1}][(q^2+1)^{-1}]$ (`VolRing`), defines $\\mathrm{Vol}_q(\\beta)$ for $\\beta \\in H_{n+1}(q)$ as the normalised quantum trace of the rank-$2$ fundamental object over that ring (`volQ`), proves it is a Markov trace with $z = q^3/(q^2+1)$ and the only one (`volQ_eq_markov`), and defines $\\tau_{\\mathrm{arch}}$ (evaluation at $q_0 > 0$), $\\Phi_1 = \\ln|\\tau_{\\mathrm{arch}}(\\mathrm{Vol}_q)|$ and $\\mathfrak{m}_{\\mathrm{alg}} = \\Phi_1/\\hbar_{q_0}^2$; `topological_mass_formula_algebraic` gives $\\tau_{\\mathrm{arch}}(q) = q_0$ and $\\mathfrak{m}_{\\mathrm{alg}}\\,\\hbar_{q_0}^2 = \\Phi_1$ for $q_0 \\ne 1$. The identification of $\\Phi_1$ with the hyperbolic volume is the volume conjecture and is not claimed. The class-based `AlgebraicMassFormula` is kept." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration AlgebraicMassFormula proves only that $\\mathfrak{m}_{\\mathrm{alg}} = \\Phi_1 (\\hbar_q^2)^{-1}$ follows from $\\Phi_1 = \\mathfrak{m}_{\\mathrm{alg}}\\hbar_q^2$ when $\\hbar_q^2$ is a unit; the identification $\\Phi_1 = \\ln\\lvert\\mathrm{Vol}_{q_0}(\\beta)\\rvert$ and the membership of $\\mathrm{tr}_M(\\beta)$ in $\\mathbb{Z}[q^{\\pm 1}][(q^2+1)^{-1}]$ are not formalised. (Superseded 2026-12-11: see the note of that date.)" },
    { kind: "status", date: "2026-12-11", body: "Restated as two items (result-completeness standing rules 2 and 4): (1) the pre-$\\tau$ membership of $\\mathrm{tr}_M(\\beta)$ in $\\mathbb{Z}[q^{\\pm1}][(q^2+1)^{-1}]$, resting on `prop:full-pole-structure-mass-trace` item 1 (polynomial in $z$ over $\\mathbb{Z}[h]$), which is named in the statement; (2) the closed form as the unique solution of $\\mathfrak{m}\\hbar_q^2 = \\Phi_1$. Lean: `topological_mass_formula_algebraic` (`preTau_mem`, `algebraicMass_unique`) over any commutative ring. The identification with the hyperbolic volume stays in `conj:topological-mass-formula`." },
    {
      kind: "status",
      body: "**Status: provable** in $\\mathbb{Q}(q)$ from the upstream lemmas (mass\nformula, jet-tower-pair equality, algebraic-volume definition,\nMarkov-trace factorization). The corresponding Lean stub\n[qou:QOU.Torsion.AlgebraicMassFormula](topological-mass-formula-algebraic.lean)\nstates the identity as a `theorem` parametric on the substrate\npackage.\n\nThis block closes the **audit §4.B** wall risk for callers that\nneed the mass-volume identity on the algebraic side: those callers\nmust now route through\n[`prop:topological-mass-formula-algebraic`](#prop:topological-mass-formula-algebraic),\nnot [`conj:topological-mass-formula`](#conj:topological-mass-formula).\nThe two real-violation proofs identified by the **P0.1 sweep**\n([`docs/audits/-p0-1-wall-violation-sweep.md`](../../../docs/audits/-p0-1-wall-violation-sweep.md)) —\n[`local-substrate-q-proof.md`](../observations/local-substrate-q-proof.md)\nand\n[`skein-mass-relation-proof.md`](../observations/skein-mass-relation-proof.md) —\nare updated in this same workplan task to cite the algebraic\nversion with the $\\tau_{\\mathrm{arch}}$-specialisation as the\nfinal numerical step.",
    },
  ],
});
