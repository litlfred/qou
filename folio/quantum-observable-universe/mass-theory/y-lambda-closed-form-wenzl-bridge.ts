import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration y_lambda_closed_form_wenzl_bridge compares two expressions that are both defined as the Wenzl Schur ratio and checks the substitution $X = q^4$; that this ratio is the central coefficient $y_\\lambda$ of the Jones–Markov trace is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "prop:y-lambda-closed-form-wenzl-bridge",
  title:
    "Closed form for Jones-Markov $y_\\lambda$ via Wenzl Schur-element bridge ($Q = q^2$, $z_{\\mathrm{GL}} = q z$)",
  lean: {
    ref: "qou:QOU.MassTheory.Backing.YLambdaClosedFormWenzlBridge.y_lambda_closed_form_wenzl_bridge",
    validation: "not_checked",
  },
  uses: [
    // conj:alpha-k-derivation-procedure removed (qou-tm3c): the closed form is Wenzl's Schur-element formula (wenzl1988, orellana1998) with Chlouveraki's uniqueness; it avoids the linear-system route that conjecture describes.
    "prop:wedderburn-weight-canonical",
  ],
  cites: ["wenzl1988", "orellana1998", "chlouveraki2016"],
  tags: [
    "y-lambda",
    "schur-element",
    "wenzl",
    "orellana",
    "convention-bridge",
    "closed-form",
    "q-rational",
    "principal-specialization",
  ],
});
