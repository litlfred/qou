import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-12-07", body: "Lean ref moved from the definition qHeatKernelPeterWeyl to QOU.qHeatKernel_reebLaplacian_block_eigenvalue, which proves part 2: for $q$ not a root of unity and $q \\neq q^{-1}$, the cleared Reeb-holonomy Laplacian $\\sum_k (q L_k + q^{-1} L_k^{-1} - (q + q^{-1}))$ acts on the Wedderburn block of $\\lambda \\vdash n$ by $(q - q^{-1})^2 \\mu_\\lambda(q)$, with $\\mu_\\lambda$ the symmetric-integer content sum (via QOU.BraidKnot.Hecke.heckeWedderburn_reebLaplacianB). Part 1, the spectral decomposition of the heat flow, is not proved, by the proof block's own account, and remains open: the identification of $\\Delta^2_k$ with the Reeb holonomy and the weight-1 reduction of $\\Delta_q$ are not formalised either. Proposed (needs owner approval): split part 1 out as a conjecture." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qHeatKernelPeterWeyl is a definition naming the summability of $\\sum_\\lambda d_\\lambda e^{-\\mu_\\lambda t}$ and proves nothing; the spectral decomposition of the $q$-heat flow and the identification of $\\mu_\\lambda$ as the eigenvalue of the Reeb-holonomy Laplacian are not formalised, and the content formula for $\\mu_\\lambda$ enters as a definition." },
  ],
  label: "prop:q-heat-kernel-peter-weyl",
  title: "Peter--Weyl decomposition of the $q$-heat kernel (archimedean)",
  tags: ["q-heat-equation", "peter-weyl", "heat-kernel", "hecke", "wedderburn", "archimedean"],
  lean: { ref: "qou:QOU.qHeatKernel_reebLaplacian_block_eigenvalue",
    validation: "not_checked",
  },
  uses: ["def:q-step", 
    "def:categorical-fourier",
    "prop:q-gaussian-solves-q-heat",
  ],
});
