import { remark } from "../../schema/builders";

export default remark({
  label: "rem:markov-trace-frobenius-selection-witness-table",
  interprets: "meqou-geometry-and-mass:prop:markov-trace-frobenius-selection",
  title: "Numerical cross-check of the selected Markov trace on the atomic words",
  uses: ["meqou-geometry-and-mass:prop:markov-trace-frobenius-selection"],
  cites: ["codata2022"],
  // The numerical-verification table in the .md reads this witness;
  // it moved here from prop:markov-trace-frobenius-selection
  // (validator val-block-computation, 2026-11-15); same pairing as
  // q-hecke-seminormal-character-closure.ts.
  computation: {
    engine: "mpmath",
    script: "computations/atomic_tr_m_mpfr_50dps.py",
    witness: "computations/atomic-tr-m-mpfr-50dps-proton.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "caveat",
      body: "**Still open, and not repaired here.** The narrative *derivation-chain* documents for these atoms (`{p,n,D}-tr-M-q0`, `markov-trace-assembly-*`) derive their characters by reading a **crossing number** off `atom_braid_word_3A`, whose own docstring states that it returns Hecke elements rather than a braid word and that no topological quantity may be read off it. The live producers do not take that route — they evaluate $\\chi^\\lambda$ as a matrix product in the seminormal representation — so the numbers above are unaffected, but those documents describe a computation nobody performs. Tracked in `qou-1ucq`. A separate open point: the deuteron's bridge leg is recorded `bridge_is_color_blind: true`, the mixed-nucleus colour-blindness of bean `qou-fv0s`.",
    },
    {
      kind: "note",
      date: "2026-08-30",
      body: "**Provenance (regenerated 2026-08-30, bean `qou-1ucq`).** The values above are read from the committed proton-anchored witnesses [`computations/markov/markov-peel-atomic-tr-m.witness.json`](../../../computations/markov/markov-peel-atomic-tr-m.witness.json) and [`computations/canonical-tr-m-via-chi-cache.witness.json`](../../../computations/canonical-tr-m-via-chi-cache.witness.json), not hand-computed. They **replace** a convention-C table (proton $1.0653061442544499$, neutron $0.9232332299116371$, deuteron $0.3882864240747888$) that had been flagged stale on 2026-08-09 and left in place; the correction is $+7.55\\,\\%$, $+6.99\\,\\%$ and $+48.1\\,\\%$ respectively, so the deuteron row in particular was not a rounding-level defect. Its superseded error column, $\\leq 8.16\\times 10^{-16}$, measured agreement among paths that were all in the same convention — it was never a bound on the quantity.",
    },
  ],
});
