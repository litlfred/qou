import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gs-confinement-character-and-koszul-determinant-comparison",
  title:
    "Borromean $(2, 1)$ character threshold $[3]_{q_N} = 2 + \\sqrt{3}$, multi-level $q$-regime ordering $q_0 < q_D < q_N$, and four-level Koszul invariants at 85 dps",
  interprets:
    "meqou-geometry-and-mass:thm:gs-confinement-character-and-koszul-determinant-unification",
  computation: {
    engine: "python",
    status: "verified",
    script:
      "computations/foundations/gs_confinement_koszul_unification_probe.py",
    witness:
      "computations/foundations/gs-confinement-koszul-unification.witness.json",
  },
  uses: [
    "meqou-geometry-and-mass:thm:gs-confinement-character-and-koszul-determinant-unification",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["codata2022", "pdg2024", "jones1987", "hoefsmit1974"],
  tags: [
    "koszul-duality",
    "grobner-shirshov",
    "confinement-threshold",
    "borromean-character",
    "gamow-teller-quenching",
    "empirical-comparison",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Cross-certified 400-bit ball arithmetic and 120-dps arbitrary-precision evaluation (85-dps output) of `thm:gs-confinement-character-and-koszul-determinant-unification`, backed by `computations/foundations/gs-confinement-koszul-unification.witness.json` (`q0Anchor = 'proton'`, `selected = 'none'`, `fitted_parameters = 0`, `fake_retirements = 0`). Explicitly notes that mapping high-$q$ thresholds $(q_D, q_N)$ to physical QCD crossover temperatures $T_c$ in MeV requires an open thermal $q(T)$ bridge.",
    },
  ],
});
