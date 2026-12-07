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
    { kind: "note", date: "2026-12-07", body: "Lean differs from the statement: `knot_factor_shell_closed` assumes `MarkovEquilibrium`, which asks for vanishing of $c_\\mu c^*_\\mu$ on every non-trivial partition in the expansion (not only weighted ones), takes the trivial-block product as a hypothesis (here it follows from the one-dimensional trivial representation), and adds `weight_normalised` ($w_{(n)} = 1$), so the Lean conclusion reads $a = 1$. The formaliser should drop `weight_normalised`, derive `trivial_block`, and restrict `vanish_offblock` to weighted blocks. The sign block $(1^n)$ has $\\chi(\\beta)\\chi(\\beta^*) = 1$ for every braid, so (E) needs $w_{(1^n)} = 0$, which holds for $n \\geq 3$ at $z = q^3/(q^2+1)$." },
  ],
});
