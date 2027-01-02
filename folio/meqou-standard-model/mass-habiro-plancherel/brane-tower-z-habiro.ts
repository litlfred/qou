import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:quantum-dilogarithm-not-z-habiro",
  renamedFrom: ["conj:brane-tower-z-habiro"],
  lean: { ref: "qou:QOU.MassTheory.ZHabiroNoDilogarithm.no_quantum_dilogarithm", validation: "validated" },
  title: "The quantum dilogarithm is not an element of the $z$-Habiro ring",
  uses: [
    "def:z-habiro-ring",
    "meqou-geometry-and-mass:def:habiro-ring",
    "meqou-geometry-and-mass:def:quantum-dilogarithm-disambiguation",
  ],
  tags: [
    "tier:S",
    "brane-tower",
    "habiro-ring",
    "cyclotomic-completion",
    "regularization",
    "quantum-dilogarithm",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture drain of 2027-01-02 (owner card tap 10:12Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-theorems-2027-01-02): the conjecture is refuted and the block states the refutation. Lean: evalAt (item 1), evalAt_factor and not_isUnit_factor (item 2), no_quantum_dilogarithm (item 3)." },
    {
      kind: "status",
      date: "2027-01-01",
      body: "Owner card tap 2027-01-01 17:48Z, verbatim option \"Open all of them\" (decision cmsg_01CLiYvjTLE97k3bqmy2GDQMXC8VFafAiNhrPZDD6DCnPF, \"Open the relabel PRs for the sorted knot conjectures, plus the kbr1 Lean PR?\"), under the Jan 1 rule (ruling PR #22398): split. Clause 1 (partial sums Cauchy in the z-Habiro topology, algebraic limit in the z-completion) is a well-posed open question and stays this conjecture. Clause 2 (the level-selection rule n_star) has no referent at generic z and is matched to measured data: it is now rem:brane-tower-level-selection-reading, with the Phi_q(0.989) paragraph, the probed families and the structural findings. The Lean ref is unchanged. Pre-edit text in fsh-guts retired-text/b9cj-knot-relabels-2027-01-01.",
    },
    {
      kind: "status",
      date: "2026-12-26",
      body: "**Comparison with measured binding energies leaves Lean (owner card 2026-12-26, \"Clean all, keep comparisons as prose\").** The error percentages of the six probed families and the AME values are now a comment in the Lean sibling and prose in the block; the theorems that compared typed percentages with the 10 % threshold are in fsh-guts retired-lean/q0-windows-main-2026-12-26/.",
    },
    { kind: "note", date: "2026-12-07", body: "Tracking: bean qou-cj03 holds the open work on this conjecture (result-completeness case (b), issue #13032)." },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "`2026-08-30-context-classes-hand-adjudicated.lean` inhabits `ZHabiroConvergenceClass` (`MassTowerOpenProblemsClasses`) with the zero function and M = 1.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Two independent claims: (1) the brane tower Φ_mass^trans(β) = Σ Φ_q(z_i) has a Cauchy limit in the z-Habiro topology — open; (2) a level-selection rule n⋆(𝔥) picking the physical truncation depth — refuted across six probed families (scalar, operator-valued, multiplicity-refined, pair-knot product, pair-knot Markov-trace, regularisation sweep). Report the two separately; do not cite n⋆ as live.",
      see: "docs/audits/2026-06-07-conjecture-triage.md",
    },
  ],
});
