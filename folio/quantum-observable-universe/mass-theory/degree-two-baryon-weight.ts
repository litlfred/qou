import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Reclassified from proposition to definition (owner-approved): the weight $-2[3]_q$ is a choice motivated by a $q$-deformed pair count and a normalisation, not derived from the Wedderburn mass formula. Label prefix changed prop: to def: because the definition builder enforces it; the former proof block is retired to fsh-guts and its motivation moved into this block. The Lean beta2_approx only checks $|-2[3]_q + 6.087| < 0.01$ at one value of $q$." },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration beta2_approx proves $|-2[3]_q + 6.087| < 0.01$ at $q = 1.10998$; that the coefficient of $\\Phi_2$ in the Wedderburn mass formula equals $-2[3]_q$ is not formalised.",
    },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "def:degree-two-baryon-weight",
  title: "Degree-2 weight $\\beta_2 = -2[3]_q$ from baryon quantum number",
  lean: { ref: "qou:QOU.BaryonWeight.beta2_approx",
    validation: "not_checked",
  },
  uses: ["thm:wedderburn-mass-formula"],
});
