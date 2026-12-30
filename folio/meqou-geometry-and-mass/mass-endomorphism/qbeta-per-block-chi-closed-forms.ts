import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:qbeta-per-block-chi-closed-forms",
  title:
    "Per-block character closed forms for $\\chi_\\lambda(\\Delta_{T_\\beta})(q)$ over $H_3(q)$, antipode pairing, and vanishing at $q = 1$",
  uses: [
    "prop:markov-trace-axiomatic-closed-form",
  ],
  cites: ["hoefsmit1974"],
  tags: [
    "qbeta",
    "per-block",
    "pre-archimedean",
    "wedderburn",
    "antipode",
    "closed-form",
  ],
  lean: {
    ref: "qou:QOU.BraidKnot.chi_block_antipode_pairing",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-07",
      body: "The nucleon words B_n, B_p entering Δ_{T_β} are not fixed, and the three closed forms are not computed from them in the seminormal representations. The Evidence paragraph lists the algebraic checks (vanishing at q = 1, antipode pairing, ordering relation, P(1) = −1, palindromy, first-order coefficients).",
    },
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "The Lean declaration chi_block_antipode_pairing proves χ_(1,1,1) = q⁻⁴χ_(3) for the closed-form rational functions taken as definitions; that these closed forms are the characters of Δ_{T_β} on the Wedderburn blocks of H_3(q) is not formalised.",
    },
    {
      kind: "caveat",
      date: "2026-12-07",
      body: "`2026-09-04-conjecture-carriers-round-two.lean` (`C3`) inhabits `CanonicalMarkovWeightsH3` via (y3, y21, y111) = (1, 0, 0).",
      see: "docs/audits/2026-09-04-conjecture-carriers-round-two.lean",
    },
  ],
});
