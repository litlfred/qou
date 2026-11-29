import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:knot-factor-shell-closed",
  title:
    "Shell-closed $Z = N$ even-even nuclei give $a = 1$ exactly",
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
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration knot_factor_shell_closed proves that the knot factor equals the trivial-partition weight under the hypothesis MarkovEquilibrium, which encodes the projection onto the trivial idempotent; the cancellation of the pp and nn character shifts for $Z = N$ even-even nuclei, which yields that hypothesis and $a_\\mathcal{K} = 1$, is not formalised." },
  ],
});
