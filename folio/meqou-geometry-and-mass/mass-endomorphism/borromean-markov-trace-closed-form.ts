import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-markov-trace-closed-form",
  title:
    "Borromean Markov trace $\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)/(h^2 + 4)$",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.borromean_markov_trace_closed_form_complete",
    validation: "leanok",
  },
  uses: [
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:def:frobenius-hopf-aether",
    // broken-ref removed (Phase 7): prop:borromean-vol-8G
  ],
  cites: [
    "jones1987",
    "murasugi1996",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-16",
      body: "Lean (`qou-cphx`, `qou-pcit`): `QOU.BraidsAndKnots.CitedBorromeanConnectedSumAndCoendRibbon.borromean_markov_trace_closed_form_complete` proves the full cited Murasugi–Jones + normal-form $H_3(q)$ closure over any `[CommRing R]` with $q \\cdot q^{-1} = 1$, $h = q - q^{-1}$, and $(q^2 + 1) z = q^3$: (i) $[2]_q^2 = (q + q^{-1})^2 = h^2 + 4$; (ii) direct 6-crossing $H_3(q)$ expansion $(\\sigma_0^{-1}\\sigma_1)^3$ evaluating $(h^2 + 4)\\,\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = 4 + h^2 - 3h^4 - h^6$; (iii) Murasugi's 3-component Jones polynomial relation $V(\\mathcal{B}_3, q^2) = [2]_q^2\\,\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = 4 + h^2 - 3h^4 - h^6$; and (iv) exact quotient closed form $\\mathrm{tr}_M(\\beta_{\\mathrm{Bor}}) = (4 + h^2 - 3h^4 - h^6)\\,(h^2 + 4)^{-1}$ whenever $h^2 + 4$ is invertible in $R$. `QOU.MassTheory.Backing.BorromeanHeckeTrace.borromean_hecke_trace` remains the cleared $H_3(q)$ companion. Axioms: propext, Classical.choice, Quot.sound.",
    },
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
