import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:simplicial-jm4-topological-regime-boundary",
  lean: {
    ref: "qou:QOU.Nuclear.SimplicialRegimeBoundary.simplicial_jm4_regime_boundary_package",
    validation: "leanok",
  },
  title:
    "Simplicial $K_4$ cavity threshold, four-row Jucys--Murphy $[k^4]$ $2k(k-4)$ zero-crossing at $A = 16$, and cutoff-free three-regime topological classification",
  uses: [
    "prop:alpha-cluster-dumbbell-and-halo-geometry",
    "prop:jucys-murphy-four-row-wigner-cusp",
    "prop:kashiwara-crystal-a3-d3-and-watson-fcc-coulomb",
  ],
  cites: [
    "wigner1937",
    "ikeda-takigawa-horiuchi1968",
    "murphy1992",
    "cherednik1992",
    "saito1969",
    "gelfand-tsetlin1950",
    "okounkov-vershik1996",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/simplicial_regime_topological_splice_probe.py",
    witness:
      "computations/nuclear/simplicial-regime-topological-splice.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:simplicial-jm4-topological-regime-boundary"],
  tags: [
    "simplicial-homology",
    "jucys-murphy",
    "wigner-su4",
    "alpha-clustering",
    "oxygen-16",
    "ikeda-diagram",
    "few-body",
    "fcc-lattice",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Machine-checked at Stage T2 over pure `ℕ`, `ℤ`, and arbitrary `[CommRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ` imports, `outside boundary: 0`) in `QOU/Nuclear/SimplicialRegimeBoundary.lean`: `twoSimplicialEdges_lt_twelve_iff`, `few_body_no_k4_cavity_iff`, `pShell_four_tetrahedra_saturation`, `rect4RowContentSum_eq_double_finset_sum`, `rect4RowContentRing_factored`, `jmFourRowSymCore_factored`, `rect4RowContentSum_factored`, `rect4Row_unique_positive_transition`, `balancedFourRowPart_sum_eq`, `balancedFourRowContentTwo_at_mul_four`, `balancedFourRowContentTwo_pos_iff_seventeen_le`, `classifyNuclearPhase_mirror_and_isobar_invariant`, `classifyNuclearPhase_trichotomy_and_boundaries`, and bundled package `simplicial_jm4_regime_boundary_package`. Certified at 85 decimal places (`q0Anchor = 'proton'`, `0` float64, `selectedArm = 'none'`) in `computations/nuclear/simplicial-regime-topological-splice.witness.json` for bean `qou-w5n2`.",
    },
  ],
});
