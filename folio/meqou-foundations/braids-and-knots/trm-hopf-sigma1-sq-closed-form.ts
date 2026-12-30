import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trm-hopf-sigma1-sq-closed-form",
  lean: {
    ref: "qou:QOU.Braiding.trM_sigma1_sq_every_item",
    validation: "not_checked",
  },
  title: "Closed form for the canonical Markov trace of $\\sigma_1^2$ (positive Hopf braid)",
  tags: ["hecke-algebra", "markov-trace", "closed-form", "hopf-braid", "binomial-series"],
  uses: ["thm:markov-trace-ring-level"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.Braiding.trM_sigma1_sq_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21254." },
    { kind: "note", date: "2026-12-11", body: "Statement narrowed (owner standing rule 2026-12-11, rules 2 and 3): the hypotheses on tr_M (linearity, tr_M(1) = 1, tr_M(σ₁) = z with (q²+1)z = q³) are stated, and the closed form is given fraction-free. The value at q_0, the equivalent forms, the Q_β paragraph and the ε-coefficients moved to rem:trm-hopf-sigma1-sq-context. New Lean sibling trm-hopf-sigma1-sq-closed-form.lean derives tr(σ²) = (q − q⁻¹)z + 1 from the quadratic relation (trM_sigma_sq_of_quadratic) and the closed form (trM_sigma1_sq_closed_form); axioms propext, Quot.sound. The old class TrMHopfSigma1SqClosedForm, which assumed the value, is no longer the ref." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration TrMHopfSigma1SqClosedForm is a class whose field asserts the closed form; the identity $(q-q^{-1})z + 1 = (q^4+1)/(q^2+1)$ at $z = q^3/(q^2+1)$ is proved as `QOU.QBeta.JonesNormalisation.trace_sigma_sq_conventionD`, while the step $\\mathrm{tr}_M(\\sigma_1^2) = (q-q^{-1})z + 1$ from the quadratic relation and the Markov property, the alternative closed forms and the $\\varepsilon$-expansion are not formalised." },
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** " +
        "The Lean module " +
        "`lean/QOU/Braiding/TrMHopfSigma1SqClosedForm.lean` uses " +
        "`Real.sqrt`. These are real-analytic constructs with no " +
        "generic-`CommRing` counterpart, so the `ℝ` specialisation is " +
        "forced by the statement itself rather than chosen. The block " +
        "therefore sits on the archimedean side of the §7c wall by " +
        "construction.",
    },
    {
      kind: "note",
      date: "2026-08-09",
      body:
        "**Convention D correction, and the §7c note above is now stale.** " +
        "The boxed closed form was derived from the excised convention C, " +
        "$z = 1/(q^{1/2}+q^{-1/2})$, which is why it carried half-integral " +
        "powers: $(q-q^{-1})\\cdot z$ collapses to $q^{1/2}-q^{-1/2}$ only " +
        "because $q - q^{-1} = (q^{1/2}-q^{-1/2})(q^{1/2}+q^{-1/2})$. Under " +
        "the production convention D, $z = q^3/(q^2+1)$, the answer is " +
        "**rational** in $q$: $\\mathrm{tr}_M(\\sigma_1^2) = (q^4+1)/(q^2+1) " +
        "= q[2]_{q^2}/[2]_q$, giving $1.12808874411435378559$ at $q_0$ " +
        "against the withdrawn C value $1.10438805825918163783$. The " +
        "$\\varepsilon$-expansion is correspondingly no longer binomial — it " +
        "is a period-8 damped oscillation with radius of convergence " +
        "$\\sqrt2$ — so Table 1's $\\binom{-1/2}{k-1}$ column and Table 2's " +
        "bare-Markov column have both been recomputed. **Two follow-ups, " +
        "neither done here.** (i) The Lean module " +
        "`lean/QOU/Braiding/TrMHopfSigma1SqClosedForm.lean` still states the " +
        "C form over `Real.sqrt`; under D no square root occurs, so the §7c " +
        "archimedean justification in the note above no longer holds and the " +
        "statement should move to a generic `CommRing` (or `Field`) base. " +
        "(ii) `computations/probe_F_n_categorical_derivation.py` verified the " +
        "C binomial coefficients and has not been re-run; the D coefficients " +
        "in Table 1 are exact rationals derived symbolically, not witnessed.",
    },
    {
      kind: "note",
      date: "2026-11-27",
      body:
        "**Follow-up (i) above is done.** The Lean module " +
        "`lean/BraidKnotOctonion/TrMHopfSigma1SqClosedForm.lean` now states the " +
        "convention-D value $(q^4+1)/(q^2+1) = (q-q^{-1})\\,q^3/(q^2+1) + 1$ over a " +
        "generic field, with no square root, and proves by `rfl` that it agrees " +
        "with the canonical `MarkovTraceTower` instance. Follow-up (ii) is untouched.",
    },
  ],
});
