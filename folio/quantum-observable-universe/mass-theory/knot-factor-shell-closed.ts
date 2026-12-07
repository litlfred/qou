import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:knot-factor-shell-closed",
  title:
    "Under the shell-closure equilibrium hypothesis the knot factor is the trivial-block weight",
  lean: {
    ref: "qou:QOU.BraidKnot.knot_factor_shell_closed",
    validation: "not_checked",
  },
  uses: ["prop:knot-factor-spectral-form"],
  tags: [
    "knot-factor",
    "shell-closed",
    "even-even",
    "markov-equilibrium",
    "carbon-12",
    "calcium-40",
    "iron-56",
    "lead-208",
  ],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Restated with the owner's approval (group B statement fixes). The former claim chi_lambda(beta beta*) = delta_{lambda,(n)} chi_(n)(1)^2 was false: on the sign block (1^n) the product chi(beta) chi(beta*) is 1 for every braid, and beta beta* is invertible so it cannot project onto e_(n). The new statement names the equilibrium hypothesis (E) on the character products of the weighted non-trivial blocks; the sign block is excluded automatically whenever its weight vanishes (n >= 3 at z = q^3/(q^2+1)). The title no longer says a = 1. Lean differs: MarkovEquilibrium asks for vanishing of c_mu c*_mu on every non-trivial partition in the expansion (not only weighted ones), takes the trivial-block product as a hypothesis (here it follows from the 1-dimensional trivial representation), and adds weight_normalised (w_(n) = 1), so the Lean conclusion reads a = 1; the formaliser should drop weight_normalised, derive trivial_block, and restrict vanish_offblock to weighted blocks." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration knot_factor_shell_closed proves that the knot factor equals the trivial-partition weight under the hypothesis MarkovEquilibrium, which encodes the projection onto the trivial idempotent; the hypothesis itself is assumed in the statement as well, so nothing about $Z = N$ even-even nuclei is formalised." },
  ],
});
