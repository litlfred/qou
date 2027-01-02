import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:gs-residue-at-root-existence",
  title:
    "Existence of the cyclotomic residue at each filtration level",
  lean: {
    ref: "qou:QOU.BraidKnot.ResidueAtRoot",
    validation: "leanok",
  },
  cites: ["habiro2004cyclotomic"],
  uses: [
    "meqou-foundations:prop:block-energy-graded-markov-trace",
    "meqou-geometry-and-mass:def:habiro-ring",
  ],
  computation: {
    engine: "sympy",
    script: "computations/term6_full_pole_sum.py",
    witness: [
      "computations/term6-full-pole-sum.witness.json",
      "computations/q-pinning-50-digit.witness.json",
    ],
    status: "verified",
  },
  tags: [
    "gs-filtration",
    "spectral-sequence",
    "residue",
    "cyclotomic",
    "quantum-dilogarithm",
    "noncomputable-opaque",
    "audit-flag-13a",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Restated (conjecture backlog, epic qou-cj90; audit docs/audits/2027-01-01-conjecture-backlog-filtration-lot.md): the specialisation of $u$ is now quantified (there is one) and $\\Phi_q(u) \\ne 0$ is part of the statement, since for $u = q$ the product is $0$ in the Habiro ring and the two parts hold trivially. Not in Lean." },
    { kind: "status", date: "2026-12-15", body: "Residue at a root of unity defined as Habiro evaluation, with membership in the Habiro ring as the stated hypothesis; reality claimed only for bar-invariant elements. Owner card tap 17:28:04Z 2026-12-15, option \"Habiro evaluation\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    { kind: "note", date: "2026-11-24", body: "Relocated from the block prose by the reading-order drain (qou-d4kh): and [Cyclotomic residues of $\\Phi_q \\cdot \\mathrm{tr}_{M, \\ell}$ — algebraic definition](#prop:residue-at-root) proves the residue is its image for any element of the Habiro ring." },
    { kind: "status", date: "2026-11-21", body: "The cyclotomic projection itself is now constructed (`QOU/BraidKnot/QHabiroCompletion.lean`, sorry-free), and `QOU.BraidKnot.ResidueAtRoot` has the instance `QHabiro.instResidueAtRoot`. The note below, which calls the projection the conjectural content, predates that. What remains open is membership of $\\Phi_q \\cdot \\mathrm{tr}_{M,\\ell}(T_w)$ in the Habiro ring, reality, and well-definedness modulo $J^{\\ell+1}$ (bean qou-rh4b)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): [Cyclotomic residues of $\\Phi_q \\cdot \\mathrm{tr}_{M, \\ell}$ — algebraic definition](#prop:residue-at-root) is stated conditionally on it." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Lean encoding.** The conjecture is axiomatised as the class `QOU.BraidKnot.ResidueAtRoot` (fields: the target ring family `target : ℕ → Type` and the cyclotomic projection `project : (n : ℕ) → R →+* target n`); an instance supplies the Habiro-completion projection whose existence is the conjectural content, and [Cyclotomic residues of $\\Phi_q \\cdot \\mathrm{tr}_{M, \\ell}$ — algebraic definition](#prop:residue-at-root) is stated conditionally on it per the conditional-class convention. The archimedean per-level residue values enter downstream as the class field `residue : Fin levelBound → ℝ` of `GBResidueSpectralSum`. A fully constructive definition requires Mathlib infrastructure for meromorphic functions and the Habiro completion as a topological ring.\n\nA Lean proof awaits the meromorphic-function infrastructure. Instances supply the value directly." },
  ],
});
