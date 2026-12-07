import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration qHeatKernelPeterWeyl is a definition naming the summability of $\\sum_\\lambda d_\\lambda e^{-\\mu_\\lambda t}$ and proves nothing; the spectral decomposition of the $q$-heat flow and the identification of $\\mu_\\lambda$ as the eigenvalue of the Reeb-holonomy Laplacian are not formalised, and the content formula for $\\mu_\\lambda$ enters as a definition." },
  ],
  label: "prop:q-heat-kernel-peter-weyl",
  title: "Content-Casimir eigenvalue of the $q$-heat kernel on Peter--Weyl components (archimedean)",
  tags: ["q-heat-equation", "peter-weyl", "heat-kernel", "hecke", "wedderburn", "archimedean"],
  lean: { ref: "qou:QOU.reeb_weight_summand_eq_symInt",
    validation: "not_checked",
  },
  uses: ["def:q-step", 
    "def:categorical-fourier",
    "prop:q-gaussian-solves-q-heat",
  ],
});
