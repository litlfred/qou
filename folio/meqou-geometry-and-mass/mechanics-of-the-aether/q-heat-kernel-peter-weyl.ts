import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "lean.ref now names one theorem that states every item of the block: QOU.SchurWeyl.ContentCasimir.content_casimir_every_item. Axioms propext, Classical.choice, Quot.sound at most. Issue #21289." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (standing rule 2026-12-11). Rules 2 and 4: the statement now says exactly what qHeatKernel_reebLaplacian_block_eigenvalue proves (K of characteristic zero, q nonzero, not a root of unity, q != q^{-1}, n >= 1; the cleared Jucys-Murphy element acts on the block of lambda by (q - q^{-1})^2 mu_lambda). Rule 3: the full-twist and Reeb-holonomy identification, the q -> 1 limit, the finite-step reading, the weight-1 argument and the spatial eigenvalue moved to new rem:q-heat-kernel-peter-weyl-reeb-reading. The proof now explains the block eigenvalue from the seminormal form. Lean unchanged." },
    { kind: "caveat", date: "2026-12-07", body: "Lean ref moved from the definition qHeatKernelPeterWeyl to QOU.qHeatKernel_reebLaplacian_block_eigenvalue, which proves the block eigenvalue: for $q$ not a root of unity and $q \\neq q^{-1}$, the cleared Reeb-holonomy Laplacian $\\sum_k (q L_k + q^{-1} L_k^{-1} - (q + q^{-1}))$ acts on the Wedderburn block of $\\lambda \\vdash n$ by $(q - q^{-1})^2 \\mu_\\lambda(q)$, with $\\mu_\\lambda$ the symmetric-integer content sum (via QOU.BraidKnot.Hecke.heckeWedderburn_reebLaplacianB). The spectral decomposition of the heat flow is the separate conjecture conj:q-heat-kernel-spectral-decomposition. The identification of $\\Delta^2_k$ with the Reeb holonomy and the weight-1 reduction of $\\Delta_q$ are pending in Lean. QOU.reeb_weight_summand_eq_symInt gives the per-cell summand identity used inside this theorem." },
    { kind: "caveat", date: "2026-11-29", body: "(Superseded 2026-12-28.) The Lean declaration qHeatKernelPeterWeyl is a definition naming the summability of $\\sum_\\lambda d_\\lambda e^{-\\mu_\\lambda t}$ and proves nothing; the spectral decomposition of the $q$-heat flow and the identification of $\\mu_\\lambda$ as the eigenvalue of the Reeb-holonomy Laplacian are not formalised, and the content formula for $\\mu_\\lambda$ enters as a definition." },
  ],
  label: "prop:q-heat-kernel-peter-weyl",
  title: "Content-Casimir eigenvalue of the $q$-heat kernel on Peter--Weyl components (archimedean)",
  tags: ["q-heat-equation", "peter-weyl", "heat-kernel", "hecke", "wedderburn", "archimedean"],
  lean: { ref: "qou:QOU.SchurWeyl.ContentCasimir.content_casimir_every_item",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:q-step", 
    "meqou-foundations:def:categorical-fourier",
    "prop:q-gaussian-solves-q-heat",
  ],
});
