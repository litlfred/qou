import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:knot-factor-shell-closed",
  title:
    "Under the shell-closure equilibrium hypothesis the knot factor is the trivial-block weight",
  lean: {
    ref: "qou:QOU.BraidKnot.knot_factor_shell_closed",
    validation: "not_checked",
  },
  uses: ["meqou-geometry-and-mass:prop:knot-factor-spectral-form"],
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
    { kind: "note", date: "2026-12-07", body: "The Lean `knot_factor_shell_closed` matches the statement: `MarkovEquilibrium` is hypothesis (E), vanishing of $c_\\mu c^*_\\mu$ only on non-trivial blocks with $w_\\mu \\neq 0$; the trivial-block product is derived from the one-dimensional trivial character ($\\chi_{(n)}(\\beta) = q^{e}$, mirror $q^{-e}$, `trivialChar_mul_mirror`, $d_{(n)} = 1$); the conclusion is $a_\\mathcal{K} = w_{(n)}$ with no normalisation of $w_{(n)}$. The link between the abstract `HeckeExpansion` data and the braid word enters as the hypotheses `hc`, `hc_mirror`, `hdim`. The sign block $(1^n)$ has $\\chi(\\beta)\\chi(\\beta^*) = 1$ for every braid, so (E) needs $w_{(1^n)} = 0$, which holds for $n \\geq 3$ at $z = q^3/(q^2+1)$." },
  ],
});
