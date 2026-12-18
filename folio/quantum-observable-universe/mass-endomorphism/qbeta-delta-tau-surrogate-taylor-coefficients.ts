import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:qbeta-delta-tau-surrogate-taylor-coefficients",
  title:
    "Catalogue: Taylor coefficients of $\\Delta\\mathrm{tr}_M^{\\text{surr}}$ at $q = 1$, orders 0..7",
  proofs: ["prf:qbeta-delta-tau-surrogate-taylor-coefficients"],
  uses: [
    "conj:qbeta-per-block-chi-closed-forms",
  ],
  cites: ["hoefsmit1974"],
  tags: [
    "qbeta",
    "delta-tau-M",
    "taylor-coefficients",
    "witness-catalogue",
    "pre-archimedean",
  ],
  lean: {
    ref:
      "qou:QOU.BraidKnot.SurrogateTaylor.surrogate_taylor_division",
  },
  authorNotes: [
    {
      kind: "note",
      body: "Lean: the order-0 and order-1 coefficients are `delta_tau_M_surrogate_vanish_at_one` and `delta_tau_M_surrogate_hasDerivAt_one` (sorry-free).",
      date: "2026-12-07",
    },
  ],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/qbeta-delta-tau-surrogate-taylor-coefficients-0.svg", blockIndex: 0, hash: "f8d5dee8ee93" },
  ],

});
