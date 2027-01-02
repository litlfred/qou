import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:no-nonzero-habiro-dilogarithm",
  renamedFrom: ["conj:gs-residue-at-root-existence"],
  title: "No argument of the quantum dilogarithm puts the graded trace in the Habiro ring",
  lean: { ref: "qou:QOU.MassTheory.HabiroDilogarithmNoSpecialisation.no_specialisation", validation: "validated" },
  cites: ["habiro2004cyclotomic"],
  uses: [
    "meqou-foundations:prop:block-energy-graded-markov-trace",
    "meqou-geometry-and-mass:def:habiro-ring",
  ],
  tags: [
    "gs-filtration",
    "spectral-sequence",
    "residue",
    "cyclotomic",
    "quantum-dilogarithm",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture drain of 2027-01-02 (owner card tap 10:12Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-theorems-2027-01-02): the conjecture is refuted and the block states the refutation. Lean: idem_eq_zero_or_one (item 1), prod_limit and inv_prod_limit (item 2), weight_two_one (item 3), no_specialisation (item 4)." },
    { kind: "status", date: "2027-01-01", body: "Restated (conjecture backlog, epic qou-cj90; audit docs/audits/2027-01-01-conjecture-backlog-filtration-lot.md): the specialisation of $u$ is now quantified (there is one) and $\\Phi_q(u) \\ne 0$ is part of the statement, since for $u = q$ the product is $0$ in the Habiro ring and the two parts hold trivially. Not in Lean." },
    { kind: "status", date: "2026-12-15", body: "Residue at a root of unity defined as Habiro evaluation, with membership in the Habiro ring as the stated hypothesis; reality claimed only for bar-invariant elements. Owner card tap 17:28:04Z 2026-12-15, option \"Habiro evaluation\" (thread \"Define and report the T3 braid conjectures\", issue #14939). Old text in fsh-guts under retired-blocks/t3-braid-pullback-2026-12-15." },
    { kind: "note", date: "2026-11-24", body: "Relocated from the block prose by the reading-order drain (qou-d4kh): and [Cyclotomic residues of $\\Phi_q \\cdot \\mathrm{tr}_{M, \\ell}$ — algebraic definition](#prop:residue-at-root) proves the residue is its image for any element of the Habiro ring." },
    { kind: "status", date: "2026-11-21", body: "The cyclotomic projection itself is now constructed (`QOU/BraidKnot/QHabiroCompletion.lean`, sorry-free), and `QOU.BraidKnot.ResidueAtRoot` has the instance `QHabiro.instResidueAtRoot`. The note below, which calls the projection the conjectural content, predates that. What remains open is membership of $\\Phi_q \\cdot \\mathrm{tr}_{M,\\ell}(T_w)$ in the Habiro ring, reality, and well-definedness modulo $J^{\\ell+1}$ (bean qou-rh4b)." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): [Cyclotomic residues of $\\Phi_q \\cdot \\mathrm{tr}_{M, \\ell}$ — algebraic definition](#prop:residue-at-root) is stated conditionally on it." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): **Lean encoding.** The conjecture is axiomatised as the class `QOU.BraidKnot.ResidueAtRoot` (fields: the target ring family `target : ℕ → Type` and the cyclotomic projection `project : (n : ℕ) → R →+* target n`); an instance supplies the Habiro-completion projection whose existence is the conjectural content, and [Cyclotomic residues of $\\Phi_q \\cdot \\mathrm{tr}_{M, \\ell}$ — algebraic definition](#prop:residue-at-root) is stated conditionally on it per the conditional-class convention. The archimedean per-level residue values enter downstream as the class field `residue : Fin levelBound → ℝ` of `GBResidueSpectralSum`. A fully constructive definition requires Mathlib infrastructure for meromorphic functions and the Habiro completion as a topological ring.\n\nA Lean proof awaits the meromorphic-function infrastructure. Instances supply the value directly." },
  ],
});
