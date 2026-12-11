import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:trm-hopf-sigma1-sq-closed-form",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.TrMHopfSigma1SqFromHecke.trM_sigma0_sq_conventionD",
    validation: "not_checked",
  },
  title: "Closed form for the canonical Markov trace of $\\sigma_1^2$ (positive Hopf braid)",
  tags: ["hecke-algebra", "markov-trace", "closed-form", "hopf-braid", "binomial-series"],
  uses: ["thm:markov-trace-ring-level"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Formalised under the owner ruling of 2026-12-11 (\"Formalise now\"). New module `QOU/BraidsAndKnots/TrMHopfSigma1SqFromHecke.lean` computes $\\mathrm{tr}(\\sigma_1^2)$ on the presented Iwahori–Hecke tower `QOU.SchurWeyl.Hecke` (a `RingQuot` of the free algebra) for every `MarkovTraceFamily`: `trM_sigma0_sq` gives $(q-q_i)z + q q_i$ on every level from the quadratic relation, linearity, $\\mathrm{tr}(1)=1$, $\\mathrm{tr}(\\sigma_1)=z$ and the consistency axiom; `trM_sigma0_sq_conventionD` gives $(q^4+1)/(q^2+1)$ at $q_i = q^{-1}$, $z = q^3/(q^2+1)$; `conventionD_alt_forms` proves the two other closed forms; `eps_expansion` fixes the Taylor coefficients through $\\varepsilon^9$ by a ring identity; `hecke2_trace_sigma_sq_conventionD` checks the value on the concrete rank-two Hecke algebra. Remaining gap: the existence of a Markov trace family on the whole tower at $z \\ne 0$ (Ocneanu) is not formalised in this repository, so the theorem is stated for every such family; bean `qou-gru6`. The comparison with the $c_n$ of $\\mathfrak{Q}_\\beta$ is a remark and is not formalised. The old class `BraidKnotOctonion.TrMHopfSigma1SqClosedForm` is kept.",
    },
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
