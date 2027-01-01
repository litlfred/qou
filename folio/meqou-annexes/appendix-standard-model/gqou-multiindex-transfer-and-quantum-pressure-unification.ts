import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:gqou-multiindex-transfer-and-quantum-pressure-unification",
  lean: {
    ref: "qou:QOU.StandardModel.StandardModelCompletenessAndObstructions.gqou_multiindex_transfer_and_quantum_pressure_package",
    validation: "leanok",
  },
  title:
    "$G_{\\mathrm{QOU}}^{\\mathrm{local}}$ multi-index bijection, rank-$4$ transfer-matrix and Kron--Schur completeness, and Madelung quantum-pressure unification across $\\mathcal{O}_{\\mathrm{QOU}}$",
  uses: [
    "prop:qou-flat-d4-operator-exhaustion",
    "prop:qou-full-tower-uv-and-curved-incompleteness-of-sm27",
    "thm:qou-operator-exhaustion-vs-physics-sm",
    "meqou-geometry-and-mass:prop:discrete-quantum-pressure",
    "meqou-foundations:prop:hecke-transfer-matrix-identities",
    "meqou-foundations:prop:kron-reduction",
    "meqou-standard-model:prop:kirchhoff-tellegen-ckm-light-binding",
    "meqou-geometry-and-mass:prop:q-tetrahedron-algebra-leonard-hinge-bridge",
    "prop:even-strand-generation",
    "prop:two-port-transfer-channel-calculus",
    "meqou-foundations:prop:tetrahedral-drift-sweedler-euler",
  ],
  cites: [
    "madelung1927",
    "bohm1952",
  ],
  computation: {
    engine: "mpmath",
    script:
      "computations/standard_model/sm_completeness_and_obstructions_probe.py",
    witness:
      "computations/standard_model/sm-completeness-and-obstructions.witness.json",
    status: "verified",
    requires: ["mpmath", "sympy"],
  },
  proofs: ["prf:gqou-multiindex-transfer-and-quantum-pressure-unification"],
  tags: [
    "appendix",
    "standard-model",
    "operator-completeness",
    "transfer-matrix",
    "kron-reduction",
    "quantum-pressure",
    "tellegen-gyrator",
    "key-result",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body:
        "Proved at Stage T2 over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `ℝ/ℂ`) in `QOU/StandardModel/StandardModelCompletenessAndObstructions.lean`: `kunneth_even_and_levi_incidence_counts`, `operatorMultiIndex_injective`, `transferMatrix_rank4_kron_completeness`, `transferMatrix_rank4_coords_injective`, `reeb_quantum_pressure_skein_entropy_unification`, `reeb_quantum_pressure_strict_signs`, `compensated_writhe_figure_eight_zero_charge_pos_crossings`, and bundled package `gqou_multiindex_transfer_and_quantum_pressure_package`. Certified at 85 dps (`0` float64, `selected = none`) in `computations/standard_model/sm-completeness-and-obstructions.witness.json` for bean qou-w8a7.",
    },
  ],
});
