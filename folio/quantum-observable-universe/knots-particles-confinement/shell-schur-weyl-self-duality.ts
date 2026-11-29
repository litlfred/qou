import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shell-schur-weyl-self-duality",
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration fixed_iff_coeff_symm proves that for an algebra map permuting a linearly independent family by an involution, a combination of the family is fixed exactly when its coefficients are symmetric, and the file proves that $\\sigma_i \\mapsto h - \\sigma_i$ preserves the quadratic and braid relations; that $\\#$ sends $e_\\lambda$ to $e_{\\lambda^*}$ is not formalised." },
  ],
  uses: [
    "def:stable-atom",
    "def:quantum-su2",
    "thm:jones-markov-trace",
  ],
  title:
    "Schur-Weyl justification of shell-operator self-duality",
  lean: { ref: "qou:QOU.BraidKnot.ShellSchurWeylSelfDuality.fixed_iff_coeff_symm",
    validation: "not_checked",
  },
  cites: [
    "kassel1995",
    "mathas1999",
    "dipper-james1986",
  ],
  tags: [
    "schur-weyl",
    "representation-duality",
    "shell-closure",
    "conjugate-partition",
    "self-duality",
    "quantum-group",
    "sigma-shell",
  ],
});
