import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:unified-2548-nuclide-topological-atlas-weld",
  lean: {
    ref: "qou:QOU.Nuclear.UnifiedTopologicalAtlasWeld.unified_topological_atlas_weld_package",
    validation: "leanok",
  },
  title:
    "Exhaustive three-regime simplicial interior-cell partition, unique $(0s)^4$ $K_4$ Pauli closure, cross-boundary light-cluster $Q_\\alpha$ dispatch, ${}^8\\mathrm{Be} / A = 5$ resonance signs, and isobaric $Q_{\\beta^-}$ regime conservation",
  uses: [
    "prop:alpha-cluster-dumbbell-and-halo-geometry",
    "prop:simplicial-jm4-topological-regime-boundary",
    "thm:droplet-isobaric-and-davies-nix-slope-laws",
    "thm:radial-star-self-consistent-qalpha-and-prolate-wkb",
    "prop:cottingham-np-split",
    "prop:tritium-qvalue-symbolic",
  ],
  cites: [
    "wigner1937",
    "ikeda-takigawa-horiuchi1968",
    "saito1969",
    "murphy1992",
    "cottingham1963",
  ],
  computation: {
    engine: "mpmath",
    script: "computations/nuclear/unified_2548_nuclide_topological_atlas_weld_probe.py",
    witness:
      "computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json",
    status: "verified",
    requires: ["mpmath"],
  },
  proofs: ["prf:unified-2548-nuclide-topological-atlas-weld"],
  tags: [
    "simplicial-homology",
    "nuclear-binding",
    "alpha-clustering",
    "alpha-decay",
    "beta-decay",
    "beryllium-8",
    "tritium",
    "wigner-su4",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-09",
      body: "Proved at Stage T2 over pure `ℕ`, `[CommRing R]`, and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `sorry`, `0` custom axioms, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]`, `0` `field_simp`, `0` `classical`, `0` `ℝ`/`ℂ`, `0` `Float`, `0` division `/`) in `QOU/Nuclear/UnifiedTopologicalAtlasWeld.lean` (`twentyFourSimplicialTets_trichotomy`, `pauliSingleK4Quartet_unique`, `classifySimplicialAtlas_trichotomy`, `classifySimplicialAtlas_refines_jm4_phase`, `unifiedQAlpha_light_boundary_dispatch`, `be8_alpha_resonance_and_a5_drip_instability`, `isobaric_qbeta_regime_conservation_and_triton_restoration`, and bundled package `unified_topological_atlas_weld_package`). Certified at 85 dps (`WORK_DPS = 95`, `0` float64, `0` fitted parameters, `selected = none`) across all `2,548` measured `A >= 2` AME2020 nuclides (`A = 2..270`) in `computations/nuclear/unified-2548-nuclide-topological-atlas-weld.witness.json` for bean `qou-w8a5`.",
    },
  ],
});
