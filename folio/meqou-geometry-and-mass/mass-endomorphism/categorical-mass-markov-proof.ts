import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-mass-markov",
  title: "Proof of Categorical mass as Markov trace",
  uses: ["prop:categorical-mass-markov", "meqou-foundations:thm:jones-markov-trace", "thm:hecke-radical-is-tl-kernel"],
  computation: {
    engine: "sympy",
    script: "computations/markov/markov_trace_canonical.py",
    // The body already told the reader to reproduce with this script. It just
    // could not be DECLARED, because the script emitted no witness -- so the
    // nine values in its convention C-vs-D table were traceable only by
    // coincidence, matching decimals in `alpha-k-jones-markov-h3` and
    // `gram-matrix-dual`, neither of which is what the block cites (qou-ft3p).
    witness: [
      "computations/markov/markov-trace-canonical.witness.json",
    ],
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "The vanishing and the non-vanishing of the weights are cited from the Jones-Markov theorem, in place of the content product; the Lean proof still uses the content product (ocneanuWeight_conventionD_eq_zero_of_three_rows) (owner card 2027-01-01, option \"A Start now (Recommended)\"; proposal docs/audits/2027-01-01-schur-weyl-consolidation-proposal.md; bean qou-ptel). Statement and Lean reference unchanged." },
    { kind: "note", date: "2026-12-11", body: "The paragraph proving braid-class invariance of the framing-corrected value moved with that claim to rem:categorical-mass-markov-framing (owner standing rule 2026-12-11, rule 3); the proof now covers exactly the three items of categorical_mass_markov." },
    {
      kind: "note",
      date: "2026-12-07",
      body: "Lean: TraceQuotGeneric.traceRadicalIdeal_eq_ker, traceQuotEquiv; MarkovQuotientCounit.wtrace_not_multiplicative, no_algHom_eq_quotTrace, singleLevelMass (sorry-free); MassTraceMarkovClass.holTrace_eq_of_markovEquiv for the class invariance. The Drinfeld–Kohno/KZ holonomy at real q0 (Kohno Thm 1.2.8, 2.2.4, Remark 1.3.14) belongs with prop:drinfeld-kohno-theorem, not in this proof.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): bundle = QOU.SchurWeyl.CategoricalMassMarkovStatement.categorical_mass_markov; no_algHom_eq_quotTrace; wtrace_degenerate_of_three_strands; ocneanuWeight_conventionD_eq_zero_of_three_rows" },
  ],
});
