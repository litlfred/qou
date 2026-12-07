import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-07", body: "Statement wording (owner card 2026-12-07, 'Draft all fixes as PRs'): the modelling postulate the proof rests on is now stated in the statement, and 'emerges'/'predicts'/'governs' wording that presented it as derived is dropped." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `hadron_q_self_correction` holds by `rfl`: it restates the definition $\\delta q(p,n) = \\ell_{\\mathrm{net}}(p,n)\\hbar_q^2/A^2$; that a hadron perturbs the local aether parameter by this amount is not derived." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): ([local substrate $q$](#prop:local-aether-q))" },
  ],
  label: "prop:hadron-q-self-correction",
  title:
    "Effective aether parameter: hadron self-deformation of $q$",
  tags: [
    "substrate-parameter",
    "self-energy",
    "effective-q",
    "hadron",
    "linking-number",
    "back-reaction",
  ],
  lean: { ref: "qou:QOU.Archimedean.hadron_q_self_correction",
    validation: "not_checked",
  },
  uses: ["prop:hadron-half-life"],
});
