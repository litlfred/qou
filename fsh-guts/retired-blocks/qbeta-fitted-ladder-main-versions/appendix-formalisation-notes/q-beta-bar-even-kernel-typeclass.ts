import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-beta-bar-even-kernel-typeclass",
  defines: ["q-beta-bar-even-kernel-typeclass"],
  renamedFrom: ["prop:q-beta-bar-even-kernel-typeclass"],
  title:
    "$\\mathfrak{Q}_\\beta$ formalize-first unified typeclass — bundling three §4 gates (radius-of-convergence, $q=1$ shadow, direction sanity) into one parametric Lean typeclass so any future kernel candidate $F(q)$ becomes a single class-instance attempt",
  lean: {
    ref: "qou:QOU.QBeta.BarEvenKernelTypeclass.BarEvenKernel",
    validation: "not_checked",
  },
  uses: [
    "prop:q-beta-bar-even-kernel-invariant",
    "conj:q-beta-radius-of-convergence-gate",
    "prop:q-beta-q-eq-one-shadow-gate",
    "rem:q-beta-direction-sanity-gate",
    "conj:q-beta-c-k-recursion-from-habiro-q-difference",
  ],
  cites: ["jones1987", "wenzl1988", "habiro2004"],
  tags: [
    "q-beta",
    "precision-ladder",
    "structural",
    "formalize-first",
    "unified-typeclass",
    "kernel-invariant",
    "no-fit",
  ],
  authorNotes: [
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation verification (`qou-x60n`, `qou-z9ws`): `2026-08-30-gate-classes-admit-zero.lean` (`GateProbe3`) instantiates `BarEvenKernel` at its intended substrate pole and shadow values while noting `direction_match` uses the additive `10 * target` band.",
      see: "docs/audits/2026-08-30-gate-classes-admit-zero.lean",
    },
    {
      kind: "status",
      body:
        "**Definition (this block).** Sorry-free Lean class definition " +
        "(`q-beta-bar-even-kernel-typeclass.lean`) with three lifting lemmas " +
        "(`bar_even_kernel_implies_q_one_shadow`, " +
        "`bar_even_kernel_implies_direction_sanity`, " +
        "`bar_even_kernel_implies_radius_of_convergence`). Pure Lean " +
        "infrastructure; no sympy probe — the structural content is captured " +
        "by the type definitions.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The bundled gates in `q-beta-bar-even-kernel-typeclass.lean` are " +
        "stated against **substrate decimal literals**: `uSubstrate : ℝ := " +
        "0.008517234550156142` with `radiusTolerance := uSubstrate / " +
        "1000000`, and `directionTarget := 0.99824`. The §4(a) gate is " +
        "literally `|pole - uSubstrate| ≤ radiusTolerance` — a numerical " +
        "proximity claim about a substrate value — so the `ℝ` is forced by " +
        "the statement rather than chosen. (Same disposition as " +
        "`q-beta-radius-of-convergence-gate`, which carries the same " +
        "`u_substrate` literal.)",
    },
  ],
});
