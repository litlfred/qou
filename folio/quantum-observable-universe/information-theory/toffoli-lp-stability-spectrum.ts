import { remark } from "../../schema/builders";

export default remark({
  label: "rem:toffoli-lp-stability-spectrum",
  interprets: "prop:toffoli-lp-stability",
  title: "The spectrum of the Toffoli Gram matrix and the numerical cone margins",
  uses: ["prop:toffoli-lp-stability", "tbl:toffoli-lp-stability-table2-data"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Spectrum, one-dimensional radical and quotient condition number moved back into item 3 of prop:toffoli-lp-stability, where they are proved (owner card tap 2026-12-11, \"All 9 (Recommended)\"; Lean `QOU.Information.toffoli_lp_stability_full`). This remark keeps the unproved facts: the decimal values at $q_0$, the Hecke $*$-Gram signature and $S\\vec t(q_0)$ positivity, the $q_0$ cone minima, the decimal value of $q_c$, the codimension count, minimal degree and uniqueness of the $(z, \\hbar_\\times)$ form, and irreducibility of the curve relation." },
    { kind: "status", date: "2026-12-11", body: "Split from prop:toffoli-lp-stability by the result-completeness drain (standing rule 2026-12-11, item 3). Not formalised: one-dimensionality of the radical, the eigenvalues and lambda_min(G(q_0)), the quotient condition number, the Hecke *-Gram signature and S t(q_0) positivity, the q_0 cone minima, uniqueness and value of the root q_c, minimal degree and uniqueness of the (z, hbar) form, and irreducibility of the curve relation (see the 2026-12-07 note on the proposition)." },
  ],
  tags: ["toffoli", "gram-matrix", "lp-duality"],
});
