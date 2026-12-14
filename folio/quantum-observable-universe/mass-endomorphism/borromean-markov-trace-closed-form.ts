import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-markov-trace-closed-form",
  title:
    "Borromean Markov trace $\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$",
  lean: { ref: "qou:QOU.MassTheory.Backing.BorromeanHeckeTrace.borromean_hecke_trace" },
  uses: [
    "thm:jones-markov-trace",
    "def:frobenius-hopf-aether",
    // broken-ref removed (Phase 7): prop:borromean-vol-8G
  ],
  cites: [
    "jones1987",
    "murasugi1996",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-14",
      body: "`BorromeanHeckeTrace.lean` multiplies $(\\sigma_1^{-1}\\sigma_2)^3$ out in the normal-form algebra of $H_3(q)$, evaluates the Markov trace for general $z$ ($1 - h^4 - h^5 z + h^4 z^2$) and proves $(h^2 + 4)\\,\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = 4 + h^2 - 3h^4 - h^6$ at $(q^2 + 1) z = q^3$, ring-first. The Jones-polynomial route (`BorromeanMarkovTrace.lean`) is now a cross-check.",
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
