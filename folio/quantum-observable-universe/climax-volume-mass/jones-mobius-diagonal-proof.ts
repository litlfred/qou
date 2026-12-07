import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jones-mobius-diagonal",
  title: "Proof of Jones polynomial as the diagonal of the categorical Möbius kernel",
  uses: ["lem:jones-mobius-diagonal"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Proof rewritten to state C(rho) = tr_M(rho(beta_K)) as a hypothesis and derive the rest by rearrangement, matching Lean `markov_eq_mobius_contact` (fields `contact_is_markov`, `renormalization`; sorry-free). The proof records that the hypothesis forces T_reg - E_cat to be isotopy invariant. The statement asserts the identification outright ('Then the contact coefficient is ...'), so it needs to name it as a hypothesis." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): whose $N \\to \\infty$ logarithmic\ngrowth rate is the hyperbolic volume\n([Kashaev volume–density](#rem:kashaev-volume-density))" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): **Surreal reading.** Under the surreal lift\n([Möbius renormalization](#rem:mobius-surreal-renormalization)) the regularized\ntwo-point $I_1$ and the contact term $I_2$ are both infinite surreals of\n$\\mathrm{ord}_\\omega = +1$ with the *same* leading coefficient; the shared\n$\\omega^{+1}$ divergence **is** this contact / self-energy, and $E_{\\mathrm{cat}}\n= \\mathrm{std}(I_1 - I_2)$ is the appreciable remainder. The lemma\nidentifies that shared divergence with $J_K(q)$." },
  ],
});
