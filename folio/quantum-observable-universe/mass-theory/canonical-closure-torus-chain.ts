import { conjecture } from "../../schema/builders";

/**
 * The canonical atomic word, once its averaged letters are resolved to a
 * crossing sign, is a chain form — each generator once, in order, as a single
 * power — so its closure is a linear connected sum of (2, odd)-torus knots
 * with one unknot, of bridge number exactly 2A+1, and Milnor's infimum of
 * total curvature over its isotopy class is 2π(2A+1).
 *
 * Restated as a conjecture 2026-12-11 (bean qou-72du); the Seifert-form algebra is
 * prop:torus-knot-seifert-alexander. Exponent bookkeeping and the Seifert-form algebra are in
 * `lean/QOU/Mass/TorusKnotPages.lean` (sorry-free). The two topological
 * facts — composite closed braids, and removing a T(2,±1) band — and Milnor's
 * theorem are classical and cited; the chain form itself is verified exactly
 * for A ≤ 12 by `the_canonical_closure_is_a_chain_of_torus_links_probe.py`.
 */
export default conjecture({
  label: "conj:canonical-closure-torus-chain",
  tracking: ["qou-72du"],
  title:
    "The canonical closure is a chain of $(2,\\mathrm{odd})$-torus knots: bridge number $2A+1$ and total curvature $2\\pi(2A+1)$",
  uses: [
    "def:atomic-braid",
    "def:canonical-braid-interface-composition",
    "prop:closed-braid-connected-sum",
    "prop:milnor-total-curvature-bridge",
    "prop:torus-knot-seifert-alexander",
  ],
  cites: ["milnor1950", "birman1974"],
  tags: [
    "mass-theory",
    "knot-theory",
    "torus-knots",
    "bridge-number",
    "total-curvature",
    "fary-milnor",
    "draft",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-14", body: "Kept as a conjecture (case (b), tracked by qou-72du). The manifest no longer carries `lean: { ref: \"qou:QOU.Mass.TorusKnotPages.curvature_floor\", sorryFree: true, validation: \"not_checked\" }` or the tag `lean-formalised`: `curvature_floor` (in `BraidKnotOctonion/TorusKnotPages.lean`, unchanged) takes $\\mu = A+1$, $A$ knotted components and $\\mu + \\#\\text{knotted} \\le b$ as hypotheses and concludes $2A+1 \\le b$ by `omega`, so it formalises none of the chain form, the component count, the connected-sum decomposition, the bridge number or the curvature infimum. A Lean reference returns when the chain form and the component count are proved on a formal canonical word (qou-72du, item i)." },
    { kind: "status", date: "2026-12-11", body: "Restated as a conjecture by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 1 and 4), tracked by qou-72du. The Lean-proved part, the unimodular Seifert form and the continuant of $T(2, 2g+1)$, is kept as prop:torus-knot-seifert-alexander. What remains open here: the chain form and exponent table (argued block by block, checked for $A \\le 12$, not formalised), and the topological steps, which rest on prop:closed-braid-connected-sum and prop:milnor-total-curvature-bridge, whose locators in birman1974 and milnor1950 could not be checked against the sources in two drain rounds. `curvature_floor` is the arithmetic step from $\\mu = A+1$ and $A$ knotted components to $b \\ge 2A+1$ only." },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation regression guard (`qou-x60n`): `2026-08-23-free-prop-real-module-probe.lean` guards `QOU.Mathlib.HeckeAlgebra.IwahoriHeckeAlgebra` in the upstream import closure of `QOU.Mass.TorusKnotPages`.",
      see: "docs/audits/2026-08-23-free-prop-real-module-probe.lean",
    },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): ## What is formalised, what is checked, what is cited\n\n`QOU.Mass.TorusKnotPages` carries the algebra: the Seifert form\nof $T(2,n)$ is unimodular for every odd $n$; the continuant of $V - X V^{\\mathsf T}$\nsatisfies $(X+1) D_{2g} = X^{2g+1} + 1$, so the Alexander polynomial is\n$(X^n+1)/(X+1)$ and divides $X^{2n}-1$; the floor $2A+1 \\le b \\le 3A$ is\nbookkeeping from $\\mu = A+1$ and $A$ knotted components.\nThe chain form and its exponents are verified exactly for $A \\le 12$, and the\nsymbolic predictions -- components, knot types, linking, and that $W'_A$ closes\nto the same link (Jones polynomial and per-component Jones) -- for $A \\le 4$,\nby `the_canonical_closure_is_a_chain_of_torus_links_probe.py`; the\ncomputational instance at $A \\le 6$ via Reidemeister simplification and\nVogel's algorithm is `the_curvature_floor_is_sharp_probe.py`. Not formalised:\nthe two topological facts above, Milnor's theorem, and the identification of\nthe components from their Jones polynomials." },
  ],
});
