import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "`lean.ref` now points at `markov_coefficient_iff` (`lean/QOU/MassTheory/MarkovTraceClosedForm.lean`): over any commutative ring in which $q$ and every $1 - q^m$, $m \\neq 0$, are units, and for every Markov parameter $z$ with $X(1 - Q + qz) = qz$, the coefficients of the irreducible characters in a Markov trace are determined by the trace and are the normalised hook-content products. `hookContent_level` identifies the product at $X = Q^r$ with the principal specialisation; `y_lambda_closed_form_wenzl_bridge` remains the integer-level form, with uniqueness of the level. Nothing in the statement is cited. Axioms `propext`, `Classical.choice`, `Quot.sound` only. Issue #17973. This supersedes the caveat below." },
    { kind: "caveat", date: "2026-11-29", body: "[Superseded 2026-12-23.] The Lean declaration y_lambda_closed_form_wenzl_bridge compares two expressions that are both defined as the Wenzl Schur ratio and checks the substitution $X = q^4$; that this ratio is the central coefficient $y_\\lambda$ of the Jones–Markov trace is not formalised." },
  ],
  label: "prop:y-lambda-closed-form-wenzl-bridge",
  title:
    "Closed form for Jones-Markov $y_\\lambda$ via Wenzl Schur-element bridge ($Q = q^2$, $z_{\\mathrm{GL}} = q z$)",
  lean: {
    ref: "qou:QOU.MassTheory.MarkovTraceClosedForm.markov_coefficient_iff",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:wenzl-markov-trace-weights", 
    // conj:alpha-k-derivation-procedure removed (qou-tm3c): the closed form is Wenzl's Schur-element formula (wenzl1988, orellana1998), proved here; it avoids the linear-system route that conjecture describes.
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
