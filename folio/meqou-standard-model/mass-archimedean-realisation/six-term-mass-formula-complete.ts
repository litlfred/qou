import { definition } from "../../schema/builders";

export default definition({
  label: "def:six-term-mass-expression",
  renamedFrom: ["conj:six-term-mass-formula-complete"],
  title:
    "Six-term mass expression",
  lean: {
    ref: "qou:QOU.BraidKnot.six_term_mass_formula_complete",
    validation: "not_checked",
  },
  uses: [
    "conj:terms-2-6-higher-operations",
    "meqou-geometry-and-mass:prop:chirality-writhe-ribbon-derivation",
  ],
  computation: {
    engine: "sympy",
    script: "computations/term6_residues_at_roots.py",
    witness: "computations/term6-residues-at-roots.witness.json",
    consumers: [
      "computations/term6_habiro_residue_mpfr_50dps_bridge.py",
    ],
    status: "verified",
  },
  tags: [
    "mass-formula",
    "six-term",
    "master-index",
    "completeness",
    "derivation-status",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "Restated from `conj:six-term-mass-formula-complete` to a definition (owner card 2026-12-07 17:19Z, \"Make it a definition\"; bean `qou-z4ti`), following conjecture audit M2 (verdict NOT-A-CONJECTURE). The block now names the six-term sum $\\mathfrak{m}_6(\\varrho)$ and makes no claim that it equals the categorical mass of `def:mass-identity`; the three unsupported sentences about uniqueness, Markov invariance and the origin of isospin and parity violation were dropped with the claim.",
    },
    {
      kind: "note",
      date: "2026-11-28",
      body: "Conjecture audit M2 (docs/audits/2026-11-28-conjecture-audit-M2.md): verdict NOT-A-CONJECTURE. A definition / index of the six terms; superseded by def:mass-identity.",
    },
    {
      kind: "caveat",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-are-inhabited-by-zero.lean` inhabits `QOU.BraidKnot.SixTermMassFormulaContext` with six zeros, showing its `[Context]` binder is unconditional.",
      see: "docs/audits/2026-08-30-context-classes-are-inhabited-by-zero.lean",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "**Demoted to `conjecture` (owner, 2026-11-20, bean `qou-6qbv`; W8, full cascade).** `terms-2-6-higher-operations` and `spectral-sequence-h3-explicit` (formerly `prop:`) state open research claims (the Term 2/6 Wedderburn/residue identifications; the explicit $d_1, d_2$ on $H_3$) whose Lean siblings carried them on context-class fields any instance could satisfy. Both were demoted, and by the conjectural-propagation rule (AGENTS.md §3b) so was every provable block whose `uses[]` cone reaches them. The owner chose the full cascade over dropping citational edges. Label prefix changed to `conj:`. Nothing in the mathematics or the Lean of this block changed.",
    },
  ],
});
