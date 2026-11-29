import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration `p1_spectral_sobolev` derives only the monotonicity and non-negativity of $\\mu_k = [k]_q^2$, taking the eigenvalue formula and the Sobolev inequality as fields of an assumed context; the compact resolvent, the discrete spectrum, the two-sided bounds on $\\mu_k$, and the Sobolev embedding are not formalised." },
  ],
  label: "prop:q-spectral-sobolev",
  lean: { ref: "qou:QOU.FluidDynamics.p1_spectral_sobolev", validation: "not_checked" },
  title:
    "Spectral theory and Sobolev embedding for the $q$-Laplacian on $\\Omega^1(A)$",
  uses: [
    "rem:hodge-laplacian-relation",
    "prop:kelvin-dispersion-derivation",
    // The operator the whole proposition is about: its spectrum, its
    // eigenvalue growth, and the Sobolev space built from it.
    "rem:q-laplacian-interpretation",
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
