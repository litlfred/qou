import { conjecture } from "../../schema/builders";

export default conjecture({
  authorNotes: [
    { kind: "status", date: "2026-12-15", body: "Parts (a) and (c) are proved in the q-Fourier model (prop:q-fourier-model-spectral-sobolev, owner card tap 17:27:47Z 2026-12-15, issue #14939); the identification of the 1-forms with the model, is what stays open; quantum Peter-Weyl, now a cited proposition, does not by itself supply it." },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): forward-link [the quantum Peter–Weyl theorem](#prop:quantum-peter-weyl) | forward-link [argument sketch](#prf:q-spectral-sobolev-sketch)" },
    { kind: "note", date: "2026-12-08", body: "Open; tracked by bean qou-9li9 (prove or refute)." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration `p1_spectral_sobolev` derives only the monotonicity and non-negativity of $\\mu_k = [k]_q^2$, taking the eigenvalue formula, the $q$-integer monotonicity and the Sobolev inequality as fields of an assumed context; the compact resolvent, the discrete spectrum, the two-sided bounds on $\\mu_k$, and the Sobolev embedding are not formalised." },
  ],
  label: "conj:q-spectral-sobolev",
  proofs: ["prf:q-spectral-sobolev-sketch"],
  renamedFrom: ["prop:q-spectral-sobolev"],
  lean: { ref: "qou:QOU.FluidDynamics.p1_spectral_sobolev", validation: "not_checked" },
  title:
    "Spectral theory and Sobolev embedding for the $q$-Laplacian on $\\Omega^1(A)$",
  uses: [
    "rem:hodge-laplacian-relation",
    "prop:kelvin-dispersion-derivation",
    // The operator the whole statement is about: its spectrum, its
    // eigenvalue growth, and the Sobolev space built from it.
    "rem:q-laplacian-interpretation",
    "def:q-fourier-model",
    "prop:q-fourier-model-spectral-sobolev",
    "prop:q-integer-square-bounds",
    "prop:quantum-peter-weyl",
  ],
  tags: [
    "spectral-theory",
    "sobolev",
    "compact-resolvent",
    "q-laplacian",
    "regularity",
    "functional-analysis",
  ],
});
