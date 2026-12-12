import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-markov-trace-closed-form",
  title:
    "Borromean Markov trace $\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$",
  lean: { ref: "qou:QOU.BraidsAndKnots.borromean_markov_trace_closed_form" },
  uses: [
    "thm:jones-markov-trace",
    "def:frobenius-hopf-aether",
    // broken-ref removed (Phase 7): prop:borromean-vol-8G
  ],
  cites: [
    "jones1987",
    "murasugi1996",
  ],
  tracking: ["qou-cphx"],
  provedIn: {
    cite: "murasugi1996",
    locator:
      "Ch. 10 (Jones polynomial V(B_3, t) = −t⁻³ + 3t⁻² − 2t⁻¹ + 4 − 2t + 3t² − t³ of the Borromean rings; 3-component Markov-trace closure normalisation tr_M = V/[2]_q² in jones1987, §11)",
  },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "The Borromean Jones polynomial $V(\\mathcal{B}_3, t)$ and $3$-component closure normalisation $\\mathrm{tr}_M = V/[2]_q^2$ are cited (`provedIn`) to Murasugi Ch. 10 and Jones §11; `BorromeanMarkovTrace.lean` machine-checks the polynomial division by $u + 2$, substitution $u = h^2 + 2$ giving $(4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$, exact $h^2 = 0$ cancellation, and bar-invariance.",
    },
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/borromean_markov_trace_h_expansion_50dps.py",
    witness:
      "computations/borromean-markov-trace-h-expansion-50dps.witness.json",
    consumers: [
      "computations/mass_formula_6term_mpfr_50dps.py",
    ],
    status: "verified",
  },
  tags: [
    "borromean",
    "markov-trace",
    "jones-polynomial",
    "closed-form",
    "h-expansion",
    "topological-invariant",
    "linking-weight",
  ],
});
