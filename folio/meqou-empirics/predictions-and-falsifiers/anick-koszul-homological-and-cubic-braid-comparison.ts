import { remark } from "../../schema/builders";

export default remark({
  label: "rem:anick-koszul-homological-and-cubic-braid-comparison",
  title:
    "Quadratic Anick--Koszul bidegree collapse, nil-Coxeter and $q$-Serre Fröberg obstructions, and cubic-braid $(2, 1)$ spectral quantization benchmarks",
  interprets:
    "meqou-geometry-and-mass:thm:anick-koszul-homological-and-cubic-braid-unification",
  computation: {
    engine: "python+mpmath",
    status: "verified",
    script: "computations/foundations/anick_koszul_gs_unification_probe.py",
    witness: "computations/foundations/anick-koszul-gs-unification.witness.json",
  },
  uses: [
    "meqou-geometry-and-mass:thm:anick-koszul-homological-and-cubic-braid-unification",
    "meqou-geometry-and-mass:prop:gb-spectral-sequence",
    "meqou-foundations:def:aether-parameter",
    "meqou-foundations:def:brings-surface",
  ],
  cites: [
    "bergman1978",
    "bokut2001",
    "polishchuk-positselski2005",
    "geckpfeiffer2000",
    "codata2022",
  ],
  tags: [
    "grobner-shirshov",
    "koszul-duality",
    "anick-resolution",
    "nil-coxeter",
    "cubic-braid",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Exact integer, symbolic, and 85-dps canonical-q0 comparison summary for `thm:anick-koszul-homological-and-cubic-braid-unification`, backed by `computations/foundations/anick-koszul-gs-unification.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`). Tabulates Regime I quadratic Koszul bidegrees ($r_V = 2, r_W = 3, N = 5$), Regime II off-diagonal nil-Coxeter Anick bidegrees ($NC_3, NC_4, NC_5$) and $U_q^+(\\mathfrak{sl}_3)$ Fröberg coefficients, and cubic-braid $(2, 1)$ spectral quantization.",
    },
  ],
});
